/*
# Add more cat food, litter, treats, and care products

1. New catalog rows
- Adds the supplied MPets, Cat Step, Best Dinner, Four-Legged Gourmet, Award, Monge, Mnyams, Wanpy, Alpha Pet, Cat's Choice, and Triol products to the `cats` category.
- Each flavor, recipe, color, and product type is stored as a separate catalog row.
- Products with multiple package sizes are represented as variants in one product group.

2. Price handling
- Stores every supplied price in Russian rubles.
- For multi-size products, the smaller package keeps the supplied price and the larger package is stored with `price = NULL`.
- No price is invented for products where the source list did not provide one.

3. Storefront grouping
- Sets `group_key` so multi-size items can appear as one card with selectable sizes.
- Flavor variants remain separate products because they are different recipes.

4. Security
- Uses the existing public catalog read policy and closed browser write policies on `pet_products`.

5. Important notes
- The words “Новинка” and “Хит” are intentionally not stored in names, subtitles, or badges.
- This migration is additive and safe to re-run by slug.
- No existing catalog rows are deleted.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price, NULL, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('mpets-beef-toothpaste', 'mpets-beef-toothpaste', 'Mpets Зубная паста для собак и кошек ГОВЯДИНА', '100 мл', 'MPets', 264, 'from-[#e4f0dc] to-[#f7fbf2]', 100),
  ('mpets-fresh-pearls-ocean', 'mpets-fresh-pearls-ocean', 'Mpets Дезодорирующие гранулы для кошачьего туалета FRESH Pearls', 'Океан · 450 мл', 'MPets', 805, 'from-[#dceaf3] to-[#f5fbff]', 101),
  ('mpets-fresh-pearls-floral', 'mpets-fresh-pearls-floral', 'Mpets Дезодорирующие гранулы для кошачьего туалета FRESH Pearls', 'Цветочные · 450 мл', 'MPets', 805, 'from-[#f3e2dc] to-[#fff7f3]', 102),
  ('cat-step-tofu-carbon', 'cat-step-tofu-carbon-6l', 'КЭТ СТЭП Tofu Carbon растительный комкующийся наполнитель', '6 л', 'Кэт Стэп (Cat Step)', 1042, 'from-[#dcefdc] to-[#f6fcf4]', 103),
  ('cat-step-tofu-carbon', 'cat-step-tofu-carbon-12l', 'КЭТ СТЭП Tofu Carbon растительный комкующийся наполнитель', '12 л', 'Кэт Стэп (Cat Step)', NULL, 'from-[#dcefdc] to-[#f6fcf4]', 104),
  ('best-dinner-vet-profi-recovery', 'best-dinner-vet-profi-recovery', 'БЕСТ ДИННЕР Vet Profi Recovery пауч для кошек и собак при выздоровлении', 'С курицей · 85 г', 'Бест Диннер (Best Dinner)', 165, 'from-[#dcecf4] to-[#f6fbfe]', 105),
  ('four-legged-gourmet-golden-duck', 'four-legged-gourmet-golden-duck', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden воздушный паштет для стерилизованных кошек', 'С уткой · ламистер · 100 г', 'Четвероногий Гурман', 142, 'from-[#f5d9c9] to-[#fff4ec]', 106),
  ('four-legged-gourmet-golden-turkey', 'four-legged-gourmet-golden-turkey', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden воздушный паштет для кошек', 'С индейкой · ламистер · 100 г', 'Четвероногий Гурман', 142, 'from-[#f5d9c9] to-[#fff4ec]', 107),
  ('four-legged-gourmet-golden-lamb', 'four-legged-gourmet-golden-lamb', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden воздушный паштет для кошек', 'С ягненком · ламистер · 100 г', 'Четвероногий Гурман', 142, 'from-[#f5d9c9] to-[#fff4ec]', 108),
  ('award-special-care-duck-tuna', 'award-special-care-duck-tuna', 'АВАРД Special Care крем-лакомство для взрослых кошек и котят', 'Утка и тунец Кацуо · чувствительное пищеварение · 15 г × 4 шт.', 'АВАРД AWARD', 257, 'from-[#f5e5be] to-[#fff9e7]', 109),
  ('award-special-care-salmon-tuna', 'award-special-care-salmon-tuna', 'АВАРД Special Care крем-лакомство для взрослых кошек и котят', 'Лосось и тунец Кацуо · здоровая кожа и шерсть · 15 г × 4 шт.', 'АВАРД AWARD', 257, 'from-[#f5e5be] to-[#fff9e7]', 110),
  ('monge-urinary-struvite', 'monge-urinary-struvite-400', 'МОНЖ VetSolution Cat Urinary Struvite корм для кошек', 'Уринари Струвит · 0,400 кг', 'Монж (Monge)', 994, 'from-[#f5d9c9] to-[#fff4ec]', 111),
  ('monge-urinary-struvite', 'monge-urinary-struvite-1500', 'МОНЖ VetSolution Cat Urinary Struvite корм для кошек', 'Уринари Струвит · 1,500 кг', 'Монж (Monge)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 112),
  ('monge-renal', 'monge-renal-400', 'МОНЖ VetSolution Cat Renal корм для кошек при ХПН', 'Ренал · 0,400 кг', 'Монж (Monge)', 982, 'from-[#f5d9c9] to-[#fff4ec]', 113),
  ('monge-renal', 'monge-renal-1500', 'МОНЖ VetSolution Cat Renal корм для кошек при ХПН', 'Ренал · 1,500 кг', 'Монж (Monge)', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 114),
  ('mnyams-assorted-pate', 'mnyams-assorted-pate', 'МНЯМС Деликатес ламистеры для взрослых и стерилизованных кошек', 'Ассорти двухслойных паштетов · 40 г × 6 шт.', 'Мнямс', 534, 'from-[#f5d9c9] to-[#fff4ec]', 115),
  ('award-monoprotein-salmon', 'award-monoprotein-salmon-400', 'АВАРД Monoprotein сухой корм для взрослых стерилизованных кошек', 'Лосось, спаржа и ацерола · 0,400 кг', 'АВАРД AWARD', 567, 'from-[#f5d9c9] to-[#fff4ec]', 116),
  ('award-monoprotein-salmon', 'award-monoprotein-salmon-1500', 'АВАРД Monoprotein сухой корм для взрослых стерилизованных кошек', 'Лосось, спаржа и ацерола · 1,500 кг', 'АВАРД AWARD', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 117),
  ('award-monoprotein-turkey', 'award-monoprotein-turkey-400', 'АВАРД Monoprotein сухой корм для взрослых кошек', 'Индейка, яблоки и артишоки · 0,400 кг', 'АВАРД AWARD', 514, 'from-[#f5d9c9] to-[#fff4ec]', 118),
  ('award-monoprotein-turkey', 'award-monoprotein-turkey-1500', 'АВАРД Monoprotein сухой корм для взрослых кошек', 'Индейка, яблоки и артишоки · 1,500 кг', 'АВАРД AWARD', NULL, 'from-[#f5d9c9] to-[#fff4ec]', 119),
  ('wanpy-tuna-berries', 'wanpy-tuna-berries', 'ВАНПИ WANPY лакомство для кошек', 'Нежное пюре из тунца с ягодами · 5 шт. · 70 г', 'Ван онли (One Only)', 181, 'from-[#f5e5be] to-[#fff9e7]', 120),
  ('wanpy-kitten-salmon', 'wanpy-kitten-salmon', 'ВАНПИ WANPY лакомство для котят', 'Нежное пюре из лосося · 5 шт. · 70 г', 'Ванпи (Wanpy)', 173, 'from-[#f5e5be] to-[#fff9e7]', 121),
  ('wanpy-lamb-beet-turmeric', 'wanpy-lamb-beet-turmeric', 'ВАНПИ WANPY лакомство для кошек', 'Нежное пюре из ягненка со свеклой и куркумой · 5 шт. · 70 г', 'Ванпи (Wanpy)', 181, 'from-[#f5e5be] to-[#fff9e7]', 122),
  ('monge-gastrointestinal-100', 'monge-gastrointestinal-100', 'МОНЖ VetSolution Cat Gastrointestinal корм для кошек', 'Гастроинтестинал · 100 г', 'Монж (Monge)', 170, 'from-[#f5d9c9] to-[#fff4ec]', 123),
  ('monge-renal-oxalate-100', 'monge-renal-oxalate-100', 'МОНЖ VetSolution Cat Renal and Oxalate корм для кошек', 'Ренал и Оксалат · 100 г', 'Монж (Monge)', 170, 'from-[#f5d9c9] to-[#fff4ec]', 124),
  ('alpha-pet-monoprotein-duck-80', 'alpha-pet-monoprotein-duck-80', 'АЛЬФАПЕТ MONOPROTEIN консервы для кошек', 'Мясные кусочки из утки в соусе · 80 г', 'Альфа Пет (Alpha Pet)', 143, 'from-[#dcecf4] to-[#f6fbfe]', 125),
  ('alpha-pet-monoprotein-turkey-80', 'alpha-pet-monoprotein-turkey-80', 'АЛЬФАПЕТ MONOPROTEIN консервы для кошек', 'Мясные кусочки из индейки в соусе · 80 г', 'Альфа Пет (Alpha Pet)', 143, 'from-[#dcecf4] to-[#f6fbfe]', 126),
  ('cats-choice-tofu-6l', 'cats-choice-tofu-6l', 'КЭТС ЧОЙС растительный комкующийся наполнитель с pH-индикатором', '6 л · 2,5 кг', 'КЭТС ЧОЙС (Cat''s choice)', 885, 'from-[#dcefdc] to-[#f6fcf4]', 127),
  ('triol-emerald-bed-m', 'triol-emerald-bed-m', 'ТРИОЛ Лежанка прямоугольная для животных «Изумруд» M', 'Бирюзовая · 520×450×170 мм · Gamma', 'Триол (Triol)', 2375, 'from-[#dce5e4] to-[#f6fbfa]', 128)
) AS v(group_key, slug, name, subtitle, manufacturer, price, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;