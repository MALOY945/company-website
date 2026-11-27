/*
# Add SV collar XL, Original Choice, FeelGood, Foxie, Craftia Harmona, Gurman Golden, Cat Step, Inaba Vet Churu, Whiskas

1. New catalog rows added to the `cats` category.
2. Price handling: discounted items store current price in `price` and original in `old_price`.
   - Original Choice kitten turkey/blueberry: 478 current, 562 old.
   - Whiskas pouches: 33.90 current, 42 old.
   - "Акция" badge preserved where supplied.
3. Multi-size products grouped via group_key.
4. Security: uses existing catalog RLS; no new write permissions.
5. Additive and safe to re-run by slug; no existing rows deleted.
*/

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, old_price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, v.price::numeric, v.old_price::numeric, v.badge, 5.0, v.color, v.sort_order::int
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('sv-inflatable-collar-xl', 'sv-inflatable-collar-xl', 'СВ воротник защитный надувной для кошек и собак', 'XL · обхват шеи 50–65 см', 'СВ', '1394', NULL, NULL, 'from-[#f3e2dc] to-[#fff7f3]', '310'),
  ('original-choice-vet-diet-urinary', 'original-choice-vet-diet-urinary', 'Оригинал Чойс VET DIET Urinary для кошек', 'Профилактика МКБ · 85 г', 'Оригинал Чойс (Original Choice)', '111', NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', '311'),
  ('feelgood-milk-replacer-kitten', 'feelgood-milk-replacer-kitten', 'ФилГуд заменитель молока (молочная смесь) для котят', '300 г', 'ФилГуд (FeelGood)', '2285', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '312'),
  ('foxie-collar-camo-m-blue', 'foxie-collar-camo-m-blue', 'ФОКСИ ошейник для собак Camo М', '1,9×35–50 см · голубой', 'ФОКСИ (FOXIE)', '320', NULL, NULL, 'from-[#dceaf3] to-[#f5fbff]', '313'),
  ('craftia-harmona-sterilized-lamb-deer', 'craftia-harmona-sterilized-lamb-deer-320', 'КРАФТИЯ HARMONA сухой корм для стерилизованных кошек', 'Ягненок с олениной · 0,320 кг', 'Крафтия', '853', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '314'),
  ('craftia-harmona-sterilized-lamb-deer', 'craftia-harmona-sterilized-lamb-deer-1400', 'КРАФТИЯ HARMONA сухой корм для стерилизованных кошек', 'Ягненок с олениной · 1,400 кг', 'Крафтия', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '315'),
  ('gurman-golden-kitten-turkey-giblets', 'gurman-golden-kitten-turkey-giblets', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для котят', 'Индейка с потрошками в желе · 100 г', 'Четвероногий Гурман', '206', NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', '316'),
  ('gurman-golden-kitten-turkey-veal', 'gurman-golden-kitten-turkey-veal', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для котят', 'Индейка с телятиной в желе · 100 г', 'Четвероногий Гурман', '191', NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]', '317'),
  ('gurman-golden-kitten-chicken-veal', 'gurman-golden-kitten-chicken-veal', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для котят', 'Цыпленок с телятиной в желе · 100 г', 'Четвероногий Гурман', '196', NULL, 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '318'),
  ('original-choice-sterilized-turkey-cowberry', 'original-choice-sterilized-turkey-cowberry-400', 'Оригинал Чойс сухой корм для стерилизованных кошек', 'Индейка и брусника · 0,400 кг', 'Оригинал Чойс (Original Choice)', '644', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '319'),
  ('original-choice-sterilized-turkey-cowberry', 'original-choice-sterilized-turkey-cowberry-1500', 'Оригинал Чойс сухой корм для стерилизованных кошек', 'Индейка и брусника · 1,500 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '320'),
  ('original-choice-sterilized-turkey-cowberry', 'original-choice-sterilized-turkey-cowberry-7000', 'Оригинал Чойс сухой корм для стерилизованных кошек', 'Индейка и брусника · 7 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '321'),
  ('original-choice-sterilized-lamb-cranberry', 'original-choice-sterilized-lamb-cranberry-400', 'Оригинал Чойс сухой корм для стерилизованных кошек', 'Ягненок и клюква · 0,400 кг', 'Оригинал Чойс (Original Choice)', '644', NULL, 'Акция', 'from-[#f5d9c9] to-[#fff4ec]', '322'),
  ('original-choice-sterilized-lamb-cranberry', 'original-choice-sterilized-lamb-cranberry-1500', 'Оригинал Чойс сухой корм для стерилизованных кошек', 'Ягненок и клюква · 1,500 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '323'),
  ('original-choice-sterilized-lamb-cranberry', 'original-choice-sterilized-lamb-cranberry-7000', 'Оригинал Чойс сухой корм для стерилизованных кошек', 'Ягненок и клюква · 7 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '324'),
  ('original-choice-kitten-turkey-blueberry', 'original-choice-kitten-turkey-blueberry-400', 'Оригинал Чойс сухой корм для котят, беременных и кормящих кошек', 'Индейка и черника · 0,400 кг', 'Оригинал Чойс (Original Choice)', '478', '562', NULL, 'from-[#f5d9c9] to-[#fff4ec]', '325'),
  ('original-choice-kitten-turkey-blueberry', 'original-choice-kitten-turkey-blueberry-1500', 'Оригинал Чойс сухой корм для котят, беременных и кормящих кошек', 'Индейка и черника · 1,500 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '326'),
  ('original-choice-kitten-turkey-blueberry', 'original-choice-kitten-turkey-blueberry-7000', 'Оригинал Чойс сухой корм для котят, беременных и кормящих кошек', 'Индейка и черника · 7 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '327'),
  ('original-choice-sensitive-turkey-blackberry', 'original-choice-sensitive-turkey-blackberry-400', 'Оригинал Чойс сухой корм для кошек с чувствительным пищеварением', 'Индейка и ежевика · 0,400 кг', 'Оригинал Чойс (Original Choice)', '637', NULL, 'Акция', 'from-[#f5d9c9] to-[#fff4ec]', '328'),
  ('original-choice-sensitive-turkey-blackberry', 'original-choice-sensitive-turkey-blackberry-1500', 'Оригинал Чойс сухой корм для кошек с чувствительным пищеварением', 'Индейка и ежевика · 1,500 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '329'),
  ('original-choice-sensitive-turkey-blackberry', 'original-choice-sensitive-turkey-blackberry-7000', 'Оригинал Чойс сухой корм для кошек с чувствительным пищеварением', 'Индейка и ежевика · 7 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '330'),
  ('original-choice-beef-pomegranate', 'original-choice-beef-pomegranate-400', 'Оригинал Чойс сухой корм для кошек', 'Говядина и гранат · 0,400 кг', 'Оригинал Чойс (Original Choice)', '533', NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '331'),
  ('original-choice-beef-pomegranate', 'original-choice-beef-pomegranate-1500', 'Оригинал Чойс сухой корм для кошек', 'Говядина и гранат · 1,500 кг', 'Оригинал Чойс (Original Choice)', NULL, NULL, NULL, 'from-[#f5d9c9] to-[#fff4ec]', '332'),
  ('cat-step-wood-pellets', 'cat-step-wood-pellets-5l', 'КЭТ СТЭП Wood Pellets наполнитель для кошачьего туалета комкующийся растительный', '5 л', 'Кэт Стэп (Cat Step)', '636', NULL, NULL, 'from-[#dcefdc] to-[#f6fcf4]', '333'),
  ('cat-step-wood-pellets', 'cat-step-wood-pellets-10l', 'КЭТ СТЭП Wood Pellets наполнитель для кошачьего туалета комкующийся растительный', '10 л', 'Кэт Стэп (Cat Step)', NULL, NULL, NULL, 'from-[#dcefdc] to-[#f6fcf4]', '334'),
  ('inaba-vet-churu-chicken-kidney', 'inaba-vet-churu-chicken-kidney', 'ИНАБА INABA VET CHURU лакомство для кошек пюре', 'Куриное филе · здоровье почек · 4 шт. × 14 г', 'Инаба (Inaba)', '330', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '335'),
  ('inaba-vet-churu-chicken-ph', 'inaba-vet-churu-chicken-ph', 'ИНАБА INABA VET CHURU лакомство для кошек пюре', 'Куриное филе · поддержание pH мочи · 4 шт. × 14 г', 'Инаба (Inaba)', '330', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '336'),
  ('inaba-vet-churu-tuna-water-balance', 'inaba-vet-churu-tuna-water-balance', 'ИНАБА INABA VET CHURU лакомство для кошек пюре', 'Тунец Магуро · водный баланс · 4 шт. × 14 г', 'Инаба (Inaba)', '330', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '337'),
  ('inaba-vet-churu-chicken-energy', 'inaba-vet-churu-chicken-energy', 'ИНАБА INABA VET CHURU лакомство для кошек пюре', 'Куриное филе · энергия · 4 шт. × 14 г', 'Инаба (Inaba)', '330', NULL, NULL, 'from-[#f5e5be] to-[#fff9e7]', '338'),
  ('inaba-vet-churu-chicken-gi', 'inaba-vet-churu-chicken-gi', 'ИНАБА INABA VET CHURU лакомство для кошек пюре', 'Куриное филе · здоровье ЖКТ · 4 шт. × 14 г', 'Инаба (Inaba)', '330', NULL, 'Акция', 'from-[#f5e5be] to-[#fff9e7]', '339'),
  ('whiskas-jelly-turkey-rabbit', 'whiskas-jelly-turkey-rabbit', 'ВИСКАС пауч для кошек сочное желе', 'С индейкой и кроликом · 75 г', 'Вискас (Whiskas)', '33.90', '42', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '340'),
  ('whiskas-stew-cod', 'whiskas-stew-cod', 'ВИСКАС пауч для кошек аппетитное рагу', 'С треской · 75 г', 'Вискас (Whiskas)', '33.90', '42', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '341'),
  ('whiskas-jelly-rabbit', 'whiskas-jelly-rabbit', 'ВИСКАС пауч для кошек сочное желе', 'С кроликом · 75 г', 'Вискас (Whiskas)', '33.90', '42', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '342'),
  ('whiskas-jelly-veal', 'whiskas-jelly-veal', 'ВИСКАС пауч для кошек сочное желе', 'С телятиной · 75 г', 'Вискас (Whiskas)', '33.90', '42', 'Акция', 'from-[#dcecf4] to-[#f6fbfe]', '343'),
  ('whiskas-special-turkey-liver-veg', 'whiskas-special-turkey-liver-veg', 'ВИСКАС пауч для кошек «Особое удовольствие»', 'Индейка, печень и овощи в желе · 75 г', 'Вискас (Whiskas)', '33.90', '42', NULL, 'from-[#dcecf4] to-[#f6fbfe]', '344')
) AS v(group_key, slug, name, subtitle, manufacturer, price, old_price, badge, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;