-- Refresh five bundled illustrations using the owner's serving references.
-- New filenames refresh existing upload directories and browser caches.
-- Keep media IDs so all existing product and category links follow the revision.
-- Only untouched bundled media paths qualify; custom uploads and GIFs retain their media.
WITH photos (media_id, previous_path, path, thumb_path, size) AS (
VALUES
  ('dae8612f-5d59-5634-a8a8-3d901624d237', 'catalog-v1/breakfast-english-breakfast.webp', 'catalog-v1/breakfast-english-breakfast-serving-v2.webp', 'catalog-v1/breakfast-english-breakfast-serving-v2-thumb.webp', 269406),
  ('d735be9b-62e3-5bb4-a7cf-0d131b332b2e', 'catalog-v1/bowls-bowl-chicken.webp', 'catalog-v1/bowls-bowl-chicken-serving-v2.webp', 'catalog-v1/bowls-bowl-chicken-serving-v2-thumb.webp', 278832),
  ('d4beddc2-249a-5d5d-9754-34207ba39dd1', 'catalog-v1/bowls-bowl-shrimp.webp', 'catalog-v1/bowls-bowl-shrimp-serving-v2.webp', 'catalog-v1/bowls-bowl-shrimp-serving-v2-thumb.webp', 275518),
  ('1eda8826-b05f-58cb-9f20-66ec16a6230a', 'catalog-v1/remaining-salmon-bowl.webp', 'catalog-v1/bowls-bowl-salmon-serving-v2.webp', 'catalog-v1/bowls-bowl-salmon-serving-v2-thumb.webp', 256370),
  ('9ff74bfa-605c-598c-84ca-720d41299690', 'catalog-v1/remaining-pizza-fries.webp', 'catalog-v1/remaining-pizza-fries-serving-v2.webp', 'catalog-v1/remaining-pizza-fries-serving-v2-thumb.webp', 269972)
)
UPDATE media m
SET path = photos.path,
    thumb_path = photos.thumb_path,
    medium_path = photos.path,
    width = 1400,
    height = 933,
    size = photos.size
FROM photos
WHERE m.id = photos.media_id::uuid
  AND m.kind = 'image' AND m.mime = 'image/webp'
  AND m.path = photos.previous_path
  AND m.thumb_path = replace(photos.previous_path, '.webp', '-thumb.webp')
  AND m.medium_path = photos.previous_path;
