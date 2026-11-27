/*
# Add additional cat-care and accessory products

1. New catalog rows
- Adds the supplied MPets, PetBiology, Best Dinner, Four-Legged Gourmet, Homecat, Home Pet, Alpha Pet, and accessory products to the `cats` category.
- Each product is stored as its own catalog row.
- Products with multiple package sizes are split into separate rows: the smallest size keeps the supplied price and larger sizes are intentionally price-free.
- Home Pet bowl colors are separate products because the color is a meaningful option.

2. Price handling
- The supplied prices are stored in Russian rubles.
- The final toothpaste item has no supplied price and is stored with `price = NULL`.
- The words “Новинка” and “Хит” are not stored in names, subtitles, or badges.

3. Security
- Uses the existing public catalog read policy and closed browser write policies on `pet_products`.

4. Important notes
- This migration is additive and safe to re-run by slug.
- No existing products are deleted or overwritten with destructive operations.
*/

INSERT INTO public.pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT c.id, v.slug, v.name, v.subtitle, v.manufacturer, v.price, NULL, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('mpets-easy-fix-pads-60', 'Mpets Пеленки EASY FIX с фиксирующими полосками', '60×60 · 30 шт. в упаковке', 'MPets', 800, 'from-[#dcefdc] to-[#f6fcf4]', 40),
  ('mpets-carbon-pads', 'Mpets Пеленки CARBON с угольным фильтром', '33×45 · 30 шт. в упаковке', 'MPets', 348, 'from-[#dce5e4] to-[#f6fbfa]', 41),
  ('mpets-antifungal-shampoo', 'Mpets Шампунь для кошек и собак, профессиональный уход', 'Противогрибковый · 250 мл', 'MPets', 369, 'from-[#e4f0dc] to-[#f7fbf2]', 42),
  ('mpets-tear-stain-lotion', 'Mpets Лосьон для удаления слезных пятен для кошек и собак', '118 мл', 'MPets', 426, 'from-[#dceaf3] to-[#f5fbff]', 43),
  ('mpets-ear-cleaning-lotion', 'Mpets Лосьон для очистки ушей кошек', '118 мл', 'MPets', 426, 'from-[#dceaf3] to-[#f5fbff]', 44),
  ('petbiology-hypoallergenic-shampoo', 'PetBiology Шампунь гипоаллергенный для собак и кошек', 'Для щенков и котят с 3 месяцев · Канада · 300 мл', 'PetBiology', 306, 'from-[#e4f0dc] to-[#f7fbf2]', 45),
  ('petbiology-no-rinse-mousse', 'PetBiology Шампунь-мусс без смывания для кошек и собак', 'Испания · 150 мл', 'PetBiology', 432, 'from-[#e4f0dc] to-[#f7fbf2]', 46),
  ('petbiology-therapy-oatmeal', 'PetBiology Therapy Шампунь с овсянкой и аллантоином', 'Для собак и кошек · 250 мл', 'PetBiology', 535, 'from-[#e4f0dc] to-[#f7fbf2]', 47),
  ('petbiology-therapy-lactic-acid', 'PetBiology Therapy Шампунь с молочной кислотой и аллантоином', 'Для собак и кошек · 250 мл', 'PetBiology', 481, 'from-[#e4f0dc] to-[#f7fbf2]', 48),
  ('best-dinner-hairball-400', 'БЕСТ ДИННЕР Hairball сухой корм для кошек для выведения комочков шерсти', 'Индейка и тыква · 0,400 кг', 'Бест Диннер (Best Dinner)', 413, 'from-[#f5d9c9] to-[#fff4ec]', 49),
  ('best-dinner-hairball-1500', 'БЕСТ ДИННЕР Hairball сухой корм для кошек для выведения комочков шерсти', 'Индейка и тыква · 1,500 кг', 'Бест Диннер (Best Dinner)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 50),
  ('four-legged-gourmet-silver', 'ЧЕТВЕРОНОГИЙ ГУРМАН Silver консервы для кошек', 'Курица с тунцом · 100 г', 'Четвероногий Гурман', 226, 'from-[#dcecf4] to-[#f6fbfe]', 51),
  ('homecat-track-25-29', 'ХОУМ КЭТ Игрушка для кошек Трек пластиковый четырехуровневый', 'С мячиками и игрушкой · 25×29 см', 'Хоум Кэт (Homecat)', 934, 'from-[#ffe8c8] to-[#fff7e9]', 52),
  ('homecat-track-25-24', 'ХОУМ КЭТ Игрушка для кошек Трек пластиковый четырехуровневый', 'С мячиками и игрушкой · 25×24 см', 'Хоум Кэт (Homecat)', 979, 'from-[#ffe8c8] to-[#fff7e9]', 53),
  ('homecat-track-spring-mouse', 'ХОУМ КЭТ Игрушка для кошек Трек пластиковый с мячиком и мышкой', 'Мышка на пружине · 24×8 см', 'Хоум Кэт (Homecat)', 715, 'from-[#ffe8c8] to-[#fff7e9]', 54),
  ('home-pet-frost-touch-smoky', 'ХОУМ ПЭТ Frost Touch Mini миска для животных двойная', '2×0,2 л · смоки', 'Хоум Пэт (Home Pet)', 526, 'from-[#dce5e4] to-[#f6fbfa]', 55),
  ('home-pet-frost-touch-jade', 'ХОУМ ПЭТ Frost Touch Mini миска для животных двойная', '2×0,2 л · нефритовая', 'Хоум Пэт (Home Pet)', 526, 'from-[#dce5e4] to-[#f6fbfa]', 56),
  ('home-pet-frost-touch-cappuccino', 'ХОУМ ПЭТ Frost Touch Mini миска для животных двойная', '2×0,2 л · капучино', 'Хоум Пэт (Home Pet)', 526, 'from-[#dce5e4] to-[#f6fbfa]', 57),
  ('alpha-pet-hairball-400', 'АЛЬФАПЕТ Superpremium сухой корм для кошек для выведения шерсти', 'Ягненок и кролик · 0,400 кг', 'Альфа Пет (Alpha Pet)', 650, 'from-[#f5d9c9] to-[#fff4ec]', 58),
  ('alpha-pet-hairball-1500', 'АЛЬФАПЕТ Superpremium сухой корм для кошек для выведения шерсти', 'Ягненок и кролик · 1,500 кг', 'Альфа Пет (Alpha Pet)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 59),
  ('alpha-pet-hairball-3000', 'АЛЬФАПЕТ Superpremium сухой корм для кошек для выведения шерсти', 'Ягненок и кролик · 3 кг', 'Альфа Пет (Alpha Pet)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 60),
  ('mpets-smarto-m900-feeder', 'Mpets SMARTO M900 автоматическая кормушка', '6 кормлений · 6×220 мл', 'MPets', 4530, 'from-[#dceaf3] to-[#f5fbff]', 61),
  ('mpets-dental-set-mint', 'Mpets Набор для ухода за зубами собак и кошек', 'С мятой · паста, щетка, напальчники', 'MPets', 550, 'from-[#e4f0dc] to-[#f7fbf2]', 62),
  ('mpets-dental-set-beef', 'Mpets Набор для ухода за зубами собак и кошек', 'С говядиной · паста 100 мл, щетка, напальчники', 'MPets', 550, 'from-[#e4f0dc] to-[#f7fbf2]', 63),
  ('mpets-feeding-set', 'Mpets Набор для вскармливания животных', 'Бутылка, 5 сосок, ершик · 66,5 мл', 'MPets', 436, 'from-[#dceaf3] to-[#f5fbff]', 64),
  ('mpets-serene-slow-bowl', 'Mpets Миска керамическая для медленного поедания SERENE', 'Белая · 300 мл · 15×15×4,2 см', 'MPets', 1148, 'from-[#f0e0ca] to-[#fff8ed]', 65),
  ('mpets-whitening-toothpaste', 'Mpets Зубная паста для собак и кошек', 'Отбеливающая · 100 мл', 'MPets', NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 66)
) AS v(slug, name, subtitle, manufacturer, price, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name,
  subtitle = EXCLUDED.subtitle,
  manufacturer = EXCLUDED.manufacturer,
  price = EXCLUDED.price,
  badge = NULL,
  color = EXCLUDED.color,
  sort_order = EXCLUDED.sort_order,
  category_id = EXCLUDED.category_id,
  updated_at = now();