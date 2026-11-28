#!/usr/bin/env python3
"""Build the one-time migration attaching bundled photos to the remaining menu.

Products and category covers are resolved by ID or by names within their menu
and category. Existing owner photographs and GIFs always take precedence.
"""
import argparse
import json
from pathlib import Path

from prepare_menu_photos import normalized_sql, sql


def array(values):
    return "ARRAY[" + ", ".join(map(sql, values)) + "]::text[]"


def matches(expression, aliases):
    return f"{normalized_sql(expression)} = ANY({aliases})"


def main():
    backend = Path(__file__).resolve().parents[1]
    source = backend / "internal/catalogphotos"
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--coverage", type=Path, default=source / "coverage.json")
    parser.add_argument("--migration", default="0005_complete_menu_photos.sql")
    args = parser.parse_args()
    if Path(args.migration).name != args.migration or not args.migration.endswith(".sql"):
        parser.error("--migration must be a SQL filename, not a path")

    coverage = json.loads(args.coverage.read_text())
    catalog = {p["mediaId"]: p for p in json.loads((source / "catalog.json").read_text())["products"]}
    needed = {row["mediaId"] for group in ("products", "categories") for row in coverage[group]}
    if missing := needed - catalog.keys():
        raise SystemExit(f"Missing photo metadata: {sorted(missing)}")
    for group in ("products", "categories"):
        ids = [row["id"] for row in coverage[group]]
        if len(ids) != len(set(ids)):
            raise SystemExit(f"Duplicate {group} assignments")
    for media_id in needed:
        photo = catalog[media_id]
        for key in ("path", "thumbPath"):
            if not (source / "assets" / Path(photo[key]).name).is_file():
                raise SystemExit(f"Missing bundled asset: {photo[key]}")

    product_rows = []
    for p in coverage["products"]:
        product_rows.append("  (" + ", ".join([
            sql(p["id"]) + "::uuid", array(p["aliases"]),
            sql(p["categoryId"]) + "::uuid", array(p["categoryAliases"]),
            array(p["menuAliases"]), sql(p["mediaId"]) + "::uuid",
        ]) + ")")
    category_rows = []
    for c in coverage["categories"]:
        category_rows.append("  (" + ", ".join([
            sql(c["id"]) + "::uuid", array(c["aliases"]),
            array(c["menuAliases"]), sql(c["mediaId"]) + "::uuid",
        ]) + ")")

    menu_match = "(" + matches("m.slug", "target.menu_aliases") + " OR " + matches("m.name", "target.menu_aliases") + ")"
    category_match = "(" + matches("c.slug", "target.category_aliases") + " OR " + matches("c.name", "target.category_aliases") + ")"
    product_match = "(" + matches("p.slug", "target.product_aliases") + " OR " + matches("p.name", "target.product_aliases") + ")"
    body = """-- Complete the existing menu's missing photos and category covers.
-- Preserve all owner images/GIFs, recipes, prices, availability and menu structure.
-- IDs come from the public catalogue; name matching is scoped to its menu/category.
CREATE TEMP TABLE merenda_missing_product_photos (
  id uuid PRIMARY KEY, media_id uuid NOT NULL
) ON COMMIT DROP;

INSERT INTO merenda_missing_product_photos (id, media_id)
SELECT DISTINCT p.id, target.media_id
FROM products p
JOIN categories c ON c.id = p.category_id
JOIN menus m ON m.id = c.menu_id
JOIN (VALUES
""" + ",\n".join(product_rows) + f"""
) AS target (product_id, product_aliases, category_id, category_aliases, menu_aliases, media_id)
ON p.id = target.product_id OR (
  {menu_match}
  AND (c.id = target.category_id OR {category_match})
  AND {product_match}
)
WHERE p.image_id IS NULL AND p.gif_id IS NULL;

CREATE TEMP TABLE merenda_missing_category_photos (
  id uuid PRIMARY KEY, media_id uuid NOT NULL
) ON COMMIT DROP;

INSERT INTO merenda_missing_category_photos (id, media_id)
SELECT DISTINCT c.id, target.media_id
FROM categories c
JOIN menus m ON m.id = c.menu_id
JOIN (VALUES
""" + ",\n".join(category_rows) + f"""
) AS target (category_id, category_aliases, menu_aliases, media_id)
ON c.id = target.category_id OR ({menu_match} AND {category_match})
WHERE c.image_id IS NULL;

WITH photos (media_id, path, thumb_path, original_name, alt, size) AS (
VALUES
"""
    media_rows = []
    for media_id in sorted(needed):
        p = catalog[media_id]
        media_rows.append("  (" + ", ".join(map(sql, [media_id, p["path"], p["thumbPath"], p["name"] + ".webp", p["name"]])) + f", {p['size']})")
    body += ",\n".join(media_rows) + """
)
INSERT INTO media (id, kind, mime, path, thumb_path, medium_path, width, height, size, original_name, alt)
SELECT photos.media_id::uuid, 'image', 'image/webp', photos.path, photos.thumb_path, photos.path,
       1400, 933, photos.size, photos.original_name, photos.alt
FROM photos
WHERE EXISTS (SELECT 1 FROM merenda_missing_product_photos target WHERE target.media_id = photos.media_id::uuid)
   OR EXISTS (SELECT 1 FROM merenda_missing_category_photos target WHERE target.media_id = photos.media_id::uuid)
ON CONFLICT (id) DO NOTHING;

UPDATE products p SET image_id = target.media_id, updated_at = now()
FROM merenda_missing_product_photos target
WHERE p.id = target.id AND p.image_id IS NULL AND p.gif_id IS NULL;

UPDATE categories c SET image_id = target.media_id, updated_at = now()
FROM merenda_missing_category_photos target
WHERE c.id = target.id AND c.image_id IS NULL;
"""
    destination = backend / "internal/migrations" / args.migration
    destination.write_text(body)
    print(f"Prepared {len(coverage['products'])} product assignments and {len(coverage['categories'])} category covers: {destination.name}")


if __name__ == "__main__":
    main()
