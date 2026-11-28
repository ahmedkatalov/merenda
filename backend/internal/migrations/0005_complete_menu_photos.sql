-- Complete the existing menu's missing photos and category covers.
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
  ('3929cfa5-501e-4933-83e4-c3c6f7b2ba48'::uuid, ARRAY['boulssemgoy', 'боулссемгой']::text[], '33333333-0000-4000-8000-000000000004'::uuid, ARRAY['bowls', 'боулы']::text[], ARRAY['kitchen', 'кухня']::text[], '1eda8826-b05f-58cb-9f20-66ec16a6230a'::uuid),
  ('3970c0d6-d105-49c8-a11d-c60b9123c4c8'::uuid, ARRAY['pintsa4sezonabolshaya', 'пинца4сезонабольшая', 'пицца4сезонабольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '491db908-7698-5f0a-bcf1-239a3971aeb7'::uuid),
  ('452b8abe-3da0-414a-af81-6c986d528cb3'::uuid, ARRAY['pintsa4sezonasrednyaya', 'пинца4сезонасредняя', 'пицца4сезонасредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '491db908-7698-5f0a-bcf1-239a3971aeb7'::uuid),
  ('083ba297-ab86-4e73-b0bc-49c71ef29d5e'::uuid, ARRAY['pintsa4syrabolshaya', 'пинца4сырабольшая', 'пицца4сырабольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '4004cbd2-bcfa-5ccd-aaab-df651a5a1ce2'::uuid),
  ('fcd5b0db-13b9-46cc-9f4a-d84e7e2bf619'::uuid, ARRAY['pintsa4syrasrednyaya', 'пинца4сырасредняя', 'пицца4сырасредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '4004cbd2-bcfa-5ccd-aaab-df651a5a1ce2'::uuid),
  ('bfc0fb72-003c-4805-b62c-d834decaec55'::uuid, ARRAY['pintsadzhulettabolshaya', 'пинцаджульеттабольшая', 'пиццаджульеттабольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'e1c38e96-c954-5a45-b862-283bac7e110e'::uuid),
  ('48e1ade5-9842-42e8-bdb6-8639d0025916'::uuid, ARRAY['pintsadzhulettasrednyaya', 'пинцаджульеттасредняя', 'пиццаджульеттасредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'e1c38e96-c954-5a45-b862-283bac7e110e'::uuid),
  ('a9febeaf-ded2-4ae3-865e-227a4367428a'::uuid, ARRAY['pintsaassortibolshaya', 'пинцаассортибольшая', 'пиццаассортибольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'a1b38804-dc8c-5ebc-ba01-4ed93198a9c3'::uuid),
  ('17563f4a-dc6d-48f9-9d35-da43526ec6c3'::uuid, ARRAY['pintsaassortisrednyaya', 'пинцаассортисредняя', 'пиццаассортисредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'a1b38804-dc8c-5ebc-ba01-4ed93198a9c3'::uuid),
  ('fcd570b3-a728-4405-8a7d-58c627d2b8d6'::uuid, ARRAY['pintsaburgerbolshaya', 'пинцабургербольшая', 'пиццабургербольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'd6b64ae2-7a53-567c-bcd6-be480e248f02'::uuid),
  ('025cfabd-ef7a-4aa1-8b1f-a5c97f719a76'::uuid, ARRAY['pintsaburgersrednyaya', 'пинцабургерсредняя', 'пиццабургерсредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'd6b64ae2-7a53-567c-bcd6-be480e248f02'::uuid),
  ('9c3b4f42-e149-437a-82f6-22d81725c7f6'::uuid, ARRAY['pintsagribnayabolshaya', 'пинцагрибнаябольшая', 'пиццагрибнаябольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'fe5e047f-0fc8-510e-a13a-1367f593df61'::uuid),
  ('ec2c3fed-9e88-447d-b478-f2504fcbf285'::uuid, ARRAY['pintsagribnayasrednyaya', 'пинцагрибнаясредняя', 'пиццагрибнаясредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'fe5e047f-0fc8-510e-a13a-1367f593df61'::uuid),
  ('899b25c6-80e2-4eab-8dda-e2ce38ff2aff'::uuid, ARRAY['pintsazhyulenbolshaya', 'пинцажюльенбольшая', 'пиццажюльенбольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '415588f9-ebd0-5875-b13c-172ffe234650'::uuid),
  ('b828b475-042a-4b64-812c-44508f094594'::uuid, ARRAY['pintsazhyulensrednyaya', 'пинцажюльенсредняя', 'пиццажюльенсредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '415588f9-ebd0-5875-b13c-172ffe234650'::uuid),
  ('46150855-e903-4795-b3e7-0149e10a637f'::uuid, ARRAY['pintsakurinayabolshaya', 'пинцакуринаябольшая', 'пиццакуринаябольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '005e4f2c-7e76-5665-b63b-cc937808546c'::uuid),
  ('c2667068-8e79-4e23-9fa4-0d2726ded695'::uuid, ARRAY['pintsakurinayasrednyaya', 'пинцакуринаясредняя', 'пиццакуринаясредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '005e4f2c-7e76-5665-b63b-cc937808546c'::uuid),
  ('87cc9a7a-9005-421f-93a1-eacff19acf56'::uuid, ARRAY['pintsakurinayaassortibolshaya', 'пинцакуринаяассортибольшая', 'пиццакуринаяассортибольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '95c6abdb-4fb8-5dd1-b381-a0a2927378f0'::uuid),
  ('0bde42b8-246d-4769-80f1-6503f8eca6a3'::uuid, ARRAY['pintsakurinayaassortisrednyaya', 'пинцакуринаяассортисредняя', 'пиццакуринаяассортисредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '95c6abdb-4fb8-5dd1-b381-a0a2927378f0'::uuid),
  ('86941fa0-230f-4cd3-aad0-0a2e77aa749e'::uuid, ARRAY['pintsamyasnayabolshaya', 'пинцамяснаябольшая', 'пиццамяснаябольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '484b8e50-d9cb-5ee5-bcd0-e5040113e318'::uuid),
  ('3f680cbb-d035-4a30-a2cf-8467b9c57fac'::uuid, ARRAY['pintsamyasnayasrednyaya', 'пинцамяснаясредняя', 'пиццамяснаясредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '484b8e50-d9cb-5ee5-bcd0-e5040113e318'::uuid),
  ('b3b2f9e6-0240-4f9c-afde-2a172814164e'::uuid, ARRAY['pintsamyasnayaassortibolshaya', 'пинцамяснаяассортибольшая', 'пиццамяснаяассортибольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '0798ae25-7720-54d8-92b0-51b93d7947ba'::uuid),
  ('176559d2-db21-452f-a5e3-15bca3c815cb'::uuid, ARRAY['pintsamyasnayaassortisrednyaya', 'пинцамяснаяассортисредняя', 'пиццамяснаяассортисредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '0798ae25-7720-54d8-92b0-51b93d7947ba'::uuid),
  ('07f3f0bb-2eb5-4eef-8d7e-0d8e71fc40f9'::uuid, ARRAY['pintsaovsyanayabolshaya', 'пинцаовсянаябольшая', 'пиццаовсянаябольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '03856451-1a67-50a2-ac39-ae1b199d20f1'::uuid),
  ('9179536e-9550-4915-93e6-32d30400aa91'::uuid, ARRAY['pintsaovsyanayasrednyaya', 'пинцаовсянаясредняя', 'пиццаовсянаясредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '03856451-1a67-50a2-ac39-ae1b199d20f1'::uuid),
  ('85728463-f223-403d-b064-acecf582f833'::uuid, ARRAY['pintsapepperonibolshaya', 'пинцапепперонибольшая', 'пиццапепперонибольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'ef1c2e79-d295-5952-87d9-65675a14eff0'::uuid),
  ('3a0c931d-2aad-44f5-a570-4db02fef36b5'::uuid, ARRAY['pintsapepperonisrednyaya', 'пинцапепперонисредняя', 'пиццапепперонисредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'ef1c2e79-d295-5952-87d9-65675a14eff0'::uuid),
  ('e5b155f3-5923-453b-af02-ef94d66bc55b'::uuid, ARRAY['pintsaskrevetkoybolshaya', 'пинцаскреветкойбольшая', 'пиццаскреветкойбольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'd22420c0-bd95-5603-9211-8f9aab4a399a'::uuid),
  ('f80340df-c5ec-4b6e-8831-701e0fc514be'::uuid, ARRAY['pintsaskrevetkoysrednyaya', 'пинцаскреветкойсредняя', 'пиццаскреветкойсредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'd22420c0-bd95-5603-9211-8f9aab4a399a'::uuid),
  ('1a3df45a-b2ee-4008-b530-69498f9cf56c'::uuid, ARRAY['pintsasbornayabolshaya', 'пинцасборнаябольшая', 'пиццасборнаябольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'ec781f5d-5043-509b-bacb-96a29cd1c190'::uuid),
  ('026fe1a2-2aa9-4f55-ab83-fbebf0a2e4a5'::uuid, ARRAY['pintsasbornayasrednyaya', 'пинцасборнаясредняя', 'пиццасборнаясредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'ec781f5d-5043-509b-bacb-96a29cd1c190'::uuid),
  ('352ae461-8bfd-4495-8a52-ec51bfbae534'::uuid, ARRAY['pintsafribolshaya', 'пинцафрибольшая', 'пиццафрибольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '9ff74bfa-605c-598c-84ca-720d41299690'::uuid),
  ('b8a6d3d4-421e-4015-b5fa-ee290df177c6'::uuid, ARRAY['pintsafrisrednyaya', 'пинцафрисредняя', 'пиццафрисредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '9ff74bfa-605c-598c-84ca-720d41299690'::uuid),
  ('b50fe88e-88b1-49b2-95bf-6bc7ac4df84b'::uuid, ARRAY['pintsatsezarbolshaya', 'пинцацезарьбольшая', 'пиццацезарьбольшая']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '2a633d73-6b73-54d9-80cf-ee7c22116e3c'::uuid),
  ('36a47343-614c-4f97-bfd4-5aebaabeb266'::uuid, ARRAY['pintsatsezarsrednyaya', 'пинцацезарьсредняя', 'пиццацезарьсредняя']::text[], 'd795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], '2a633d73-6b73-54d9-80cf-ee7c22116e3c'::uuid),
  ('a667fbc0-12a5-4752-87cb-b7001f1efa36'::uuid, ARRAY['osetinskiypirogmyasnoy', 'осетинскийпирогмясной']::text[], '24759eb3-fd4a-454c-b9bc-b6d9d7645f1b'::uuid, ARRAY['pirogi', 'пироги']::text[], ARRAY['kitchen', 'кухня']::text[], '80e99a2a-245b-5a2f-ad07-9e7c2950edec'::uuid),
  ('60436a62-c5aa-4174-b4be-2609d9d68e28'::uuid, ARRAY['osetinskiypirogssyrom', 'осетинскийпирогссыром']::text[], '24759eb3-fd4a-454c-b9bc-b6d9d7645f1b'::uuid, ARRAY['pirogi', 'пироги']::text[], ARRAY['kitchen', 'кухня']::text[], '4de7b1af-43f3-5a2d-9b6e-5441b1582ff2'::uuid),
  ('9f23071a-a615-4227-99fe-5ad7e56dc82e'::uuid, ARRAY['khachapuri', 'хачапури']::text[], '24759eb3-fd4a-454c-b9bc-b6d9d7645f1b'::uuid, ARRAY['pirogi', 'пироги']::text[], ARRAY['kitchen', 'кухня']::text[], 'd721c87c-f815-5bdd-826a-5026db8d814f'::uuid),
  ('b5638997-7aa8-4ccd-92a0-a37fd3c74bec'::uuid, ARRAY['amerikano', 'американо']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '24723d5d-20dc-521f-855b-0d6155c9ace0'::uuid),
  ('38f77dea-66ae-432c-a9b7-45f3cdd109ba'::uuid, ARRAY['beshenyylosos', 'бешеныйлосось']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '91096d26-aac9-5ee0-9f94-acb4e3f16ac2'::uuid),
  ('12597d88-abef-46ec-8b97-6515e03f06b1'::uuid, ARRAY['goryachiyshik', 'горячийшик']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'c1424a8b-a727-5000-b06a-6f5b80e38a07'::uuid),
  ('7f7b8f76-7a74-4098-96a2-5670895757b7'::uuid, ARRAY['zapechyonnyyroll', 'запечённыйролл']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'bae64bb6-feab-5cf9-b583-be890619c9b4'::uuid),
  ('efbf5987-6d90-4a6d-9fb7-8a2f11e6ff84'::uuid, ARRAY['kaliforniyaskrabom', 'калифорнияскрабом']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '1c5190d0-3cde-5d8c-a30c-7eebe4015a97'::uuid),
  ('1cb4fc1c-f735-4357-a932-02cc980fc978'::uuid, ARRAY['kaliforniyaskrevetkoy', 'калифорнияскреветкой']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'f10b9e5b-a0d4-5451-bf41-f8f8cf3126e1'::uuid),
  ('b81aa66b-3fd9-4c45-a5cd-0c8c2f01271f'::uuid, ARRAY['kaliforniyaslososem', 'калифорнияслососем']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'c9b96143-a7dc-5d33-9630-49ea6bea8314'::uuid),
  ('2c533110-a75a-460f-8f56-d107485d5576'::uuid, ARRAY['krasnyydrakon', 'красныйдракон']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'cbe07c0c-a25a-5adb-a4ea-c17246e8c40e'::uuid),
  ('da940db0-b988-4b7e-b944-cd5e6bcd6a8b'::uuid, ARRAY['oysi', 'ойси']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'c3a6ca59-03d3-5bc7-bd38-46e82871030b'::uuid),
  ('5618934d-693f-4c3e-b40e-2fc8dd07c490'::uuid, ARRAY['sakura', 'сакура']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], 'f5c0d62b-b366-5fbe-9cbd-7b6c45665051'::uuid),
  ('32882172-6da7-42ed-a2c7-b99ed017d32e'::uuid, ARRAY['sendvichroll', 'сэндвичролл']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '386bd159-0e05-524a-b822-fa0cb1d015dc'::uuid),
  ('14a59274-36e7-4bf7-a90b-9b88417f8601'::uuid, ARRAY['syakimaki', 'сякимаки']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '09794b84-aac9-5735-8a1a-e69dc1e5071f'::uuid),
  ('3ba72221-4c4f-4661-ae80-62bad014d14f'::uuid, ARRAY['tayfun', 'тайфун']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '11c03ce0-cc6b-5da2-86c5-bb5f97f48cd1'::uuid),
  ('ad49f8e4-05b5-42a6-be0a-a006ed69e85c'::uuid, ARRAY['filadelfiya', 'филадельфия']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '6e19c262-6048-5d45-977a-731e694ea0ca'::uuid),
  ('dcd73e81-8515-48e6-ab43-6d55a2aec492'::uuid, ARRAY['tsezarroll', 'цезарьролл']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '0a0c61af-929e-5e30-ac5e-0e267a94c128'::uuid),
  ('652bacbb-e490-4674-a836-ed03bb38fd6a'::uuid, ARRAY['tsunami', 'цунами']::text[], 'f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '03688fe0-c22d-5677-be09-3af3c4e0bd35'::uuid),
  ('cd1d67ad-4ea0-44cc-abfa-7e18a282c97f'::uuid, ARRAY['kartoshkapoderevenski', 'картошкаподеревенски']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], '60e8ce2e-cf10-548a-8de0-470af2c9c6ba'::uuid),
  ('b92cca1c-8817-4d45-869b-2cb58f357aed'::uuid, ARRAY['kombomiks', 'комбомикс']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], '89d0a518-012d-58c6-8835-627632a5ba18'::uuid),
  ('e4116f63-6792-4c49-b159-a7686221d3c0'::uuid, ARRAY['lepyoshka', 'лепёшка']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], 'af63e88f-1b86-5070-868b-f940c2bf92b7'::uuid),
  ('20d43ef0-1c68-4169-b99e-06acdb2c1d76'::uuid, ARRAY['sousy', 'соусы']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], '19394200-23a3-5aff-88f6-50af89fb3e54'::uuid),
  ('7c33a17f-dff4-469b-9b97-edb3a351bc37'::uuid, ARRAY['stripsy', 'стрипсы']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], '062dd7ff-d2cc-5bc3-9375-861939424420'::uuid),
  ('55ff4e1c-90aa-47e7-b928-e5c086300231'::uuid, ARRAY['fileskartoshkoy', 'филескартошкой']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], '648349ca-9557-5580-b85a-8db91f5640c5'::uuid),
  ('abf765d8-f75d-4689-8e57-870418601eb0'::uuid, ARRAY['fribolshoy', 'фрибольшой']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], 'ecdc2dff-79a2-5953-9d21-2187bf15dd2a'::uuid),
  ('42131052-1b7c-4587-b60a-a5371d473eba'::uuid, ARRAY['frimalyy', 'фрималый']::text[], '4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], 'ecdc2dff-79a2-5953-9d21-2187bf15dd2a'::uuid),
  ('1d8784f1-d155-44fe-b52c-f752d518b616'::uuid, ARRAY['blekburger', 'блэкбургер']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], 'a24956ca-4647-579b-93e2-ca3142cebb2c'::uuid),
  ('9af48120-f077-4626-912d-c146c8e0cb8f'::uuid, ARRAY['gironatarelke', 'гиронатарелке']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '769eb6a3-b897-5dc0-a1ac-33753dbe5a12'::uuid),
  ('122b2748-50d8-42c4-a4e4-385e99623169'::uuid, ARRAY['donar', 'донар']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], 'c269e28a-2427-5413-b1ef-0726b1611b76'::uuid),
  ('c29e925d-4b99-40c5-8304-5b3aa53975a2'::uuid, ARRAY['kinker', 'кинкер']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '024696f9-7bb0-5124-92e0-a69a064404d3'::uuid),
  ('acf582a5-9d39-4b78-b91e-a726a151f1c9'::uuid, ARRAY['kristiburger', 'кристибургер']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], 'bd17c0b4-475e-576e-833a-58eb5cb3fc26'::uuid),
  ('8d2ab31a-389b-4c66-a683-bb40ed97ed54'::uuid, ARRAY['maksburgerxl', 'максбургерxl']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '58c758c4-3584-5a9b-a10e-4d1f6579a763'::uuid),
  ('4e5019f5-7442-48bd-a760-55f86f83e021'::uuid, ARRAY['maksiburger', 'максибургер']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '1cf06e8c-eaf6-5aca-ae94-a72008685f5d'::uuid),
  ('4cdbe7f6-b654-4249-803c-a732edd5c658'::uuid, ARRAY['sendvich', 'сэндвич']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], 'd10fff50-35ad-5072-8b42-a33e476de969'::uuid),
  ('7103e2f3-b4ba-445b-9548-07981c7442ef'::uuid, ARRAY['sendvichklab', 'сэндвичклаб']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '32b36e08-a8ff-5e08-83d1-ee640a022cef'::uuid),
  ('c192dc42-9595-4758-a32d-756a43c0d349'::uuid, ARRAY['turetskayashaurma', 'турецкаяшаурма']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '65502d73-6b1b-512b-91e0-9d3c9ee809f2'::uuid),
  ('dc89af22-8c91-4618-8781-561fa65c7fe7'::uuid, ARRAY['chikenroll', 'чикенролл']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '87a611f9-f48a-534c-a849-685de1be07f6'::uuid),
  ('76864ff5-4be9-4669-b440-ecdce6d32720'::uuid, ARRAY['shaurma', 'шаурма']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '5b7a3310-9a49-5bf2-a60b-ba385081e5ee'::uuid),
  ('18ff2df5-28b6-4101-97d1-8950f4905c0e'::uuid, ARRAY['shaurmavklyare', 'шаурмавкляре']::text[], 'ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '95d537ff-2901-58d1-b0cc-89e8aafbfcd5'::uuid),
  ('a479e0bc-6fa3-4944-9c47-4733c6c0b110'::uuid, ARRAY['siskalshtuchno', 'сискалштучно']::text[], '1d59175b-e416-4b1d-8d09-2c95bd857778'::uuid, ARRAY['vypechka', 'выпечка']::text[], ARRAY['kitchen', 'кухня']::text[], '62637ad2-31cf-5800-8cf2-3bccb331856d'::uuid)
) AS target (product_id, product_aliases, category_id, category_aliases, menu_aliases, media_id)
ON p.id = target.product_id OR (
  (regexp_replace(lower(translate(COALESCE(m.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.menu_aliases) OR regexp_replace(lower(translate(COALESCE(m.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.menu_aliases))
  AND (c.id = target.category_id OR (regexp_replace(lower(translate(COALESCE(c.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.category_aliases) OR regexp_replace(lower(translate(COALESCE(c.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.category_aliases)))
  AND (regexp_replace(lower(translate(COALESCE(p.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.product_aliases) OR regexp_replace(lower(translate(COALESCE(p.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.product_aliases))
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
  ('33333333-0000-4000-8000-000000000001'::uuid, ARRAY['breakfast', 'завтракицелыйдень']::text[], ARRAY['kitchen', 'кухня']::text[], '29e2ba89-3b22-5f25-b661-1a9062466f67'::uuid),
  ('33333333-0000-4000-8000-000000000002'::uuid, ARRAY['salads', 'салаты']::text[], ARRAY['kitchen', 'кухня']::text[], 'c911058b-7777-5bd2-84aa-e34c51f55ac1'::uuid),
  ('33333333-0000-4000-8000-000000000003'::uuid, ARRAY['soups', 'супы']::text[], ARRAY['kitchen', 'кухня']::text[], '7ba3b3ee-71b6-5e44-ad5d-0790d13f6f84'::uuid),
  ('33333333-0000-4000-8000-000000000004'::uuid, ARRAY['bowls', 'боулы']::text[], ARRAY['kitchen', 'кухня']::text[], '1eda8826-b05f-58cb-9f20-66ec16a6230a'::uuid),
  ('33333333-0000-4000-8000-000000000005'::uuid, ARRAY['pasta', 'паста']::text[], ARRAY['kitchen', 'кухня']::text[], 'd4463f0b-f52e-54f9-b475-c42e99fe8c51'::uuid),
  ('d795f286-8cc2-40f1-9de8-511678f192e8'::uuid, ARRAY['pintsa', 'пинца', 'пицца']::text[], ARRAY['kitchen', 'кухня']::text[], 'ef1c2e79-d295-5952-87d9-65675a14eff0'::uuid),
  ('24759eb3-fd4a-454c-b9bc-b6d9d7645f1b'::uuid, ARRAY['pirogi', 'пироги']::text[], ARRAY['kitchen', 'кухня']::text[], '80e99a2a-245b-5a2f-ad07-9e7c2950edec'::uuid),
  ('33333333-0000-4000-8000-000000000006'::uuid, ARRAY['hot', 'горячиеблюда']::text[], ARRAY['kitchen', 'кухня']::text[], 'b0d56c97-4505-5ac1-93af-f0f3540ae2d7'::uuid),
  ('f334e9e6-2e3b-4d64-ae5c-50abe69e0c0e'::uuid, ARRAY['sushi', 'суши']::text[], ARRAY['kitchen', 'кухня']::text[], '6e19c262-6048-5d45-977a-731e694ea0ca'::uuid),
  ('4a40a781-c9e4-462c-aae9-8c03cfe01bc7'::uuid, ARRAY['garniry', 'гарниры']::text[], ARRAY['kitchen', 'кухня']::text[], '89d0a518-012d-58c6-8835-627632a5ba18'::uuid),
  ('ea920766-f2ad-4ac9-9412-09435f2dc857'::uuid, ARRAY['fastfood', 'fastfud', 'фастфуд', 'фастфуды']::text[], ARRAY['kitchen', 'кухня']::text[], '9462daa3-b5cd-52f4-95f1-582aa5d0dcb8'::uuid),
  ('1d59175b-e416-4b1d-8d09-2c95bd857778'::uuid, ARRAY['vypechka', 'выпечка']::text[], ARRAY['kitchen', 'кухня']::text[], '62637ad2-31cf-5800-8cf2-3bccb331856d'::uuid),
  ('33333333-0000-4000-8000-000000000011'::uuid, ARRAY['coffee', 'кофе']::text[], ARRAY['bar', 'бар']::text[], '7add4b8f-e072-5a73-8816-64727b0233cd'::uuid),
  ('a2185a73-c449-45dd-8762-2d142861a763'::uuid, ARRAY['raf', 'раф']::text[], ARRAY['bar', 'бар']::text[], 'b6db3073-97a6-58e7-9851-1da4096fe1d2'::uuid),
  ('7aab34c0-7dd6-40c1-a869-ef1645dca3d0'::uuid, ARRAY['kokteyli', 'коктейли']::text[], ARRAY['bar', 'бар']::text[], '0da5cd25-0197-559f-9252-b185a6071217'::uuid),
  ('93e5ef30-4959-404f-b245-b71c85ff040a'::uuid, ARRAY['freshi', 'фреши']::text[], ARRAY['bar', 'бар']::text[], '36123bc6-f69a-5756-a0a9-aed33f4c53e9'::uuid),
  ('126843d5-b3ef-45cf-8c89-2cbad5cb0420'::uuid, ARRAY['limonady', 'лимонады']::text[], ARRAY['bar', 'бар']::text[], '47d50704-92b1-5acf-aa8b-2b324a8b9204'::uuid),
  ('6fa4a248-220e-48e7-bf5b-4afd9b7e38e6'::uuid, ARRAY['mokhito', 'мохито']::text[], ARRAY['bar', 'бар']::text[], '90899554-099e-5ed6-a247-0c1ebe9da71e'::uuid),
  ('a4b2c790-90ec-4620-855d-36b4b9d751c4'::uuid, ARRAY['toniziruyushchienapitki', 'тонизирующиенапитки']::text[], ARRAY['bar', 'бар']::text[], '21b5cdf8-3517-5ead-bbda-28510c9d8b89'::uuid),
  ('ace6c16d-9883-4a31-98c3-008b18492a53'::uuid, ARRAY['gazirovannyenapitki', 'газированныенапитки']::text[], ARRAY['bar', 'бар']::text[], 'd25f8669-76b2-5485-af6a-4af0ab26eb72'::uuid),
  ('33333333-0000-4000-8000-000000000012'::uuid, ARRAY['tea', 'чай']::text[], ARRAY['bar', 'бар']::text[], 'ff40b652-02ab-57f3-9216-4dab21228e09'::uuid),
  ('33333333-0000-4000-8000-000000000013'::uuid, ARRAY['cold', 'холодныенапитки']::text[], ARRAY['bar', 'бар']::text[], '168b3269-7391-5bfb-8175-91ca42f05397'::uuid),
  ('33333333-0000-4000-8000-000000000014'::uuid, ARRAY['desserts', 'десерты']::text[], ARRAY['bar', 'бар']::text[], '4b866871-671a-55d4-8622-4dffdb077e28'::uuid)
) AS target (category_id, category_aliases, menu_aliases, media_id)
ON c.id = target.category_id OR ((regexp_replace(lower(translate(COALESCE(m.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.menu_aliases) OR regexp_replace(lower(translate(COALESCE(m.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.menu_aliases)) AND (regexp_replace(lower(translate(COALESCE(c.slug, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.category_aliases) OR regexp_replace(lower(translate(COALESCE(c.name, ''), 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ', 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя')), '[^a-zа-яё0-9]', '', 'g') = ANY(target.category_aliases)))
WHERE c.image_id IS NULL;

WITH photos (media_id, path, thumb_path, original_name, alt, size) AS (
VALUES
  ('005e4f2c-7e76-5665-b63b-cc937808546c', 'catalog-v1/remaining-pizza-chicken.webp', 'catalog-v1/remaining-pizza-chicken-thumb.webp', 'Пицца куриная.webp', 'Пицца куриная', 279728),
  ('024696f9-7bb0-5124-92e0-a69a064404d3', 'catalog-v1/remaining-fastfood-kinker.webp', 'catalog-v1/remaining-fastfood-kinker-thumb.webp', 'Кинкер.webp', 'Кинкер', 201648),
  ('03688fe0-c22d-5677-be09-3af3c4e0bd35', 'catalog-v1/remaining-sushi-tsunami.webp', 'catalog-v1/remaining-sushi-tsunami-thumb.webp', 'Цунами.webp', 'Цунами', 190900),
  ('03856451-1a67-50a2-ac39-ae1b199d20f1', 'catalog-v1/remaining-pizza-oat.webp', 'catalog-v1/remaining-pizza-oat-thumb.webp', 'Пицца овсяная.webp', 'Пицца овсяная', 277686),
  ('062dd7ff-d2cc-5bc3-9375-861939424420', 'catalog-v1/remaining-sides-chicken-strips.webp', 'catalog-v1/remaining-sides-chicken-strips-thumb.webp', 'Стрипсы.webp', 'Стрипсы', 246792),
  ('0798ae25-7720-54d8-92b0-51b93d7947ba', 'catalog-v1/remaining-pizza-meat-assorti.webp', 'catalog-v1/remaining-pizza-meat-assorti-thumb.webp', 'Пицца мясная ассорти.webp', 'Пицца мясная ассорти', 280674),
  ('09794b84-aac9-5735-8a1a-e69dc1e5071f', 'catalog-v1/remaining-sushi-salmon-maki.webp', 'catalog-v1/remaining-sushi-salmon-maki-thumb.webp', 'Сяки маки.webp', 'Сяки маки', 175980),
  ('0a0c61af-929e-5e30-ac5e-0e267a94c128', 'catalog-v1/remaining-sushi-caesar.webp', 'catalog-v1/remaining-sushi-caesar-thumb.webp', 'Цезарь ролл.webp', 'Цезарь ролл', 202260),
  ('0da5cd25-0197-559f-9252-b185a6071217', 'catalog-v1/kokteyli-klubnichnyy.webp', 'catalog-v1/kokteyli-klubnichnyy-thumb.webp', 'Клубничный.webp', 'Клубничный', 147590),
  ('11c03ce0-cc6b-5da2-86c5-bb5f97f48cd1', 'catalog-v1/remaining-sushi-typhoon.webp', 'catalog-v1/remaining-sushi-typhoon-thumb.webp', 'Тайфун.webp', 'Тайфун', 189274),
  ('168b3269-7391-5bfb-8175-91ca42f05397', 'catalog-v1/cold-ays-latte.webp', 'catalog-v1/cold-ays-latte-thumb.webp', 'Айс латте.webp', 'Айс латте', 162184),
  ('19394200-23a3-5aff-88f6-50af89fb3e54', 'catalog-v1/remaining-sides-sauces.webp', 'catalog-v1/remaining-sides-sauces-thumb.webp', 'Соусы.webp', 'Соусы', 176362),
  ('1c5190d0-3cde-5d8c-a30c-7eebe4015a97', 'catalog-v1/remaining-sushi-california-crab.webp', 'catalog-v1/remaining-sushi-california-crab-thumb.webp', 'Калифорния с крабом.webp', 'Калифорния с крабом', 216928),
  ('1cf06e8c-eaf6-5aca-ae94-a72008685f5d', 'catalog-v1/remaining-fastfood-maxi-burger.webp', 'catalog-v1/remaining-fastfood-maxi-burger-thumb.webp', 'Макси бургер.webp', 'Макси бургер', 237844),
  ('1eda8826-b05f-58cb-9f20-66ec16a6230a', 'catalog-v1/remaining-salmon-bowl.webp', 'catalog-v1/remaining-salmon-bowl-thumb.webp', 'Боул с сёмгой.webp', 'Боул с сёмгой', 269712),
  ('21b5cdf8-3517-5ead-bbda-28510c9d8b89', 'catalog-v1/toniziruyushchie-napitki-apel-sinovyy-bambl.webp', 'catalog-v1/toniziruyushchie-napitki-apel-sinovyy-bambl-thumb.webp', 'Апельсиновый бамбл.webp', 'Апельсиновый бамбл', 188644),
  ('24723d5d-20dc-521f-855b-0d6155c9ace0', 'catalog-v1/remaining-sushi-americano.webp', 'catalog-v1/remaining-sushi-americano-thumb.webp', 'Американо — ролл.webp', 'Американо — ролл', 223726),
  ('29e2ba89-3b22-5f25-b661-1a9062466f67', 'catalog-v1/breakfast-syrniki.webp', 'catalog-v1/breakfast-syrniki-thumb.webp', 'Сырники со сметаной и вишнёвым соусом.webp', 'Сырники со сметаной и вишнёвым соусом', 206312),
  ('2a633d73-6b73-54d9-80cf-ee7c22116e3c', 'catalog-v1/remaining-pizza-caesar.webp', 'catalog-v1/remaining-pizza-caesar-thumb.webp', 'Пицца цезарь.webp', 'Пицца цезарь', 256212),
  ('32b36e08-a8ff-5e08-83d1-ee640a022cef', 'catalog-v1/remaining-fastfood-club-sandwich.webp', 'catalog-v1/remaining-fastfood-club-sandwich-thumb.webp', 'Сэндвич клаб.webp', 'Сэндвич клаб', 242160),
  ('36123bc6-f69a-5756-a0a9-aed33f4c53e9', 'catalog-v1/freshi-apel-sinovyy-fresh.webp', 'catalog-v1/freshi-apel-sinovyy-fresh-thumb.webp', 'Апельсиновый фреш.webp', 'Апельсиновый фреш', 195950),
  ('386bd159-0e05-524a-b822-fa0cb1d015dc', 'catalog-v1/remaining-sushi-sandwich-roll.webp', 'catalog-v1/remaining-sushi-sandwich-roll-thumb.webp', 'Сэндвич ролл.webp', 'Сэндвич ролл', 233618),
  ('4004cbd2-bcfa-5ccd-aaab-df651a5a1ce2', 'catalog-v1/remaining-pizza-four-cheese.webp', 'catalog-v1/remaining-pizza-four-cheese-thumb.webp', 'Пицца 4 сыра.webp', 'Пицца 4 сыра', 255440),
  ('415588f9-ebd0-5875-b13c-172ffe234650', 'catalog-v1/remaining-pizza-julienne.webp', 'catalog-v1/remaining-pizza-julienne-thumb.webp', 'Пицца жюльен.webp', 'Пицца жюльен', 300842),
  ('47d50704-92b1-5acf-aa8b-2b324a8b9204', 'catalog-v1/limonady-mango-marakuyya.webp', 'catalog-v1/limonady-mango-marakuyya-thumb.webp', 'Манго-маракуйя.webp', 'Манго-маракуйя', 156674),
  ('484b8e50-d9cb-5ee5-bcd0-e5040113e318', 'catalog-v1/remaining-pizza-meat.webp', 'catalog-v1/remaining-pizza-meat-thumb.webp', 'Пицца мясная.webp', 'Пицца мясная', 272652),
  ('491db908-7698-5f0a-bcf1-239a3971aeb7', 'catalog-v1/remaining-pizza-four-seasons.webp', 'catalog-v1/remaining-pizza-four-seasons-thumb.webp', 'Пицца 4 сезона.webp', 'Пицца 4 сезона', 287702),
  ('4b866871-671a-55d4-8622-4dffdb077e28', 'catalog-v1/desserts-cheesecake.webp', 'catalog-v1/desserts-cheesecake-thumb.webp', 'Чизкейк.webp', 'Чизкейк', 167098),
  ('4de7b1af-43f3-5a2d-9b6e-5441b1582ff2', 'catalog-v1/remaining-ossetian-cheese-pie.webp', 'catalog-v1/remaining-ossetian-cheese-pie-thumb.webp', 'Осетинский пирог с сыром.webp', 'Осетинский пирог с сыром', 236852),
  ('58c758c4-3584-5a9b-a10e-4d1f6579a763', 'catalog-v1/remaining-fastfood-max-xl.webp', 'catalog-v1/remaining-fastfood-max-xl-thumb.webp', 'Макс бургер XL.webp', 'Макс бургер XL', 231632),
  ('5b7a3310-9a49-5bf2-a60b-ba385081e5ee', 'catalog-v1/fast-food-shawarma-rolls-chicken-shawarma.webp', 'catalog-v1/fast-food-shawarma-rolls-chicken-shawarma-thumb.webp', 'Шаурма с курицей.webp', 'Шаурма с курицей', 203028),
  ('60e8ce2e-cf10-548a-8de0-470af2c9c6ba', 'catalog-v1/fast-food-snacks-potato-wedges.webp', 'catalog-v1/fast-food-snacks-potato-wedges-thumb.webp', 'Картофельные дольки.webp', 'Картофельные дольки', 216838),
  ('62637ad2-31cf-5800-8cf2-3bccb331856d', 'catalog-v1/remaining-bakery-siskal.webp', 'catalog-v1/remaining-bakery-siskal-thumb.webp', 'Сискал, штучно.webp', 'Сискал, штучно', 269126),
  ('648349ca-9557-5580-b85a-8db91f5640c5', 'catalog-v1/remaining-sides-chicken-fries.webp', 'catalog-v1/remaining-sides-chicken-fries-thumb.webp', 'Филе с картошкой.webp', 'Филе с картошкой', 235676),
  ('65502d73-6b1b-512b-91e0-9d3c9ee809f2', 'catalog-v1/remaining-fastfood-turkish-shawarma.webp', 'catalog-v1/remaining-fastfood-turkish-shawarma-thumb.webp', 'Турецкая шаурма.webp', 'Турецкая шаурма', 236334),
  ('6e19c262-6048-5d45-977a-731e694ea0ca', 'catalog-v1/remaining-sushi-philadelphia.webp', 'catalog-v1/remaining-sushi-philadelphia-thumb.webp', 'Филадельфия.webp', 'Филадельфия', 180778),
  ('769eb6a3-b897-5dc0-a1ac-33753dbe5a12', 'catalog-v1/remaining-fastfood-gyro-plate.webp', 'catalog-v1/remaining-fastfood-gyro-plate-thumb.webp', 'Гиро на тарелке.webp', 'Гиро на тарелке', 251556),
  ('7add4b8f-e072-5a73-8816-64727b0233cd', 'catalog-v1/coffee-cappuccino.webp', 'catalog-v1/coffee-cappuccino-thumb.webp', 'Капучино средний.webp', 'Капучино средний', 201856),
  ('7ba3b3ee-71b6-5e44-ad5d-0790d13f6f84', 'catalog-v1/soups-tom-yum.webp', 'catalog-v1/soups-tom-yum-thumb.webp', 'Том ям.webp', 'Том ям', 203144),
  ('80e99a2a-245b-5a2f-ad07-9e7c2950edec', 'catalog-v1/remaining-ossetian-meat-pie.webp', 'catalog-v1/remaining-ossetian-meat-pie-thumb.webp', 'Осетинский пирог мясной.webp', 'Осетинский пирог мясной', 249684),
  ('87a611f9-f48a-534c-a849-685de1be07f6', 'catalog-v1/remaining-fastfood-chicken-roll.webp', 'catalog-v1/remaining-fastfood-chicken-roll-thumb.webp', 'Чикен ролл.webp', 'Чикен ролл', 223936),
  ('89d0a518-012d-58c6-8835-627632a5ba18', 'catalog-v1/remaining-sides-combo.webp', 'catalog-v1/remaining-sides-combo-thumb.webp', 'Комбо микс.webp', 'Комбо микс', 252244),
  ('90899554-099e-5ed6-a247-0c1ebe9da71e', 'catalog-v1/mokhito-mokhito-klassicheskiy.webp', 'catalog-v1/mokhito-mokhito-klassicheskiy-thumb.webp', 'Мохито классический.webp', 'Мохито классический', 234692),
  ('91096d26-aac9-5ee0-9f94-acb4e3f16ac2', 'catalog-v1/remaining-sushi-spicy-salmon.webp', 'catalog-v1/remaining-sushi-spicy-salmon-thumb.webp', 'Бешеный лосось.webp', 'Бешеный лосось', 205962),
  ('9462daa3-b5cd-52f4-95f1-582aa5d0dcb8', 'catalog-v1/fast-food-burgers-classic-beef-burger.webp', 'catalog-v1/fast-food-burgers-classic-beef-burger-thumb.webp', 'Классический бургер.webp', 'Классический бургер', 195130),
  ('95c6abdb-4fb8-5dd1-b381-a0a2927378f0', 'catalog-v1/remaining-pizza-chicken-assorti.webp', 'catalog-v1/remaining-pizza-chicken-assorti-thumb.webp', 'Пицца куриная ассорти.webp', 'Пицца куриная ассорти', 262738),
  ('95d537ff-2901-58d1-b0cc-89e8aafbfcd5', 'catalog-v1/remaining-fastfood-battered-shawarma.webp', 'catalog-v1/remaining-fastfood-battered-shawarma-thumb.webp', 'Шаурма в кляре.webp', 'Шаурма в кляре', 231460),
  ('9ff74bfa-605c-598c-84ca-720d41299690', 'catalog-v1/remaining-pizza-fries.webp', 'catalog-v1/remaining-pizza-fries-thumb.webp', 'Пицца фри.webp', 'Пицца фри', 263022),
  ('a1b38804-dc8c-5ebc-ba01-4ed93198a9c3', 'catalog-v1/remaining-pizza-assorti.webp', 'catalog-v1/remaining-pizza-assorti-thumb.webp', 'Пицца ассорти.webp', 'Пицца ассорти', 293532),
  ('a24956ca-4647-579b-93e2-ca3142cebb2c', 'catalog-v1/remaining-fastfood-black-burger.webp', 'catalog-v1/remaining-fastfood-black-burger-thumb.webp', 'Блэк бургер.webp', 'Блэк бургер', 220188),
  ('af63e88f-1b86-5070-868b-f940c2bf92b7', 'catalog-v1/remaining-sides-flatbread.webp', 'catalog-v1/remaining-sides-flatbread-thumb.webp', 'Лепёшка.webp', 'Лепёшка', 242858),
  ('b0d56c97-4505-5ac1-93af-f0f3540ae2d7', 'catalog-v1/hot-medallions.webp', 'catalog-v1/hot-medallions-thumb.webp', 'Медальоны в грибном соусе с картофельным пюре.webp', 'Медальоны в грибном соусе с картофельным пюре', 240398),
  ('b6db3073-97a6-58e7-9851-1da4096fe1d2', 'catalog-v1/raf-raf-fistashkovyy.webp', 'catalog-v1/raf-raf-fistashkovyy-thumb.webp', 'Раф фисташковый.webp', 'Раф фисташковый', 193702),
  ('bae64bb6-feab-5cf9-b583-be890619c9b4', 'catalog-v1/remaining-sushi-baked.webp', 'catalog-v1/remaining-sushi-baked-thumb.webp', 'Запечённый ролл.webp', 'Запечённый ролл', 211880),
  ('bd17c0b4-475e-576e-833a-58eb5cb3fc26', 'catalog-v1/remaining-fastfood-kristi-burger.webp', 'catalog-v1/remaining-fastfood-kristi-burger-thumb.webp', 'Кристи бургер.webp', 'Кристи бургер', 189558),
  ('c1424a8b-a727-5000-b06a-6f5b80e38a07', 'catalog-v1/remaining-sushi-hot-chic.webp', 'catalog-v1/remaining-sushi-hot-chic-thumb.webp', 'Горячий шик.webp', 'Горячий шик', 216640),
  ('c269e28a-2427-5413-b1ef-0726b1611b76', 'catalog-v1/remaining-fastfood-doner.webp', 'catalog-v1/remaining-fastfood-doner-thumb.webp', 'Донар.webp', 'Донар', 237676),
  ('c3a6ca59-03d3-5bc7-bd38-46e82871030b', 'catalog-v1/remaining-sushi-oishi.webp', 'catalog-v1/remaining-sushi-oishi-thumb.webp', 'Ойси.webp', 'Ойси', 202278),
  ('c911058b-7777-5bd2-84aa-e34c51f55ac1', 'catalog-v1/salads-caesar-chicken.webp', 'catalog-v1/salads-caesar-chicken-thumb.webp', 'Цезарь с курицей.webp', 'Цезарь с курицей', 245740),
  ('c9b96143-a7dc-5d33-9630-49ea6bea8314', 'catalog-v1/remaining-sushi-california-salmon.webp', 'catalog-v1/remaining-sushi-california-salmon-thumb.webp', 'Калифорния с лососем.webp', 'Калифорния с лососем', 212826),
  ('cbe07c0c-a25a-5adb-a4ea-c17246e8c40e', 'catalog-v1/remaining-sushi-red-dragon.webp', 'catalog-v1/remaining-sushi-red-dragon-thumb.webp', 'Красный дракон.webp', 'Красный дракон', 173272),
  ('d10fff50-35ad-5072-8b42-a33e476de969', 'catalog-v1/remaining-fastfood-sandwich.webp', 'catalog-v1/remaining-fastfood-sandwich-thumb.webp', 'Сэндвич.webp', 'Сэндвич', 224196),
  ('d22420c0-bd95-5603-9211-8f9aab4a399a', 'catalog-v1/remaining-pizza-shrimp.webp', 'catalog-v1/remaining-pizza-shrimp-thumb.webp', 'Пицца с креветкой.webp', 'Пицца с креветкой', 241284),
  ('d25f8669-76b2-5485-af6a-4af0ab26eb72', 'catalog-v1/gazirovannye-napitki-koka-kola.webp', 'catalog-v1/gazirovannye-napitki-koka-kola-thumb.webp', 'Кока-кола.webp', 'Кока-кола', 240074),
  ('d4463f0b-f52e-54f9-b475-c42e99fe8c51', 'catalog-v1/pasta-fettuccine-chicken.webp', 'catalog-v1/pasta-fettuccine-chicken-thumb.webp', 'Фетучини с курицей и грибами.webp', 'Фетучини с курицей и грибами', 219634),
  ('d6b64ae2-7a53-567c-bcd6-be480e248f02', 'catalog-v1/remaining-pizza-burger.webp', 'catalog-v1/remaining-pizza-burger-thumb.webp', 'Пицца бургер.webp', 'Пицца бургер', 262974),
  ('d721c87c-f815-5bdd-826a-5026db8d814f', 'catalog-v1/remaining-khachapuri.webp', 'catalog-v1/remaining-khachapuri-thumb.webp', 'Хачапури.webp', 'Хачапури', 228744),
  ('e1c38e96-c954-5a45-b862-283bac7e110e', 'catalog-v1/remaining-pizza-juliet.webp', 'catalog-v1/remaining-pizza-juliet-thumb.webp', 'Пицца Джульетта.webp', 'Пицца Джульетта', 296496),
  ('ec781f5d-5043-509b-bacb-96a29cd1c190', 'catalog-v1/remaining-pizza-mixed.webp', 'catalog-v1/remaining-pizza-mixed-thumb.webp', 'Пицца сборная.webp', 'Пицца сборная', 287946),
  ('ecdc2dff-79a2-5953-9d21-2187bf15dd2a', 'catalog-v1/fast-food-snacks-french-fries.webp', 'catalog-v1/fast-food-snacks-french-fries-thumb.webp', 'Картофель фри.webp', 'Картофель фри', 213258),
  ('ef1c2e79-d295-5952-87d9-65675a14eff0', 'catalog-v1/remaining-pizza-pepperoni.webp', 'catalog-v1/remaining-pizza-pepperoni-thumb.webp', 'Пицца пепперони.webp', 'Пицца пепперони', 266160),
  ('f10b9e5b-a0d4-5451-bf41-f8f8cf3126e1', 'catalog-v1/remaining-sushi-california-shrimp.webp', 'catalog-v1/remaining-sushi-california-shrimp-thumb.webp', 'Калифорния с креветкой.webp', 'Калифорния с креветкой', 218586),
  ('f5c0d62b-b366-5fbe-9cbd-7b6c45665051', 'catalog-v1/remaining-sushi-sakura.webp', 'catalog-v1/remaining-sushi-sakura-thumb.webp', 'Сакура.webp', 'Сакура', 199214),
  ('fe5e047f-0fc8-510e-a13a-1367f593df61', 'catalog-v1/remaining-pizza-mushroom.webp', 'catalog-v1/remaining-pizza-mushroom-thumb.webp', 'Пицца грибная.webp', 'Пицца грибная', 262290),
  ('ff40b652-02ab-57f3-9216-4dab21228e09', 'catalog-v1/tea-black-tea.webp', 'catalog-v1/tea-black-tea-thumb.webp', 'Чёрный чай.webp', 'Чёрный чай', 218228)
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
