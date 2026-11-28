-- Populate the existing fast-food category inside Kitchen. No menu is created.
-- Suggested prices apply only to new dishes; owner content and photographs are retained.

CREATE TEMP TABLE merenda_fast_food_kitchen ON COMMIT DROP AS
SELECT id FROM menus m
WHERE m.slug = 'kitchen' OR regexp_replace(lower(translate(COALESCE(m.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = 'кухня'
ORDER BY (m.slug = 'kitchen') DESC, m.sort_order, m.id LIMIT 1;

CREATE TEMP TABLE merenda_fast_food_category ON COMMIT DROP AS
SELECT c.id FROM categories c JOIN merenda_fast_food_kitchen k ON k.id = c.menu_id
WHERE (regexp_replace(lower(translate(COALESCE(c.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(ARRAY['fastfood', 'fastfud', 'fastfoods', 'fastfudy', 'фастфуд', 'фастфуды']::text[]) OR regexp_replace(lower(translate(COALESCE(c.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(ARRAY['fastfood', 'fastfud', 'fastfoods', 'fastfudy', 'фастфуд', 'фастфуды']::text[]))
ORDER BY c.is_active DESC, c.sort_order, c.id LIMIT 1;

INSERT INTO categories (id, menu_id, slug, name, description, sort_order, is_active)
SELECT '503f351a-f166-5ba2-9bc5-36792d9b5ad1'::uuid, k.id, 'fast-food', 'Фастфуд', 'Бургеры, хот-доги, шаурма и горячие закуски',
       COALESCE((SELECT max(sort_order) + 1 FROM categories WHERE menu_id = k.id), 0), true
FROM merenda_fast_food_kitchen k
WHERE NOT EXISTS (SELECT 1 FROM merenda_fast_food_category)
ON CONFLICT DO NOTHING;

INSERT INTO merenda_fast_food_category
SELECT c.id FROM categories c JOIN merenda_fast_food_kitchen k ON k.id = c.menu_id
WHERE c.slug = 'fast-food' AND NOT EXISTS (SELECT 1 FROM merenda_fast_food_category);

DO $$ BEGIN
  IF (SELECT count(*) FROM merenda_fast_food_category) <> 1 THEN
    RAISE EXCEPTION 'Cannot resolve the kitchen fast-food category';
  END IF;
END $$;

WITH dishes (id, slug, name, description, price_minor, position, tags, aliases) AS (
VALUES
  ('d0394bd0-094a-502b-a2a8-1dcc1b39ce56', 'classic-beef-burger', 'Классический бургер', 'Булочка с кунжутом, говяжья котлета, салат, томат, маринованный огурец, лук, бургерный соус', 39000, 0, ARRAY[]::text[], ARRAY['burger', 'burgerklassicheskiy', 'classicbeefburger', 'classicburger', 'klassicheskiyburger', 'бургерклассический', 'гамбургер', 'классическийбургер', 'классическийгамбургер']::text[]),
  ('a80c347e-c704-5a87-a52d-e6fd1acf02cc', 'cheeseburger', 'Чизбургер', 'Булочка с кунжутом, говяжья котлета, чеддер, салат, томат, маринованный огурец, бургерный соус', 43000, 1, ARRAY[]::text[], ARRAY['cheeseburger', 'chizburger', 'бургерссыром', 'чизбургер']::text[]),
  ('4e555039-976d-5c8f-b3b9-e5a959e6de29', 'double-cheeseburger', 'Двойной чизбургер', 'Булочка с кунжутом, две говяжьи котлеты, двойной чеддер, маринованный огурец, лук, бургерный соус', 57000, 2, ARRAY[]::text[], ARRAY['doublecheeseburger', 'dvoynoychizburger', 'двойнойчизбургер']::text[]),
  ('84bbc445-e5f5-5fd2-a5df-a0ca72f39e3e', 'chicken-burger', 'Чикенбургер', 'Булочка с кунжутом, куриное филе в хрустящей панировке, салат, томат, чесночный соус', 37000, 3, ARRAY[]::text[], ARRAY['chickenburger', 'chikenburger', 'бургерскурицей', 'куриныйбургер', 'чикенбургер']::text[]),
  ('b6e323ab-8b41-5824-a295-f3564412d49a', 'bbq-burger', 'Бургер BBQ', 'Булочка с кунжутом, говяжья котлета, чеддер, жареный лук, маринованный огурец, соус BBQ', 49000, 4, ARRAY[]::text[], ARRAY['bbqburger', 'bbqбургер', 'burgerbbq', 'бургерbbq']::text[]),
  ('494560c7-44dc-546a-9b10-0eab46468e33', 'classic-hot-dog', 'Хот-дог классический', 'Мягкая булочка, говяжья сосиска, маринованный огурец, хрустящий лук, кетчуп, горчица', 24000, 5, ARRAY[]::text[], ARRAY['classichotdog', 'hotdog', 'hotdogklassicheskiy', 'классическийхотдог', 'хотдог', 'хотдогклассический']::text[]),
  ('20145e55-e8cc-57f6-8837-034a1aca2497', 'cheese-hot-dog', 'Хот-дог сырный', 'Мягкая булочка, говяжья сосиска, чеддер, сырный соус, хрустящий лук', 28000, 6, ARRAY[]::text[], ARRAY['cheesehotdog', 'hotdogsyrnyy', 'сырныйхотдог', 'хотдогссыром', 'хотдогсырный']::text[]),
  ('d1bade34-6259-5573-945f-1ef8ff752cd7', 'spicy-hot-dog', 'Хот-дог острый', 'Мягкая булочка, говяжья сосиска, халапеньо, маринованный огурец, хрустящий лук, острый томатный соус', 29000, 7, ARRAY['Острое']::text[], ARRAY['hotdogostryy', 'spicyhotdog', 'острыйхотдог', 'хотдогострый']::text[]),
  ('630cd7a0-fd1f-5e61-bfb7-dfdc50b5b5e6', 'chicken-shawarma', 'Шаурма с курицей', 'Тонкий лаваш, курица гриль, капуста, томат, огурец, чесночный соус', 30000, 8, ARRAY[]::text[], ARRAY['chickenshawarma', 'shaurmaskuritsey', 'куринаяшаурма', 'шавермаскурицей', 'шаурмаскурицей']::text[]),
  ('a525c961-ecff-58e0-ac58-61ae8a3bdca1', 'beef-shawarma', 'Шаурма с говядиной', 'Тонкий лаваш, говядина гриль, капуста, томат, маринованный огурец, томатный и чесночный соусы', 35000, 9, ARRAY[]::text[], ARRAY['beefshawarma', 'shaurmasgovyadinoy', 'говяжьяшаурма', 'шавермасговядиной', 'шаурмасговядиной']::text[]),
  ('83864e22-4210-5b01-b10d-6cb03da050db', 'caesar-wrap', 'Цезарь-ролл', 'Тонкий лаваш, куриное филе, салат романо, томат, пармезан, соус цезарь', 33000, 10, ARRAY[]::text[], ARRAY['caesarwrap', 'tsezarroll', 'роллцезарь', 'цезарьролл']::text[]),
  ('d527113e-576e-54c5-a4ec-ab1c2b305678', 'french-fries', 'Картофель фри', 'Хрустящий картофель фри с солью, томатный соус отдельно', 16000, 11, ARRAY[]::text[], ARRAY['frenchfries', 'kartofelfri', 'картофельфри', 'фри']::text[]),
  ('9805a0f9-4012-563e-af78-640c6b3b4698', 'potato-wedges', 'Картофельные дольки', 'Запечённые картофельные дольки с паприкой и травами, чесночный соус отдельно', 18000, 12, ARRAY[]::text[], ARRAY['kartofelpoderevenski', 'potatowedges', 'картофельныедольки', 'картофельподеревенски', 'картошкаподеревенски']::text[]),
  ('61f38ca2-88a5-50c0-9e2a-621477c44741', 'chicken-nuggets', 'Куриные наггетсы, 6 шт.', 'Шесть кусочков куриного филе в хрустящей панировке, соус BBQ отдельно', 25000, 13, ARRAY[]::text[], ARRAY['chickennuggets', 'kurinyenaggetsy', 'куриныенаггетсы', 'куриныенаггетсы6шт', 'наггетсы']::text[]),
  ('e5b4efd8-782c-5b0d-a580-1e03524e3574', 'mozzarella-sticks', 'Сырные палочки, 6 шт.', 'Шесть палочек из моцареллы в хрустящей панировке, томатный соус отдельно', 29000, 14, ARRAY[]::text[], ARRAY['mozzarellasticks', 'syrnyepalochki', 'сырныепалочки', 'сырныепалочки6шт']::text[]),
  ('66f676ae-e580-5fa8-bebe-f89cda7986a1', 'onion-rings', 'Луковые кольца', 'Луковые кольца в хрустящем кляре, чесночный соус отдельно', 19000, 15, ARRAY[]::text[], ARRAY['lukovyekoltsa', 'onionrings', 'луковыекольца']::text[])
)
INSERT INTO products (id, category_id, slug, name, description, price_minor, availability, is_popular, is_recommended, is_new, tags, attributes, sort_order)
SELECT dishes.id::uuid, target.id, dishes.slug, dishes.name, dishes.description, dishes.price_minor,
       'available', false, false, true, dishes.tags, '[]'::jsonb,
       COALESCE((SELECT max(sort_order) + 1 FROM products WHERE category_id = target.id), 0) + dishes.position
FROM dishes CROSS JOIN merenda_fast_food_category target
WHERE NOT EXISTS (
  SELECT 1 FROM products p WHERE p.category_id = target.id
    AND (regexp_replace(lower(translate(COALESCE(p.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(dishes.aliases) OR regexp_replace(lower(translate(COALESCE(p.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(dishes.aliases))
)
ON CONFLICT DO NOTHING;

-- Attach photographs only within the existing kitchen fast-food category.
WITH photos (media_id, path, thumb_path, original_name, alt, size, aliases) AS (
VALUES
  ('9462daa3-b5cd-52f4-95f1-582aa5d0dcb8', 'catalog-v1/fast-food-burgers-classic-beef-burger.webp', 'catalog-v1/fast-food-burgers-classic-beef-burger-thumb.webp', 'Классический бургер.webp', 'Классический бургер', 195130, ARRAY['burger', 'burgerklassicheskiy', 'classicbeefburger', 'classicburger', 'klassicheskiyburger', 'бургерклассический', 'гамбургер', 'классическийбургер', 'классическийгамбургер']::text[]),
  ('8c7635e6-cfe2-5113-bfa5-81df873e8243', 'catalog-v1/fast-food-burgers-cheeseburger.webp', 'catalog-v1/fast-food-burgers-cheeseburger-thumb.webp', 'Чизбургер.webp', 'Чизбургер', 174492, ARRAY['cheeseburger', 'chizburger', 'бургерссыром', 'чизбургер']::text[]),
  ('628d091d-3d99-5137-9b71-9d2f4b4fc044', 'catalog-v1/fast-food-burgers-double-cheeseburger.webp', 'catalog-v1/fast-food-burgers-double-cheeseburger-thumb.webp', 'Двойной чизбургер.webp', 'Двойной чизбургер', 192158, ARRAY['doublecheeseburger', 'dvoynoychizburger', 'двойнойчизбургер']::text[]),
  ('0e2181e7-ea94-5574-9c5a-41b87236931f', 'catalog-v1/fast-food-burgers-chicken-burger.webp', 'catalog-v1/fast-food-burgers-chicken-burger-thumb.webp', 'Чикенбургер.webp', 'Чикенбургер', 213234, ARRAY['chickenburger', 'chikenburger', 'бургерскурицей', 'куриныйбургер', 'чикенбургер']::text[]),
  ('1548c5f1-1ca9-57b4-b5fc-540e9d5dce6d', 'catalog-v1/fast-food-burgers-bbq-burger.webp', 'catalog-v1/fast-food-burgers-bbq-burger-thumb.webp', 'Бургер BBQ.webp', 'Бургер BBQ', 221666, ARRAY['bbqburger', 'bbqбургер', 'burgerbbq', 'бургерbbq']::text[]),
  ('024fa079-3601-5a63-8298-42928faa28df', 'catalog-v1/fast-food-hot-dogs-classic-hot-dog.webp', 'catalog-v1/fast-food-hot-dogs-classic-hot-dog-thumb.webp', 'Хот-дог классический.webp', 'Хот-дог классический', 189466, ARRAY['classichotdog', 'hotdog', 'hotdogklassicheskiy', 'классическийхотдог', 'хотдог', 'хотдогклассический']::text[]),
  ('017e736d-688d-5496-a697-d63a850cbac3', 'catalog-v1/fast-food-hot-dogs-cheese-hot-dog.webp', 'catalog-v1/fast-food-hot-dogs-cheese-hot-dog-thumb.webp', 'Хот-дог сырный.webp', 'Хот-дог сырный', 196988, ARRAY['cheesehotdog', 'hotdogsyrnyy', 'сырныйхотдог', 'хотдогссыром', 'хотдогсырный']::text[]),
  ('8b1f19cb-b08e-5727-967d-1673fbcc0bfc', 'catalog-v1/fast-food-hot-dogs-spicy-hot-dog.webp', 'catalog-v1/fast-food-hot-dogs-spicy-hot-dog-thumb.webp', 'Хот-дог острый.webp', 'Хот-дог острый', 191618, ARRAY['hotdogostryy', 'spicyhotdog', 'острыйхотдог', 'хотдогострый']::text[]),
  ('5b7a3310-9a49-5bf2-a60b-ba385081e5ee', 'catalog-v1/fast-food-shawarma-rolls-chicken-shawarma.webp', 'catalog-v1/fast-food-shawarma-rolls-chicken-shawarma-thumb.webp', 'Шаурма с курицей.webp', 'Шаурма с курицей', 203028, ARRAY['chickenshawarma', 'shaurmaskuritsey', 'куринаяшаурма', 'шавермаскурицей', 'шаурмаскурицей']::text[]),
  ('e3c8a94a-843c-5a17-9eca-278e2f495f2c', 'catalog-v1/fast-food-shawarma-rolls-beef-shawarma.webp', 'catalog-v1/fast-food-shawarma-rolls-beef-shawarma-thumb.webp', 'Шаурма с говядиной.webp', 'Шаурма с говядиной', 218178, ARRAY['beefshawarma', 'shaurmasgovyadinoy', 'говяжьяшаурма', 'шавермасговядиной', 'шаурмасговядиной']::text[]),
  ('1d90b7f3-93fb-59de-88a9-d6736ea1859c', 'catalog-v1/fast-food-shawarma-rolls-caesar-wrap.webp', 'catalog-v1/fast-food-shawarma-rolls-caesar-wrap-thumb.webp', 'Цезарь-ролл.webp', 'Цезарь-ролл', 214636, ARRAY['caesarwrap', 'tsezarroll', 'роллцезарь', 'цезарьролл']::text[]),
  ('ecdc2dff-79a2-5953-9d21-2187bf15dd2a', 'catalog-v1/fast-food-snacks-french-fries.webp', 'catalog-v1/fast-food-snacks-french-fries-thumb.webp', 'Картофель фри.webp', 'Картофель фри', 213258, ARRAY['frenchfries', 'kartofelfri', 'картофельфри', 'фри']::text[]),
  ('60e8ce2e-cf10-548a-8de0-470af2c9c6ba', 'catalog-v1/fast-food-snacks-potato-wedges.webp', 'catalog-v1/fast-food-snacks-potato-wedges-thumb.webp', 'Картофельные дольки.webp', 'Картофельные дольки', 216838, ARRAY['kartofelpoderevenski', 'potatowedges', 'картофельныедольки', 'картофельподеревенски', 'картошкаподеревенски']::text[]),
  ('fa346637-42fa-5881-ae45-29731edabbff', 'catalog-v1/fast-food-snacks-chicken-nuggets.webp', 'catalog-v1/fast-food-snacks-chicken-nuggets-thumb.webp', 'Куриные наггетсы, 6 шт..webp', 'Куриные наггетсы, 6 шт.', 205146, ARRAY['chickennuggets', 'kurinyenaggetsy', 'куриныенаггетсы', 'куриныенаггетсы6шт', 'наггетсы']::text[]),
  ('95ab277e-c64b-5575-bf7e-01e92290dda6', 'catalog-v1/fast-food-snacks-mozzarella-sticks.webp', 'catalog-v1/fast-food-snacks-mozzarella-sticks-thumb.webp', 'Сырные палочки, 6 шт..webp', 'Сырные палочки, 6 шт.', 228198, ARRAY['mozzarellasticks', 'syrnyepalochki', 'сырныепалочки', 'сырныепалочки6шт']::text[]),
  ('6811c8eb-ee97-59f6-8a19-00043d57dd7a', 'catalog-v1/fast-food-snacks-onion-rings.webp', 'catalog-v1/fast-food-snacks-onion-rings-thumb.webp', 'Луковые кольца.webp', 'Луковые кольца', 218042, ARRAY['lukovyekoltsa', 'onionrings', 'луковыекольца']::text[])
)
INSERT INTO media (id, kind, mime, path, thumb_path, medium_path, width, height, size, original_name, alt)
SELECT photos.media_id::uuid, 'image', 'image/webp', photos.path, photos.thumb_path, photos.path,
       1400, 933, photos.size, photos.original_name, photos.alt
FROM photos
WHERE EXISTS (
  SELECT 1 FROM products p JOIN merenda_fast_food_category target ON target.id = p.category_id
  WHERE (regexp_replace(lower(translate(COALESCE(p.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(photos.aliases) OR regexp_replace(lower(translate(COALESCE(p.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(photos.aliases)) AND p.image_id IS NULL AND p.gif_id IS NULL
)
ON CONFLICT (id) DO NOTHING;

WITH photos (media_id, aliases) AS (
VALUES
  ('9462daa3-b5cd-52f4-95f1-582aa5d0dcb8', ARRAY['burger', 'burgerklassicheskiy', 'classicbeefburger', 'classicburger', 'klassicheskiyburger', 'бургерклассический', 'гамбургер', 'классическийбургер', 'классическийгамбургер']::text[]),
  ('8c7635e6-cfe2-5113-bfa5-81df873e8243', ARRAY['cheeseburger', 'chizburger', 'бургерссыром', 'чизбургер']::text[]),
  ('628d091d-3d99-5137-9b71-9d2f4b4fc044', ARRAY['doublecheeseburger', 'dvoynoychizburger', 'двойнойчизбургер']::text[]),
  ('0e2181e7-ea94-5574-9c5a-41b87236931f', ARRAY['chickenburger', 'chikenburger', 'бургерскурицей', 'куриныйбургер', 'чикенбургер']::text[]),
  ('1548c5f1-1ca9-57b4-b5fc-540e9d5dce6d', ARRAY['bbqburger', 'bbqбургер', 'burgerbbq', 'бургерbbq']::text[]),
  ('024fa079-3601-5a63-8298-42928faa28df', ARRAY['classichotdog', 'hotdog', 'hotdogklassicheskiy', 'классическийхотдог', 'хотдог', 'хотдогклассический']::text[]),
  ('017e736d-688d-5496-a697-d63a850cbac3', ARRAY['cheesehotdog', 'hotdogsyrnyy', 'сырныйхотдог', 'хотдогссыром', 'хотдогсырный']::text[]),
  ('8b1f19cb-b08e-5727-967d-1673fbcc0bfc', ARRAY['hotdogostryy', 'spicyhotdog', 'острыйхотдог', 'хотдогострый']::text[]),
  ('5b7a3310-9a49-5bf2-a60b-ba385081e5ee', ARRAY['chickenshawarma', 'shaurmaskuritsey', 'куринаяшаурма', 'шавермаскурицей', 'шаурмаскурицей']::text[]),
  ('e3c8a94a-843c-5a17-9eca-278e2f495f2c', ARRAY['beefshawarma', 'shaurmasgovyadinoy', 'говяжьяшаурма', 'шавермасговядиной', 'шаурмасговядиной']::text[]),
  ('1d90b7f3-93fb-59de-88a9-d6736ea1859c', ARRAY['caesarwrap', 'tsezarroll', 'роллцезарь', 'цезарьролл']::text[]),
  ('ecdc2dff-79a2-5953-9d21-2187bf15dd2a', ARRAY['frenchfries', 'kartofelfri', 'картофельфри', 'фри']::text[]),
  ('60e8ce2e-cf10-548a-8de0-470af2c9c6ba', ARRAY['kartofelpoderevenski', 'potatowedges', 'картофельныедольки', 'картофельподеревенски', 'картошкаподеревенски']::text[]),
  ('fa346637-42fa-5881-ae45-29731edabbff', ARRAY['chickennuggets', 'kurinyenaggetsy', 'куриныенаггетсы', 'куриныенаггетсы6шт', 'наггетсы']::text[]),
  ('95ab277e-c64b-5575-bf7e-01e92290dda6', ARRAY['mozzarellasticks', 'syrnyepalochki', 'сырныепалочки', 'сырныепалочки6шт']::text[]),
  ('6811c8eb-ee97-59f6-8a19-00043d57dd7a', ARRAY['lukovyekoltsa', 'onionrings', 'луковыекольца']::text[])
)
UPDATE products p SET image_id = photos.media_id::uuid, updated_at = now()
FROM photos, merenda_fast_food_category target
WHERE p.category_id = target.id AND (regexp_replace(lower(translate(COALESCE(p.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(photos.aliases) OR regexp_replace(lower(translate(COALESCE(p.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(photos.aliases))
  AND p.image_id IS NULL AND p.gif_id IS NULL
  AND EXISTS (SELECT 1 FROM media WHERE media.id = photos.media_id::uuid);
