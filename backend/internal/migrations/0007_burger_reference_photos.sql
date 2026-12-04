-- Refresh all nine burger illustrations with compact fast-food proportions.
-- Keep the existing menu environment and all product/category media IDs.
-- New filenames refresh existing upload directories and browser caches.
-- Only untouched bundled paths qualify; custom uploads and GIFs retain their media.
WITH photos (media_id, previous_path, path, thumb_path, size) AS (
VALUES
  ('9462daa3-b5cd-52f4-95f1-582aa5d0dcb8', 'catalog-v1/fast-food-burgers-classic-beef-burger.webp', 'catalog-v1/fast-food-burgers-classic-beef-burger-serving-v2.webp', 'catalog-v1/fast-food-burgers-classic-beef-burger-serving-v2-thumb.webp', 172576),
  ('8c7635e6-cfe2-5113-bfa5-81df873e8243', 'catalog-v1/fast-food-burgers-cheeseburger.webp', 'catalog-v1/fast-food-burgers-cheeseburger-serving-v2.webp', 'catalog-v1/fast-food-burgers-cheeseburger-serving-v2-thumb.webp', 184958),
  ('628d091d-3d99-5137-9b71-9d2f4b4fc044', 'catalog-v1/fast-food-burgers-double-cheeseburger.webp', 'catalog-v1/fast-food-burgers-double-cheeseburger-serving-v2.webp', 'catalog-v1/fast-food-burgers-double-cheeseburger-serving-v2-thumb.webp', 165168),
  ('0e2181e7-ea94-5574-9c5a-41b87236931f', 'catalog-v1/fast-food-burgers-chicken-burger.webp', 'catalog-v1/fast-food-burgers-chicken-burger-serving-v2.webp', 'catalog-v1/fast-food-burgers-chicken-burger-serving-v2-thumb.webp', 190410),
  ('1548c5f1-1ca9-57b4-b5fc-540e9d5dce6d', 'catalog-v1/fast-food-burgers-bbq-burger.webp', 'catalog-v1/fast-food-burgers-bbq-burger-serving-v2.webp', 'catalog-v1/fast-food-burgers-bbq-burger-serving-v2-thumb.webp', 187310),
  ('a24956ca-4647-579b-93e2-ca3142cebb2c', 'catalog-v1/remaining-fastfood-black-burger.webp', 'catalog-v1/remaining-fastfood-black-burger-serving-v2.webp', 'catalog-v1/remaining-fastfood-black-burger-serving-v2-thumb.webp', 176414),
  ('bd17c0b4-475e-576e-833a-58eb5cb3fc26', 'catalog-v1/remaining-fastfood-kristi-burger.webp', 'catalog-v1/remaining-fastfood-kristi-burger-serving-v2.webp', 'catalog-v1/remaining-fastfood-kristi-burger-serving-v2-thumb.webp', 184232),
  ('58c758c4-3584-5a9b-a10e-4d1f6579a763', 'catalog-v1/remaining-fastfood-max-xl.webp', 'catalog-v1/remaining-fastfood-max-xl-serving-v2.webp', 'catalog-v1/remaining-fastfood-max-xl-serving-v2-thumb.webp', 225554),
  ('1cf06e8c-eaf6-5aca-ae94-a72008685f5d', 'catalog-v1/remaining-fastfood-maxi-burger.webp', 'catalog-v1/remaining-fastfood-maxi-burger-serving-v2.webp', 'catalog-v1/remaining-fastfood-maxi-burger-serving-v2-thumb.webp', 186698)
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
