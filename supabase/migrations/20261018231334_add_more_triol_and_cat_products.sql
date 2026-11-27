/*
# Add more Triol, Blitz, Mnyams, Valta, and cat food products

1. New catalog rows
- Adds the supplied Triol beds, harnesses, collar, carriers, Mnyams foods, Valta toothpastes, Blitz foods, and Village Treats products to the `cats` catalog.
- Each color, recipe, and product type is stored as its own row.
- Sizes of the same product model share a `group_key` so the storefront can display one card with size choices.

2. Price handling
- Stores all supplied prices in Russian rubles.
- For products with multiple sizes, the smallest size keeps the supplied price and larger sizes are stored with `price = NULL`.
- No “Новинка” or “Хит” labels are stored.

3. Security
- Uses the existing catalog RLS and public read policy.
- No new browser write permissions are introduced.

4. Important notes
- This migration is additive and safe to re-run by slug.
- No existing catalog rows are deleted.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price, NULL, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('triol-emerald-bed-s', 'triol-emerald-bed-s', 'ТРИОЛ Лежанка прямоугольная для животных «Изумруд» S', 'Бирюзовая · 420×400×150 мм · Gamma', 'Триол (Triol)', 1816, 'from-[#dce5e4] to-[#f6fbfa]', 130),
  ('triol-milk-chocolate-bed', 'triol-milk-chocolate-bed-s', 'ТРИОЛ Лежанка для животных прямоугольная «Молочный шоколад»', 'S · бежево-коричневая · 420×400×150 мм · Gamma', 'Триол (Triol)', 2400, 'from-[#f0e0ca] to-[#fff8ed]', 131),
  ('triol-milk-chocolate-bed', 'triol-milk-chocolate-bed-m', 'ТРИОЛ Лежанка для животных прямоугольная «Молочный шоколад»', 'M · бежево-коричневая · 520×450×170 мм · Gamma', 'Триол (Triol)', 3040, 'from-[#f0e0ca] to-[#fff8ed]', 132),
  ('triol-milk-chocolate-bed', 'triol-milk-chocolate-bed-l', 'ТРИОЛ Лежанка для животных прямоугольная «Молочный шоколад»', 'L · бежево-коричневая · 620×550×180 мм · Gamma', 'Триол (Triol)', 3680, 'from-[#f0e0ca] to-[#fff8ed]', 133),
  ('triol-monsters-harness', 'triol-monsters-harness-m', 'ТРИОЛ Шлейка нейлоновая «Монстрики»', 'M · фиолетовая · 20×530–770 мм', 'Падован (Padovan)', 1091, 'from-[#e8def0] to-[#fbf7fd]', 134),
  ('triol-monsters-harness', 'triol-monsters-harness-s', 'ТРИОЛ Шлейка нейлоновая «Монстрики»', 'S · фиолетовая · 15×450–630 мм', 'Триол (Triol)', 885, 'from-[#e8def0] to-[#fbf7fd]', 135),
  ('triol-ladybug-collar-xs', 'triol-ladybug-collar-xs', 'ТРИОЛ Ошейник нейлоновый с колокольчиком «Божья коровка»', 'XS · серо-красный · 10×210–330 мм', 'Триол (Triol)', 390, 'from-[#f3e2dc] to-[#fff7f3]', 136),
  ('triol-brooklyn-carrier', 'triol-brooklyn-carrier', 'ТРИОЛ Сумка-переноска для животных «Бруклин»', '480×300×270 мм', 'Триол (Triol)', 4485, 'from-[#dceaf3] to-[#f5fbff]', 137),
  ('triol-toscana-carrier', 'triol-toscana-carrier', 'ТРИОЛ Сумка-переноска для животных «Тоскана»', '400×200×330 мм', 'Триол (Triol)', 3947, 'from-[#dceaf3] to-[#f5fbff]', 138),
  ('triol-florence-carrier', 'triol-florence-carrier', 'ТРИОЛ Сумка-переноска для животных «Флоренция»', '420×240×260 мм', 'Триол (Triol)', 3911, 'from-[#dceaf3] to-[#f5fbff]', 139),
  ('mnyams-fondan-kitten', 'mnyams-fondan-kitten', 'МНЯМС консервы для котят от 3 месяцев «Фондан»', 'Мясо курицы с козьим молоком · 80 г', 'Мнямс', 139, 'from-[#dcecf4] to-[#f6fbfe]', 140),
  ('mnyams-fondan-cranberry', 'mnyams-fondan-cranberry', 'МНЯМС консервы для стерилизованных кошек «Фондан»', 'Мясо курицы с клюквой · 80 г', 'Мнямс', 139, 'from-[#dcecf4] to-[#f6fbfe]', 141),
  ('mnyams-fondan-krill-oil', 'mnyams-fondan-krill-oil', 'МНЯМС консервы для кошек «Фондан»', 'Мясо курицы с маслом криля · 80 г', 'Мнямс', 139, 'from-[#dcecf4] to-[#f6fbfe]', 142),
  ('mnyams-fondan-catnip', 'mnyams-fondan-catnip', 'МНЯМС консервы для кошек «Фондан»', 'Мясо курицы с кошачьей мятой · 80 г', 'Мнямс', 139, 'from-[#dcecf4] to-[#f6fbfe]', 143),
  ('valta-vadc-beef-gum', 'valta-vadc-beef-gum', 'ВАЛТА VADC зубная паста для собак и кошек с ароматом говядины', 'Укрепление пародонта · 50 мл', 'ВАЛТА (Valta)', 595, 'from-[#e4f0dc] to-[#f7fbf2]', 144),
  ('valta-vadc-beef-breath', 'valta-vadc-beef-breath', 'ВАЛТА VADC зубная паста для собак и кошек с ароматом говядины', 'Свежесть дыхания · 50 мл', 'ВАЛТА (Valta)', 595, 'from-[#e4f0dc] to-[#f7fbf2]', 145),
  ('valta-vadc-beef-cleaning', 'valta-vadc-beef-cleaning', 'ВАЛТА VADC зубная паста для собак и кошек с ароматом говядины', 'Активное очищение · 50 мл', 'ВАЛТА (Valta)', 595, 'from-[#e4f0dc] to-[#f7fbf2]', 146),
  ('blitz-sensitive-duck-400', 'blitz-sensitive-duck', 'БЛИТЦ BLITZ Sensitive сухой корм для стерилизованных кошек', 'Утка · 0,400 кг', 'Блитц (Blitz)', 299, 'from-[#f5d9c9] to-[#fff4ec]', 147),
  ('blitz-sensitive-duck-1800', 'blitz-sensitive-duck', 'БЛИТЦ BLITZ Sensitive сухой корм для стерилизованных кошек', 'Утка · 1,8 кг', 'Блитц (Blitz)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 148),
  ('village-treats-cod-chicken', 'village-treats-cod-chicken', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для кошек', 'Треска с курицей в нежном желе · 70 г', 'Деревенские лакомства', 120, 'from-[#dcecf4] to-[#f6fbfe]', 149),
  ('village-treats-cod-trout', 'village-treats-cod-trout', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для кошек', 'Треска с форелью в нежном желе · 70 г', 'Деревенские лакомства', 120, 'from-[#dcecf4] to-[#f6fbfe]', 150),
  ('village-treats-cod-mackerel', 'village-treats-cod-mackerel', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для кошек', 'Треска с макрелью в нежном желе · 70 г', 'Деревенские лакомства', 120, 'from-[#dcecf4] to-[#f6fbfe]', 151),
  ('village-treats-fillet-cod', 'village-treats-fillet-cod', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для кошек', 'Филейная треска в нежном желе · 70 г', 'Деревенские лакомства', 120, 'from-[#dcecf4] to-[#f6fbfe]', 152),
  ('village-treats-kitten-cod', 'village-treats-kitten-cod', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для котят', 'Отборная треска · паштет · 70 г', 'Деревенские лакомства', 120, 'from-[#dcecf4] to-[#f6fbfe]', 153),
  ('blitz-sensitive-salmon-400', 'blitz-sensitive-salmon', 'БЛИТЦ BLITZ Sensitive сухой корм для стерилизованных кошек', 'Лосось · 0,400 кг', 'Блитц (Blitz)', 299, 'from-[#f5d9c9] to-[#fff4ec]', 154),
  ('blitz-sensitive-salmon-1800', 'blitz-sensitive-salmon', 'БЛИТЦ BLITZ Sensitive сухой корм для стерилизованных кошек', 'Лосось · 1,8 кг', 'Блитц (Blitz)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 155)
) AS v(group_key, slug, name, subtitle, manufacturer, price, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;