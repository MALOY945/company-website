/*
# Add more cat treats, food, accessories, and bowls

1. New catalog rows
- Adds Nyamtoriya treats, Triol collar and window bed, Alpha Pet dry and wet foods, Wanpy pouches/canned/treats, Mr. Crunch bowl, and Award urinary pouches to the `cats` category.
- Each flavor, recipe, and product type is stored as its own row.
- Products with multiple package sizes share a `group_key` so the storefront shows one card with selectable sizes.

2. Price handling
- Stores all supplied prices in Russian rubles.
- For multi-size dry foods, the smallest package keeps the supplied price and larger packages are stored with `price = NULL`.
- The Triol «Атмосфера» bed has prices for both S and M sizes.
- No “Новинка” or “Хит” labels are stored.

3. Security
- Uses the existing catalog RLS and public read policy.
- No new browser write permissions are introduced.

4. Important notes
- This migration is additive and safe to re-run by slug.
- No existing catalog rows are deleted.
- Wanpy «Фондан» rows are separate from the earlier Mnyams «Фондан» rows because they have different manufacturers.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price, NULL, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('nyamtoriya-mini-strips-chicken-shrimp', 'nyamtoriya-mini-strips-chicken-shrimp', 'НЯМТОРИЯ Лакомство для кошек мини-стрипсы', 'Курица с креветкой · 50 г', 'Нямтория', 291, 'from-[#f5e5be] to-[#fff9e7]', 160),
  ('nyamtoriya-carpaccio-chicken-crab', 'nyamtoriya-carpaccio-chicken-crab', 'НЯМТОРИЯ Лакомство для кошек карпаччо', 'Курица с крабовым мясом · 50 г', 'Нямтория', 291, 'from-[#f5e5be] to-[#fff9e7]', 161),
  ('triol-nezhnost-collar', 'triol-nezhnost-collar', 'ТРИОЛ Ошейник для кошек нейлоновый «Нежность»', '10×210–330 мм', 'Триол (Triol)', 353, 'from-[#f3e2dc] to-[#fff7f3]', 162),
  ('triol-atmosphere-bed', 'triol-atmosphere-bed-s', 'ТРИОЛ Лежанка-матрас на подоконник «Атмосфера»', 'S · бежевая · 500×300×20 мм', 'Триол (Triol)', 704, 'from-[#f0e0ca] to-[#fff8ed]', 163),
  ('triol-atmosphere-bed', 'triol-atmosphere-bed-m', 'ТРИОЛ Лежанка-матрас на подоконник «Атмосфера»', 'M · бежевая · 600×400×40 мм', 'Триол (Triol)', 1021, 'from-[#f0e0ca] to-[#fff8ed]', 164),
  ('alpha-pet-large-duck-chicken', 'alpha-pet-large-duck-chicken-400', 'АЛЬФАПЕТ SUPERPREMIUM сухой корм для кошек крупных пород', 'Утка и цыпленок · 0,400 кг', 'Альфа Пет (Alpha Pet)', 623, 'from-[#f5d9c9] to-[#fff4ec]', 165),
  ('alpha-pet-large-duck-chicken', 'alpha-pet-large-duck-chicken-2000', 'АЛЬФАПЕТ SUPERPREMIUM сухой корм для кошек крупных пород', 'Утка и цыпленок · 2 кг', 'Альфа Пет (Alpha Pet)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 166),
  ('wanpy-fondan-catnip', 'wanpy-fondan-catnip', 'ВАНПИ WANPY консервы для кошек «Фондан»', 'Мясо курицы с кошачьей мятой · 80 г', 'Ванпи (Wanpy)', 139, 'from-[#dcecf4] to-[#f6fbfe]', 167),
  ('wanpy-fondan-cranberry', 'wanpy-fondan-cranberry', 'ВАНПИ WANPY консервы для стерилизованных кошек «Фондан»', 'Мясо курицы с клюквой · 80 г', 'Ванпи (Wanpy)', 139, 'from-[#dcecf4] to-[#f6fbfe]', 168),
  ('wanpy-pouch-tuna-juice', 'wanpy-pouch-tuna-juice', 'ВАНПИ WANPY пауч для кошек', 'Тунец в собственном соку · 70 г', 'Ванпи (Wanpy)', 62, 'from-[#dcecf4] to-[#f6fbfe]', 169),
  ('wanpy-pouch-chicken-juice', 'wanpy-pouch-chicken-juice', 'ВАНПИ WANPY пауч для кошек', 'Курица в собственном соку · 70 г', 'Ванпи (Wanpy)', 62, 'from-[#dcecf4] to-[#f6fbfe]', 170),
  ('wanpy-pouch-kitten-salmon-tuna', 'wanpy-pouch-kitten-salmon-tuna', 'ВАНПИ WANPY пауч для котят', 'Нежное рагу из лосося и тунца · 70 г', 'Ванпи (Wanpy)', 62, 'from-[#dcecf4] to-[#f6fbfe]', 171),
  ('wanpy-pouch-kitten-chicken-duck', 'wanpy-pouch-kitten-chicken-duck', 'ВАНПИ WANPY пауч для котят', 'Нежное рагу из курицы и утки · 70 г', 'Ванпи (Wanpy)', 62, 'from-[#dcecf4] to-[#f6fbfe]', 172),
  ('wanpy-pouch-tuna-shrimp', 'wanpy-pouch-tuna-shrimp', 'ВАНПИ WANPY пауч для кошек', 'Тунец и креветки в собственном соку · 70 г', 'Ванпи (Wanpy)', 62, 'from-[#dcecf4] to-[#f6fbfe]', 173),
  ('wanpy-fondan-krill-oil', 'wanpy-fondan-krill-oil', 'ВАНПИ WANPY консервы для кошек «Фондан»', 'Мясо курицы с маслом криля · 80 г', 'Ванпи (Wanpy)', 139, 'from-[#dcecf4] to-[#f6fbfe]', 174),
  ('wanpy-fondan-kitten', 'wanpy-fondan-kitten', 'ВАНПИ WANPY консервы для котят от 3 мес. «Фондан»', 'Мясо курицы с козьим молоком · 80 г', 'Ванпи (Wanpy)', 139, 'from-[#dcecf4] to-[#f6fbfe]', 175),
  ('mr-crunch-meow-bowl', 'mr-crunch-meow-bowl', 'МИСТЕР КРАНЧ Миска керамическая для кошек MEOW!', 'Белая · 200 мл', 'Мистер Кранч (Mr.Kranch)', 412, 'from-[#dceaf3] to-[#f5fbff]', 176),
  ('wanpy-puree-salmon-chia', 'wanpy-puree-salmon-chia', 'ВАНПИ WANPY лакомство для кошек нежное пюре', 'Лосось с семенами чиа и водорослями · 5 шт. · 70 г', 'Ванпи (Wanpy)', 181, 'from-[#f5e5be] to-[#fff9e7]', 177),
  ('wanpy-puree-chicken-pumpkin', 'wanpy-puree-chicken-pumpkin', 'ВАНПИ WANPY лакомство для кошек нежное пюре', 'Курица с тыквой и кейлом · 5 шт. · 70 г', 'Ванпи (Wanpy)', 181, 'from-[#f5e5be] to-[#fff9e7]', 178),
  ('alpha-pet-7plus-rabbit-duck', 'alpha-pet-7plus-rabbit-duck-400', 'АЛЬФАПЕТ Superpremium сухой корм для кошек от 7 лет', 'Кролик и утка · 0,400 кг', 'Альфа Пет (Alpha Pet)', 623, 'from-[#f5d9c9] to-[#fff4ec]', 179),
  ('alpha-pet-7plus-rabbit-duck', 'alpha-pet-7plus-rabbit-duck-1500', 'АЛЬФАПЕТ Superpremium сухой корм для кошек от 7 лет', 'Кролик и утка · 1,500 кг', 'Альфа Пет (Alpha Pet)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 180),
  ('alpha-pet-kitten-monoprotein-turkey', 'alpha-pet-kitten-monoprotein-turkey-400', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN сухой корм для котят, беременных и кормящих кошек', 'Индейка · 0,400 кг', 'Альфа Пет (Alpha Pet)', 573, 'from-[#f5d9c9] to-[#fff4ec]', 181),
  ('alpha-pet-kitten-monoprotein-turkey', 'alpha-pet-kitten-monoprotein-turkey-1500', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN сухой корм для котят, беременных и кормящих кошек', 'Индейка · 1,500 кг', 'Альфа Пет (Alpha Pet)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 182),
  ('alpha-pet-kitten-monoprotein-turkey', 'alpha-pet-kitten-monoprotein-turkey-3000', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN сухой корм для котят, беременных и кормящих кошек', 'Индейка · 3 кг', 'Альфа Пет (Alpha Pet)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 183),
  ('alpha-pet-wow-kitten-salmon-pate', 'alpha-pet-wow-kitten-salmon-pate', 'АЛЬФАПЕТ WOW Superpremium пауч для котят, беременных и кормящих кошек', 'Лосось · паштет · 85 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#dcecf4] to-[#f6fbfe]', 184),
  ('award-urinary-chicken-rabbit', 'award-urinary-chicken-rabbit', 'АВАРД пауч Urinary для взрослых кошек', 'Курица с кроликом · профилактика мочекаменной болезни · 100 г', 'АВАРД AWARD', 146, 'from-[#dcecf4] to-[#f6fbfe]', 185),
  ('award-kitten-chicken', 'award-kitten-chicken', 'АВАРД пауч для котят от 1 месяца', 'Мясо курицы · 100 г', 'АВАРД AWARD', 146, 'from-[#dcecf4] to-[#f6fbfe]', 186),
  ('award-skin-coat-chicken-salmon', 'award-skin-coat-chicken-salmon', 'АВАРД пауч для взрослых кошек для здоровья кожи и шерсти', 'Курица с лососем · 100 г', 'АВАРД AWARD', 161, 'from-[#dcecf4] to-[#f6fbfe]', 187)
) AS v(group_key, slug, name, subtitle, manufacturer, price, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;