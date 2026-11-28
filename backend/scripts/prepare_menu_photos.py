#!/usr/bin/env python3
"""Optimize ImageGen outputs and prepare the catalogue's one-time SQL migration.

Input JSON: {catalog: [{id, name, file, ...}], generated: [{id, source, prompt}], style}.
Generation is performed separately with the built-in ImageGen tool; this script
only makes WebP delivery sizes and records their provenance.
"""
import argparse
import json
from pathlib import Path
import re
import uuid

from PIL import Image, ImageOps


def sql(value):
    return "'" + str(value).replace("'", "''") + "'"


def normalized_sql(expression):
    """Match Cyrillic names even when PostgreSQL was initialized in the C locale."""
    upper = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ"
    lower = "абвгдеёжзийклмнопрстуфхцчшщъыьэюя"
    return f"regexp_replace(lower(translate(COALESCE({expression}, ''), {sql(upper)}, {sql(lower)})), '[^a-zа-яё0-9]', '', 'g')"


def category_photo_sql(records, table):
    """Resolve owner-created products by aliases inside the selected category."""
    rows, links = [], []
    for item in records:
        aliases = "ARRAY[" + ", ".join(map(sql, item["matchAliases"])) + "]::text[]"
        fields = [item["mediaId"], item["path"], item["thumbPath"], item["name"] + ".webp", item["name"]]
        rows.append("  (" + ", ".join(map(sql, fields)) + f", {item['size']}, {aliases})")
        links.append("  (" + sql(item["mediaId"]) + ", " + aliases + ")")
    match = f"({normalized_sql('p.slug')} = ANY(photos.aliases) OR {normalized_sql('p.name')} = ANY(photos.aliases))"
    return """-- Attach photographs only within the existing kitchen fast-food category.
WITH photos (media_id, path, thumb_path, original_name, alt, size, aliases) AS (
VALUES
""" + ",\n".join(rows) + f"""
)
INSERT INTO media (id, kind, mime, path, thumb_path, medium_path, width, height, size, original_name, alt)
SELECT photos.media_id::uuid, 'image', 'image/webp', photos.path, photos.thumb_path, photos.path,
       1400, 933, photos.size, photos.original_name, photos.alt
FROM photos
WHERE EXISTS (
  SELECT 1 FROM products p JOIN {table} target ON target.id = p.category_id
  WHERE {match} AND p.image_id IS NULL AND p.gif_id IS NULL
)
ON CONFLICT (id) DO NOTHING;

WITH photos (media_id, aliases) AS (
VALUES
""" + ",\n".join(links) + f"""
)
UPDATE products p SET image_id = photos.media_id::uuid, updated_at = now()
FROM photos, {table} target
WHERE p.category_id = target.id AND {match}
  AND p.image_id IS NULL AND p.gif_id IS NULL
  AND EXISTS (SELECT 1 FROM media WHERE media.id = photos.media_id::uuid);
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("--results-dir", type=Path, help="Include completed per-product ImageGen results")
    parser.add_argument("--partial", action="store_true", help="Optimize available images without creating a migration")
    parser.add_argument("--append", action="store_true", help="Keep the existing catalogue and append/update only the supplied products")
    parser.add_argument("--migration", help="New SQL migration filename for this image set")
    parser.add_argument("--seed-sql", type=Path, help="SQL to create the new menu/products before attaching photographs")
    parser.add_argument("--category-table", help="Temporary table selecting the existing category; match products by aliases")
    args = parser.parse_args()
    if args.append and not args.migration:
        parser.error("--append requires a new --migration filename; applied migrations must remain unchanged")
    if args.category_table and not re.fullmatch(r"[a-z][a-z0-9_]*", args.category_table):
        parser.error("--category-table must be a simple SQL identifier")
    source = json.loads(args.manifest.read_text())
    generated = {item["id"]: item for item in source["generated"]}
    if args.results_dir:
        for result in args.results_dir.glob("*.json"):
            item = json.loads(result.read_text())
            generated[item["id"]] = item
    backend = Path(__file__).resolve().parents[1]
    destination = backend / "internal/catalogphotos"
    assets = destination / "assets"
    assets.mkdir(parents=True, exist_ok=True)
    records = []
    for product in source["catalog"]:
        image = generated.get(product["id"])
        if image is None:
            if args.partial:
                continue
            raise SystemExit(f"Missing image: {product['name']}")
        filename = product["file"] + ".webp"
        thumb = product["file"] + "-thumb.webp"
        original_path = Path(image["source"])
        with Image.open(original_path) as original:
            if min(original.size) < 1000:
                raise SystemExit(f"Source is too small: {product['name']} {original.size}")
            outputs = (assets / filename, assets / thumb)
            if not all(path.exists() and path.stat().st_mtime >= original_path.stat().st_mtime for path in outputs):
                original = ImageOps.exif_transpose(original).convert("RGB")
                photo = ImageOps.fit(original, (1400, 933), method=Image.Resampling.LANCZOS)
                photo.save(assets / filename, "WEBP", quality=90, method=6)
                photo.resize((480, 320), Image.Resampling.LANCZOS).save(assets / thumb, "WEBP", quality=84, method=6)
        records.append({
            **{key: product[key] for key in ("id", "name", "slug", "category", "description")},
            "mediaId": str(uuid.uuid5(uuid.NAMESPACE_URL, "merenda:menu-photo:v1:" + product["id"])),
            "path": "catalog-v1/" + filename,
            "thumbPath": "catalog-v1/" + thumb,
            "width": 1400, "height": 933, "size": (assets / filename).stat().st_size,
            "prompt": image["prompt"],
        })
        if product.get("matchAliases"):
            records[-1]["matchAliases"] = product["matchAliases"]
    if not args.partial:
        catalog_path = destination / "catalog.json"
        manifest = {
            "generator": "OpenAI built-in ImageGen",
            "content": "Generated photorealistic menu illustrations; not photographs of the venue's actual servings.",
            "style": source["style"],
            "products": records,
        }
        if args.append:
            existing = json.loads(catalog_path.read_text())
            combined = {item["id"]: item for item in existing["products"]}
            combined.update({item["id"]: item for item in records})
            manifest = {**existing, "products": list(combined.values())}
        catalog_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n")
        tuples = []
        for item in records:
            values = [item["id"], item["mediaId"], item["path"], item["thumbPath"], item["name"] + ".webp", item["name"]]
            tuples.append("  (" + ", ".join(map(sql, values)) + f", {item['size']})")
        values = ",\n".join(tuples)
        migration = """-- Generated menu illustrations bundled with the API. Preserve existing owner photos.
WITH photos (product_id, media_id, path, thumb_path, original_name, alt, size) AS (
VALUES
""" + values + """
)
INSERT INTO media (id, kind, mime, path, thumb_path, medium_path, width, height, size, original_name, alt)
SELECT photos.media_id::uuid, 'image', 'image/webp', photos.path, photos.thumb_path, photos.path,
       1400, 933, photos.size, photos.original_name, photos.alt
FROM photos JOIN products ON products.id = photos.product_id::uuid
WHERE products.image_id IS NULL AND products.gif_id IS NULL
ON CONFLICT (id) DO NOTHING;

WITH photos (product_id, media_id) AS (
VALUES
""" + ",\n".join("  (" + sql(item["id"]) + ", " + sql(item["mediaId"]) + ")" for item in records) + """
)
UPDATE products SET image_id = photos.media_id::uuid, updated_at = now()
FROM photos
WHERE products.id = photos.product_id::uuid AND products.image_id IS NULL AND products.gif_id IS NULL
  AND EXISTS (SELECT 1 FROM media WHERE media.id = photos.media_id::uuid);
"""
        if args.category_table:
            migration = category_photo_sql(records, args.category_table)
        if args.seed_sql:
            migration = args.seed_sql.read_text().rstrip() + "\n\n" + migration
        migration_name = args.migration or "0003_menu_photos.sql"
        if Path(migration_name).name != migration_name or not migration_name.endswith(".sql"):
            parser.error("--migration must be a SQL filename, not a path")
        (backend / "internal/migrations" / migration_name).write_text(migration)
    print(json.dumps({"prepared": len(records), "total": len(source["catalog"]), "bytes": sum(p.stat().st_size for p in assets.glob("*.webp"))}))


if __name__ == "__main__":
    main()
