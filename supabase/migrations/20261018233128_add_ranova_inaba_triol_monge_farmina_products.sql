/*
# Add Ranova, Triol, Inaba, Monge, Farmina, and more cat products

1. New catalog rows
- Adds Ranova freeze-dried treats and complete food, Mr. Crunch stroller, Triol interactive toys and carrier, Inaba Yaki Sasami and Yaki Tuna treats, Village Treats pill treats, Monge Grill Cat pouches, Tit Bit hematogen, Farmina Vet Life, and Craftia Galena Renal to the `cats` category.
- Each flavor, recipe, and product type is stored as its own row.
- Products with multiple package sizes share a `group_key` so the storefront shows one card with selectable sizes.

2. Price handling
- Stores all supplied prices in Russian rubles.
- Inaba Yaki Tuna Shirasu has a discounted price (80 ₽) and an old price (160 ₽).
- Tit Bit Hematogen is marked with the "Акция" badge as supplied.
- For multi-size dry foods, the smallest package keeps the supplied price and larger packages are stored with `price = NULL`.
- No extra “Новинка” or “Хит” labels are stored beyond the supplied "Акция" badge.

3. Security
- Uses the existing catalog RLS and public read policy.
- No new browser write permissions are introduced.

4. Important notes
- This migration is additive and safe to re-run by slug.
- No existing catalog rows are deleted.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, old_price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price, v.old_price, v.badge, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('ranova-freeze-dried-salmon', 'ranova-freeze-dried-salmon', 'Ранова лакомство для кошек сублимированное', 'Лосось · 50 г', 'Ранова (Ranova)', 998, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 220),
  ('ranova-freeze-dried-tuna', 'ranova-freeze-dried-tuna', 'Ранова лакомство для кошек сублимированное', 'Тунец · 50 г', 'Ранова (Ranova)', 998, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 221),
  ('mr-crunch-stroller-beige', 'mr-crunch-stroller-beige', 'МИСТЕР КРАНЧ коляска прогулочная для собак и кошек', 'Бежевая · макс. нагрузка 15 кг', 'Мистер Кранч (Mr.Kranch)', 12980, NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', 222),
  ('triol-smart-toys-carnival', 'triol-smart-toys-carnival', 'ТРИОЛ игрушка развивающая для кошек «Карнавал»', '250×250×360 мм · серия SMART TOYS', 'Триол (Triol)', 1166, NULL, NULL, 'from-[#e8def0] to-[#fbf7fd]', 223),
  ('triol-smart-toys-pyramid', 'triol-smart-toys-pyramid', 'ТРИОЛ игрушка развивающая для кошек «Пирамида»', 'd250×160/360 мм · серия SMART TOYS', 'Триол (Triol)', 1298, NULL, NULL, 'from-[#e8def0] to-[#fbf7fd]', 224),
  ('triol-travel-carrier-bones', 'triol-travel-carrier-bones-l', 'ТРИОЛ Переноска для животных с металлической дверцей «Косточки»', 'L · розовая · 600×390×350 мм · серия TRAVEL', 'Триол (Triol)', 4940, NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', 225),
  ('triol-travel-carrier-bones', 'triol-travel-carrier-bones-s', 'ТРИОЛ Переноска для животных с металлической дверцей «Косточки»', 'S · розовая · 480×300×280 мм · серия TRAVEL', 'Триол (Triol)', 3192, NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', 226),
  ('inaba-yaki-sasami-chicken-beef', 'inaba-yaki-sasami-chicken-beef', 'ИНАБА INABA YAKI SASAMI лакомство для кошек', 'Куриное филе со вкусом говядины · 26 г', 'Инаба (Inaba)', 196, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 227),
  ('inaba-yaki-sasami-chicken-crab', 'inaba-yaki-sasami-chicken-crab', 'ИНАБА INABA YAKI SASAMI лакомство для кошек', 'Куриное филе со вкусом краба · 26 г', 'Инаба (Inaba)', 196, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 228),
  ('village-treats-pill-duck', 'village-treats-pill-duck', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА угощение для кошек для удобного приёма таблеток', 'С уткой · 40 г', 'Деревенские лакомства', 159, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 229),
  ('village-treats-pill-beef', 'village-treats-pill-beef', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА угощение для кошек для удобного приёма таблеток', 'С говядиной · 40 г', 'Деревенские лакомства', 159, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 230),
  ('monge-grill-cat-chicken', 'monge-grill-cat-chicken', 'МОНЖ GRILL CAT пауч для кошек', 'Итальянская курица · кусочки в желе · 85 г', 'Монж (Monge)', 123, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', 231),
  ('monge-grill-cat-rabbit', 'monge-grill-cat-rabbit', 'МОНЖ GRILL CAT пауч для кошек', 'Итальянский кролик · кусочки в желе · 85 г', 'Монж (Monge)', 123, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', 232),
  ('titbit-hematogen-immuno', 'titbit-hematogen-immuno', 'ТИТБИТ лакомство для кошек гематоген мясной Immuno', '30 г', 'Тит Бит (Tit Bit)', 69, NULL, 'Акция', 'from-[#f5e5be] to-[#fff9e7]', 233),
  ('inaba-yaki-tuna-shirasu', 'inaba-yaki-tuna-shirasu', 'ИНАБА INABA YAKI TUNA лакомство для кошек', 'Филе тунца со вкусом ширасу · 12 г', 'Инаба (Inaba)', 80, 160, NULL, 'from-[#f5e5be] to-[#fff9e7]', 234),
  ('inaba-yaki-tuna-scallop', 'inaba-yaki-tuna-scallop', 'ИНАБА INABA YAKI TUNA лакомство для кошек', 'Филе тунца со вкусом морского гребешка · 12 г', 'Инаба (Inaba)', 160, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 235),
  ('inaba-yaki-tuna-katsuobushi', 'inaba-yaki-tuna-katsuobushi', 'ИНАБА INABA YAKI TUNA лакомство для кошек', 'Филе тунца со вкусом кацуобуси · 12 г', 'Инаба (Inaba)', 160, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 236),
  ('ranova-dental-star-chicken-carrot', 'ranova-dental-star-chicken-carrot', 'Ранова лакомство для кошек сублимированное «Звёздочка для зубов»', 'Курица и морковь · 36 г', 'Ранова (Ranova)', 788, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 237),
  ('ranova-dental-star-chicken-barley', 'ranova-dental-star-chicken-barley', 'Ранова лакомство для кошек сублимированное «Звёздочка для зубов»', 'Курица и ячмень · 36 г', 'Ранова (Ranova)', 788, NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', 238),
  ('ranova-complete-chicken', 'ranova-complete-chicken', 'Ранова полнорационный сухой (сублимированный) корм для кошек', 'С курицей · 8 г', 'Ранова (Ranova)', 123, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 239),
  ('ranova-complete-chicken-beef', 'ranova-complete-chicken-beef', 'Ранова полнорационный сухой (сублимированный) корм для кошек', 'Курица и говядина · 8 г', 'Ранова (Ranova)', 120, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 240),
  ('ranova-complete-cn-kitten-chicken', 'ranova-complete-cn-kitten-chicken', 'Ранова полнорационный сухой (сублимированный) корм CN для котят', 'С курицей · 6 г', 'Ранова (Ranova)', 162, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 241),
  ('farmina-vet-life-hypoallergenic', 'farmina-vet-life-hypoallergenic-400', 'ФАРМИНА Vet Life Cat Hypoallergenic сухой корм для кошек', 'Свинина с картофелем · при пищевой аллергии · 0,400 кг', 'Фармина (Farmina)', 1305, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 242),
  ('farmina-vet-life-hypoallergenic', 'farmina-vet-life-hypoallergenic-1500', 'ФАРМИНА Vet Life Cat Hypoallergenic сухой корм для кошек', 'Свинина с картофелем · при пищевой аллергии · 1,500 кг', 'Фармина (Farmina)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 243),
  ('craftia-galena-renal-care', 'craftia-galena-renal-care', 'КРАФТИЯ GALENA CAT RENAL CARE ренал для кошек', 'При почечной недостаточности · 1,4 кг', 'Крафтия', 2986, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 244)
) AS v(group_key, slug, name, subtitle, manufacturer, price, old_price, badge, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;