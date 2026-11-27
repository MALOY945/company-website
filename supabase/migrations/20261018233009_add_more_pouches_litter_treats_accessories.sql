/*
# Add more cat pouches, litter, treats, and accessories

1. New catalog rows
- Adds Award senior pouch, Homecat and Pi Pi Bent litter, Triol interactive toy, Zverye Moe corn litter, Tit Bit broths/soups/stews/sauces, Alpha Pet WOW pouches, Inaba paste, Best Dinner Holistic pouches, and Ranova freeze-dried treats to the `cats` category.
- Each flavor, recipe, and product type is stored as its own row.
- Products with multiple package sizes share a `group_key` so the storefront shows one card with selectable sizes.

2. Price handling
- Stores all supplied prices in Russian rubles.
- For multi-size litters, the smallest package keeps the supplied price and larger packages are stored with `price = NULL`.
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
  ('award-senior-chicken-beef', 'award-senior-chicken-beef', 'АВАРД пауч для пожилых кошек старше 7 лет', 'Курица с говядиной · активное долголетие · 100 г', 'АВАРД AWARD', 146, 'from-[#dcecf4] to-[#f6fbfe]', 190),
  ('homecat-wood-forest-fresh', 'homecat-wood-forest-fresh-9l', 'ХОУМ КЭТ Наполнитель древесный для кошачьего туалета «Лесная свежесть»', '9,0 л', 'Хоум Кэт (Homecat)', 199, 'from-[#dcefdc] to-[#f6fcf4]', 191),
  ('homecat-wood-forest-fresh', 'homecat-wood-forest-fresh-16l', 'ХОУМ КЭТ Наполнитель древесный для кошачьего туалета «Лесная свежесть»', '16 л', 'Хоум Кэт (Homecat)', NULL, 'from-[#dcefdc] to-[#f6fcf4]', 192),
  ('homecat-wood-forest-fresh', 'homecat-wood-forest-fresh-40l', 'ХОУМ КЭТ Наполнитель древесный для кошачьего туалета «Лесная свежесть»', '40 л', 'Хоум Кэт (Homecat)', NULL, 'from-[#dcefdc] to-[#f6fcf4]', 193),
  ('pi-pi-bent-profi-25', 'pi-pi-bent-profi-25', 'ПИ ПИ БЕНТ Profi 25 наполнитель древесный для кошачьего туалета', '25 л', 'Пи Пи Бент (Pi-Pi Bent)', 596, 'from-[#dcefdc] to-[#f6fcf4]', 194),
  ('homecat-clumping-mountain-fresh', 'homecat-clumping-mountain-fresh-6l', 'ХОУМ КЭТ Наполнитель комкующийся для кошачьего туалета «Горная свежесть»', '6 л', 'Хоум Кэт (Homecat)', 213, 'from-[#dceaf3] to-[#f5fbff]', 195),
  ('homecat-clumping-mountain-fresh', 'homecat-clumping-mountain-fresh-10l', 'ХОУМ КЭТ Наполнитель комкующийся для кошачьего туалета «Горная свежесть»', '10 л', 'Хоум Кэт (Homecat)', NULL, 'from-[#dceaf3] to-[#f5fbff]', 196),
  ('triol-gigwi-75312-feather-spinner', 'triol-gigwi-75312-feather-spinner', 'ТРИОЛ ГИГВИ 75312 игрушка для кошек интерактивная', 'Физер Спиннер · 22,5 см', 'Триол (Triol)', 3477, 'from-[#e8def0] to-[#fbf7fd]', 197),
  ('zverye-moe-corn', 'zverye-moe-corn-1500', 'ЗВЕРЬЕ МОЕ наполнитель кукурузный для кошек, грызунов, птиц и рептилий', 'Фракция 2–8 мм · 1,500 кг', 'ЗВЕРЬЕ МОЕ', 328, 'from-[#f5e5be] to-[#fff9e7]', 198),
  ('zverye-moe-corn', 'zverye-moe-corn-3500', 'ЗВЕРЬЕ МОЕ наполнитель кукурузный для кошек, грызунов, птиц и рептилий', 'Фракция 2–8 мм · 3,500 кг', 'ЗВЕРЬЕ МОЕ', NULL, 'from-[#f5e5be] to-[#fff9e7]', 199),
  ('titbit-broth-chicken', 'titbit-broth-chicken', 'ТИТБИТ бульон лакомство для кошек', 'С домашней курочкой · 55 г', 'Тит Бит (Tit Bit)', 95, 'from-[#f5e5be] to-[#fff9e7]', 200),
  ('titbit-soup-turkey', 'titbit-soup-turkey', 'ТИТБИТ супчик лакомство для кошек', 'С индейкой · 55 г', 'Тит Бит (Tit Bit)', 94, 'from-[#f5e5be] to-[#fff9e7]', 201),
  ('titbit-soup-beef-heart', 'titbit-soup-beef-heart', 'ТИТБИТ супчик лакомство для кошек', 'С говяжьим сердцем · 55 г', 'Тит Бит (Tit Bit)', 94, 'from-[#f5e5be] to-[#fff9e7]', 202),
  ('titbit-stew-rabbit-beef', 'titbit-stew-rabbit-beef', 'ТИТБИТ рагу лакомство для кошек', 'Кролик с говядиной · 55 г', 'Тит Бит (Tit Bit)', 95, 'from-[#f5e5be] to-[#fff9e7]', 203),
  ('alpha-pet-wow-duck-giblets', 'alpha-pet-wow-duck-giblets', 'АЛЬФАПЕТ WOW Superpremium пауч для кошек с чувствительным пищеварением', 'Утка, потрошки в соусе · 85 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#dcecf4] to-[#f6fbfe]', 204),
  ('alpha-pet-wow-lamb-giblets', 'alpha-pet-wow-lamb-giblets', 'АЛЬФАПЕТ WOW Superpremium пауч для кошек с чувствительным пищеварением', 'Ягненок, потрошки в соусе · 85 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#dcecf4] to-[#f6fbfe]', 205),
  ('alpha-pet-wow-sterilized-turkey', 'alpha-pet-wow-sterilized-turkey', 'АЛЬФАПЕТ WOW Superpremium пауч для стерилизованных кошек', 'Индейка в соусе · 85 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#dcecf4] to-[#f6fbfe]', 206),
  ('alpha-pet-wow-adult-rabbit-pate', 'alpha-pet-wow-adult-rabbit-pate', 'АЛЬФАПЕТ WOW Superpremium пауч для взрослых кошек', 'Кролик · паштет · 85 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#dcecf4] to-[#f6fbfe]', 207),
  ('alpha-pet-wow-sterilized-chicken-pate', 'alpha-pet-wow-sterilized-chicken-pate', 'АЛЬФАПЕТ WOW Superpremium пауч для стерилизованных кошек', 'Цыпленок · паштет · 85 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#dcecf4] to-[#f6fbfe]', 208),
  ('inaba-paste-chicken', 'inaba-paste-chicken', 'ИНАБА INABA Paste паста для кошек для вывода шерсти из ЖКТ', 'Куриное филе · 80 г', 'Инаба (Inaba)', 490, 'from-[#f5e5be] to-[#fff9e7]', 209),
  ('inaba-paste-tuna-maguro', 'inaba-paste-tuna-maguro', 'ИНАБА INABA Paste паста для кошек для вывода шерсти из ЖКТ', 'Тунец Магуро · 80 г', 'Инаба (Inaba)', 490, 'from-[#f5e5be] to-[#fff9e7]', 210),
  ('titbit-sauce-lamb', 'titbit-sauce-lamb', 'ТИТБИТ лакомство для кошек соус мясной', 'С бараниной · 100 г', 'Тит Бит (Tit Bit)', 156, 'from-[#f5e5be] to-[#fff9e7]', 211),
  ('titbit-sauce-turkey', 'titbit-sauce-turkey', 'ТИТБИТ лакомство для кошек соус мясной', 'С индейкой · 100 г', 'Тит Бит (Tit Bit)', 159, 'from-[#f5e5be] to-[#fff9e7]', 212),
  ('best-dinner-holistic-chicken-tuna-shrimp', 'best-dinner-holistic-chicken-tuna-shrimp', 'БЕСТ ДИННЕР Holistic пауч для стерилизованных кошек', 'Курица с тунцом и креветками · филе в желе · 70 г', 'Бест Диннер (Best Dinner)', 122, 'from-[#dcecf4] to-[#f6fbfe]', 213),
  ('best-dinner-holistic-chicken-tuna-salmon', 'best-dinner-holistic-chicken-tuna-salmon', 'БЕСТ ДИННЕР Holistic пауч для стерилизованных кошек', 'Курица с тунцом и лососем · филе в желе · 70 г', 'Бест Диннер (Best Dinner)', 122, 'from-[#dcecf4] to-[#f6fbfe]', 214),
  ('best-dinner-holistic-turkey-chicken-tuna', 'best-dinner-holistic-turkey-chicken-tuna', 'БЕСТ ДИННЕР Holistic пауч для стерилизованных кошек', 'Индейка и курица с тунцом · филе в желе · 70 г', 'Бест Диннер (Best Dinner)', 122, 'from-[#dcecf4] to-[#f6fbfe]', 215),
  ('best-dinner-holistic-chicken-tuna-seaweed', 'best-dinner-holistic-chicken-tuna-seaweed', 'БЕСТ ДИННЕР Holistic пауч для стерилизованных кошек', 'Курица с тунцом и водорослями · филе в желе · 70 г', 'Бест Диннер (Best Dinner)', 122, 'from-[#dcecf4] to-[#f6fbfe]', 216),
  ('ranova-freeze-dried-duck', 'ranova-freeze-dried-duck', 'Ранова лакомство для кошек сублимированное', 'Утка · 50 г', 'Ранова (Ranova)', 586, 'from-[#f5e5be] to-[#fff9e7]', 217)
) AS v(group_key, slug, name, subtitle, manufacturer, price, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;