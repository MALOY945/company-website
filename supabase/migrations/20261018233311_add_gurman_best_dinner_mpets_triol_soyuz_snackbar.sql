/*
# Add Chetyreh-legged Gourmet, Best Dinner Monoprotein, MPets, and Triol Soyuzmultfilm products

1. New catalog rows
- Adds Chetyreh-legged Gourmet Silver canned food, Best Dinner Monoprotein Adult Sterilised dry foods, MPets brush, Triol Soyuzmultfilm bowls/mats/collars/toys, and Triol Snack Bar treats to the `cats` category.
- Each flavor, recipe, and product type is stored as its own row.
- Products with multiple package sizes share a `group_key` so the storefront shows one card with selectable sizes.

2. Price handling
- Stores all supplied prices in Russian rubles.
- For multi-size dry foods, the smallest package keeps the supplied price and larger packages are stored with `price = NULL`.
- Triol "Сосиска дружбы" bowls are grouped: both sizes have supplied prices (0.15 л — 620 ₽, 0.25 л — 630 ₽).
- No extra "Новинка" or "Хит" labels are stored.

3. Security
- Uses the existing catalog RLS and public read policy.
- No new browser write permissions are introduced.

4. Important notes
- This migration is additive and safe to re-run by slug.
- No existing catalog rows are deleted.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, old_price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price::numeric, v.old_price::numeric, v.badge, 5.0, v.color, v.sort_order::int
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('gurman-silver-turkey-salmon', 'gurman-silver-turkey-salmon', 'ЧЕТВЕРОНОГИЙ ГУРМАН Silver консервы для кошек', 'Индейка с лососем · 100 г', 'Четвероногий Гурман', '226', NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', '250'),
  ('gurman-silver-beef-tuna', 'gurman-silver-beef-tuna', 'ЧЕТВЕРОНОГИЙ ГУРМАН Silver консервы для кошек', 'Говядина с тунцом · 100 г', 'Четвероногий Гурман', '228', NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', '251'),
  ('best-dinner-monoprotein-lamb-quinoa', 'best-dinner-monoprotein-lamb-quinoa-400', 'БЕСТ ДИННЕР Monoprotein Adult Sterilised сухой корм для стерилизованных кошек', 'Ягненок и киноа · при аллергии и проблемах с пищеварением · 0,400 кг', 'Бест Диннер (Best Dinner)', '641', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '252'),
  ('best-dinner-monoprotein-lamb-quinoa', 'best-dinner-monoprotein-lamb-quinoa-1500', 'БЕСТ ДИННЕР Monoprotein Adult Sterilised сухой корм для стерилизованных кошек', 'Ягненок и киноа · при аллергии и проблемах с пищеварением · 1,500 кг', 'Бест Диннер (Best Dinner)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '253'),
  ('best-dinner-monoprotein-fish-quinoa', 'best-dinner-monoprotein-fish-quinoa-400', 'БЕСТ ДИННЕР Monoprotein Adult Sterilised сухой корм для стерилизованных кошек', 'Белая рыба и киноа · при аллергии и проблемах с пищеварением · 0,400 кг', 'Бест Диннер (Best Dinner)', '545', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '254'),
  ('best-dinner-monoprotein-fish-quinoa', 'best-dinner-monoprotein-fish-quinoa-1500', 'БЕСТ ДИННЕР Monoprotein Adult Sterilised сухой корм для стерилизованных кошек', 'Белая рыба и киноа · при аллергии и проблемах с пищеварением · 1,500 кг', 'Бест Диннер (Best Dinner)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '255'),
  ('mpets-brush-mini-2in1', 'mpets-brush-mini-2in1', 'Mpets расческа Мини 2в1 для короткой шерсти', 'Розовая · 9×9×3 см', 'MPets', '674', NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', '256'),
  ('triol-soyuz-varene-mat', 'triol-soyuz-varene-mat', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ коврик под миску «Варенье»', '430×280 мм', 'Триол (Triol)', '318', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '257'),
  ('triol-soyuz-twister-tail', 'triol-soyuz-twister-tail', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ игрушка-дразнилка для кошек «Хвостик»', '500 мм', 'Триол (Triol)', '435', NULL, NULL, 'from-[#e8def0] to-[#fbf7fd]', '258'),
  ('triol-soyuz-bowl-double-pora-podkrepitsya', 'triol-soyuz-bowl-double-pora-podkrepitsya', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска керамическая двойная на подставке «Пора подкрепиться!»', '2×0,25 л', 'Триол (Triol)', '1597', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '259'),
  ('triol-soyuz-bowl-volk', 'triol-soyuz-bowl-volk', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска керамическая на резинке «Волк»', '0,45 л', 'Триол (Triol)', '824', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '260'),
  ('triol-soyuz-bowl-sytiy-kot', 'triol-soyuz-bowl-sytiy-kot', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска керамическая «Сытый кот»', '0,35 л', 'Триол (Triol)', '585', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '261'),
  ('triol-soyuz-bowl-plyushki', 'triol-soyuz-bowl-plyushki', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска керамическая «Плюшки»', '0,3 л', 'Триол (Triol)', '424', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '262'),
  ('triol-soyuz-collar-kotenok', 'triol-soyuz-collar-kotenok', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ ошейник нейлоновый с колокольчиком «Котенок»', 'XS · сиреневый · 10×180–270 мм', 'Триол (Triol)', '321', NULL, NULL, 'from-[#e8def0] to-[#fbf7fd]', '263'),
  ('triol-soyuz-bowl-popugai-chili', 'triol-soyuz-bowl-popugai-chili', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска для мелких животных керамическая «Попугай на чиле»', '0,1 л', 'Триол (Triol)', '336', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '264'),
  ('triol-soyuz-bowl-sosiska-druzhby', 'triol-soyuz-bowl-sosiska-druzhby-015', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска металлическая на резинке «Сосиска дружбы»', '0,15 л', 'Триол (Triol)', '620', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '265'),
  ('triol-soyuz-bowl-sosiska-druzhby', 'triol-soyuz-bowl-sosiska-druzhby-025', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска металлическая на резинке «Сосиска дружбы»', '0,25 л', 'Триол (Triol)', '630', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '266'),
  ('triol-soyuz-bowl-double-matroskin', 'triol-soyuz-bowl-double-matroskin', 'ТРИОЛ СОЮЗМУЛЬТФИЛЬМ миска керамическая двойная на подставке «Матроскин и Галчонок»', '2×0,25 л', 'Триол (Triol)', '1597', NULL, NULL, 'from-[#f0e0ca] to-[#fff8ed]', '267'),
  ('triol-snackbar-pate-chicken-mackerel', 'triol-snackbar-pate-chicken-mackerel', 'ТРИОЛ лакомство для кошек «Паштет»', 'Курица с макрелью · 40 г · серия SNACK BAR', 'Триол (Triol)', '118', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '268'),
  ('triol-snackbar-pate-chicken-shrimp', 'triol-snackbar-pate-chicken-shrimp', 'ТРИОЛ лакомство для кошек «Паштет»', 'Курица с креветкой · 40 г · серия SNACK BAR', 'Триол (Triol)', '118', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '269'),
  ('triol-snackbar-mini-rolls-chicken-cheese', 'triol-snackbar-mini-rolls-chicken-cheese', 'ТРИОЛ лакомство для кошек «Мини-роллы с начинкой»', 'Курица с сыром · 40 г · серия SNACK BAR', 'Триол (Triol)', '178', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '270'),
  ('triol-snackbar-mini-pillows-tuna', 'triol-snackbar-mini-pillows-tuna', 'ТРИОЛ лакомство для кошек «Мини-подушечки с начинкой»', 'Тунец · 30 г · серия SNACK BAR', 'Триол (Triol)', '78', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '271'),
  ('triol-snackbar-mini-pillows-chicken-shrimp', 'triol-snackbar-mini-pillows-chicken-shrimp', 'ТРИОЛ лакомство для кошек «Мини-подушечки с начинкой»', 'Курица с креветкой · 30 г · серия SNACK BAR', 'Триол (Triol)', '78', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '272'),
  ('triol-snackbar-cream-chicken-salmon', 'triol-snackbar-cream-chicken-salmon', 'ТРИОЛ лакомство для кошек «Крем»', 'Курица с лососем · 40 г · серия SNACK BAR', 'Триол (Triol)', '109', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '273'),
  ('triol-snackbar-cream-chicken-shrimp', 'triol-snackbar-cream-chicken-shrimp', 'ТРИОЛ лакомство для кошек «Крем»', 'Курица с креветкой · 40 г · серия SNACK BAR', 'Триол (Triol)', '109', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '274'),
  ('triol-snackbar-cream-chicken-mackerel', 'triol-snackbar-cream-chicken-mackerel', 'ТРИОЛ лакомство для кошек «Крем»', 'Курица с макрелью · 40 г · серия SNACK BAR', 'Триол (Triol)', '109', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '275')
) AS v(group_key, slug, name, subtitle, manufacturer, price, old_price, badge, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;