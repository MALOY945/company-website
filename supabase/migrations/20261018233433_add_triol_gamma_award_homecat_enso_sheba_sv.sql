/*
# Add Triol Gamma carriers, Award Special Care, Homecat Frost Touch boxes, Naturel litter, Alpha Pet cream treats, Enso, Sheba, and SV collar

1. New catalog rows added to the `cats` category.
2. Price handling: discounted items store current price in `price` and original in `old_price`.
   - Homecat Naturel Multifruit/Original: 586 ₽ current, 646 ₽ old on smallest size; larger sizes NULL.
   - Enso Duck/Rabbit: 77 ₽ current, 97 ₽ old.
   - Sheba soups: 47 ₽ current, 55 ₽ old.
   - "Акция" badge preserved where supplied.
3. Security: uses existing catalog RLS; no new write permissions.
4. Additive and safe to re-run by slug; no existing rows deleted.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, old_price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price::numeric, v.old_price::numeric, v.badge, 5.0, v.color, v.sort_order::int
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('triol-gamma-bag-edu-po-delam', 'triol-gamma-bag-edu-po-delam', 'ТРИОЛ Gamma сумка-переноска для животных «Еду по делам»', '430×240×240 мм', 'Триол (Triol)', '2297', NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', '280'),
  ('triol-gamma-bag-samoe-cennoe', 'triol-gamma-bag-samoe-cennoe', 'ТРИОЛ Gamma сумка-переноска для животных «Самое ценное внутри»', '430×240×240 мм', 'Триол (Triol)', '2297', NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', '281'),
  ('award-special-care-weight-control-rabbit', 'award-special-care-weight-control-rabbit', 'АВАРД сухой корм SPECIAL CARE Weight Control для стерилизованных кошек', 'Контроль веса · свежее мясо кролика', 'АВАРД AWARD', '1367', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '282'),
  ('award-special-care-sensitive-skin-fish', 'award-special-care-sensitive-skin-fish', 'АВАРД сухой корм SPECIAL CARE Sensitive Skin&Coat для взрослых кошек', 'Здоровая кожа и шерсть · свежая белая рыба', 'АВАРД AWARD', '1367', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '283'),
  ('award-special-care-sensitive-digestion-duck', 'award-special-care-sensitive-digestion-duck', 'АВАРД сухой корм SPECIAL CARE Sensitive Digestion для взрослых кошек', 'Чувствительное пищеварение · свежее мясо утки', 'АВАРД AWARD', '1367', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '284'),
  ('homecat-frost-touch-litter-grid', 'homecat-frost-touch-litter-grid', 'ХОУМ КЭТ Frost Touch туалет для кошек с сеткой', '46,5×34,5×9,5 см · цвет в ассортименте', 'Хоум Кэт (Homecat)', '1196', NULL, NULL, 'from-[#dceaf3] to-[#f5fbff]', '285'),
  ('homecat-frost-touch-litter-low-scoop', 'homecat-frost-touch-litter-low-scoop', 'ХОУМ КЭТ Frost Touch туалет для кошек с низким бортом и совком', '48×35,5×13 см · цвет в ассортименте', 'Хоум Кэт (Homecat)', '1094', NULL, NULL, 'from-[#dceaf3] to-[#f5fbff]', '286'),
  ('homecat-frost-touch-litter-high-scoop', 'homecat-frost-touch-litter-high-scoop', 'ХОУМ КЭТ Frost Touch туалет для кошек с высоким бортом и совком', '48×35,5×18,5 см · цвет в ассортименте', 'Хоум Кэт (Homecat)', '1196', NULL, NULL, 'from-[#dceaf3] to-[#f5fbff]', '287'),
  ('homecat-frost-touch-litter-low-grid', 'homecat-frost-touch-litter-low-grid', 'ХОУМ КЭТ Frost Touch туалет для кошек с низким бортом и сеткой', '48×35,5×13 см · цвет в ассортименте', 'Хоум Кэт (Homecat)', '1584', NULL, 'Акция', 'from-[#dceaf3] to-[#f5fbff]', '288'),
  ('homecat-naturel-multifruit', 'homecat-naturel-multifruit-5l', 'ХОУМ КЭТ НАТУРЕЛЬ Мультифрукт наполнитель комкующийся растительный', '5 л', 'Хоум Кэт (Homecat)', '586', '646', 'Акция', 'from-[#dcefdc] to-[#f6fcf4]', '289'),
  ('homecat-naturel-multifruit', 'homecat-naturel-multifruit-10l', 'ХОУМ КЭТ НАТУРЕЛЬ Мультифрукт наполнитель комкующийся растительный', '10 л', 'Хоум Кэт (Homecat)', NULL, NULL, NULL, 'from-[#dcefdc] to-[#f6fcf4]', '290'),
  ('homecat-naturel-multifruit', 'homecat-naturel-multifruit-15l', 'ХОУМ КЭТ НАТУРЕЛЬ Мультифрукт наполнитель комкующийся растительный', '15 л', 'Хоум Кэт (Homecat)', NULL, NULL, NULL, 'from-[#dcefdc] to-[#f6fcf4]', '291'),
  ('homecat-naturel-original', 'homecat-naturel-original-5l', 'ХОУМ КЭТ НАТУРЕЛЬ Original наполнитель комкующийся растительный', '5 л', 'Хоум Кэт (Homecat)', '586', '646', NULL, 'from-[#dcefdc] to-[#f6fcf4]', '292'),
  ('homecat-naturel-original', 'homecat-naturel-original-10l', 'ХОУМ КЭТ НАТУРЕЛЬ Original наполнитель комкующийся растительный', '10 л', 'Хоум Кэт (Homecat)', NULL, NULL, NULL, 'from-[#dcefdc] to-[#f6fcf4]', '293'),
  ('homecat-naturel-original', 'homecat-naturel-original-15l', 'ХОУМ КЭТ НАТУРЕЛЬ Original наполнитель комкующийся растительный', '15 л', 'Хоум Кэт (Homecat)', NULL, NULL, NULL, 'from-[#dcefdc] to-[#f6fcf4]', '294'),
  ('alpha-pet-cream-tuna-flax', 'alpha-pet-cream-tuna-flax', 'АЛЬФАПЕТ Superpremium крем-лакомство для кошек', 'Тунец и льняное семя · 4 шт. × 12 г', 'Альфа Пет (Alpha Pet)', '186', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '295'),
  ('alpha-pet-cream-shrimp-mollusks', 'alpha-pet-cream-shrimp-mollusks', 'АЛЬФАПЕТ Superpremium крем-лакомство для кошек', 'Креветка и моллюски · 4 шт. × 12 г', 'Альфа Пет (Alpha Pet)', '186', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '296'),
  ('alpha-pet-cream-lamb-sea-buckthorn', 'alpha-pet-cream-lamb-sea-buckthorn', 'АЛЬФАПЕТ Superpremium крем-лакомство для кошек', 'Ягненок и облепиха · 4 шт. × 12 г', 'Альфа Пет (Alpha Pet)', '186', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '297'),
  ('alpha-pet-cream-rabbit-apple', 'alpha-pet-cream-rabbit-apple', 'АЛЬФАПЕТ Superpremium крем-лакомство для кошек', 'Кролик и яблоко · 4 шт. × 12 г', 'Альфа Пет (Alpha Pet)', '186', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '298'),
  ('enso-daily-diet-quail-stress', 'enso-daily-diet-quail-stress', 'ЭНСО DAILY DIET пауч для кошек для профилактики стресса', 'Кусочки в соусе с перепелкой · 85 г', 'ЭНСО (ENSO)', '97', NULL, 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '299'),
  ('enso-daily-diet-duck-mkb', 'enso-daily-diet-duck-mkb', 'ЭНСО DAILY DIET пауч для кошек для профилактики МКБ', 'Кусочки в соусе с уткой · 85 г', 'ЭНСО (ENSO)', '77', '97', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '300'),
  ('enso-daily-diet-rabbit-gi', 'enso-daily-diet-rabbit-gi', 'ЭНСО DAILY DIET пауч для кошек для поддержания здоровья ЖКТ', 'Кусочки в соусе с кроликом · 85 г', 'ЭНСО (ENSO)', '77', '97', NULL, 'from-[#dcecf4] to-[#f6fbfe]', '301'),
  ('enso-daily-diet-trout-skin-coat', 'enso-daily-diet-trout-skin-coat', 'ЭНСО DAILY DIET пауч для кошек для поддержания здоровья кожи и красоты шерсти', 'Кусочки в соусе с форелью · 85 г', 'ЭНСО (ENSO)', '97', NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', '302'),
  ('enso-daily-diet-turkey-liver', 'enso-daily-diet-turkey-liver', 'ЭНСО DAILY DIET пауч для кошек для поддержания здоровья печени', 'Кусочки в соусе с индейкой · 85 г', 'ЭНСО (ENSO)', '97', NULL, 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '303'),
  ('sheba-soup-trout', 'sheba-soup-trout', 'ШЕБА пауч для кошек суп', 'С форелью · 70 г', 'Шеба (Sheba)', '47', '55', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '304'),
  ('sheba-soup-chicken', 'sheba-soup-chicken', 'ШЕБА пауч для кошек суп', 'С курицей · 70 г', 'Шеба (Sheba)', '47', '55', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '305'),
  ('sheba-soup-beef', 'sheba-soup-beef', 'ШЕБА пауч для кошек суп', 'С говядиной · 70 г', 'Шеба (Sheba)', '47', '55', NULL, 'from-[#dcecf4] to-[#f6fbfe]', '306'),
  ('sv-inflatable-collar-xs', 'sv-inflatable-collar-xs', 'СВ воротник защитный надувной для кошек и собак', 'XS · обхват шеи 15 см', 'СВ', '998', NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', '307')
) AS v(group_key, slug, name, subtitle, manufacturer, price, old_price, badge, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;