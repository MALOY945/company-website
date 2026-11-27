DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 2580;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, v.slug, v.name, '', v.manufacturer, v.price, v.old_price, v.badge, v.color, NULL, v_sort + v.n
  FROM (VALUES
    (1, 'triol-gamma-oval-brush-large', 'ТРИОЛ Gamma Щетка резиновая овальная большая, 165х105 мм', 'Триол (Triol)', 435::integer, NULL::integer, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (2, 'triol-bowl-dragonfly-0-25', 'ТРИОЛ Миска металлическая на резинке "Стрекоза", 0,25л', 'Триол (Triol)', 561, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (3, 'chistotel-restorative-cats', 'ЧИСТОТЕЛ Восстанавливающий Шампунь для кошек 220 мл', 'Чистотел', 252, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (4, 'dogman-triplex-corner-42', 'ДОГМАН Туалет кошачий Триплекс угловой 42*42*15 см.', 'Догман', 787, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (5, 'triol-standard-brush-m', 'ТРИОЛ Щетка СТАНДАРТ двусторонняя M, 50х215 мм блистер', 'Триол (Triol)', 781, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (6, 'chistotel-soft-puppy-kitten', 'ЧИСТОТЕЛ Мягкий Шампунь для щенков и котят 220 мл', 'Чистотел', 262, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (7, 'dogman-large-41', 'ДОГМАН Туалет кошачий Большой 41*31*7,5 см', 'Догман', 444, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (8, 'triol-standard-brush-l', 'ТРИОЛ Щетка СТАНДАРТ двусторонняя L, 70х250 мм', 'Триол (Triol)', 749, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (9, 'dogman-small-new-34', 'ДОГМАН Туалет кошачий Малый New 34*24,5*6,5 см', 'Догман', 283, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (10, 'chistotel-maximum-flea-puppy-kitten', 'ЧИСТОТЕЛ Максимум Шампунь от блох для щенков и котят 180 мл', 'Чистотел', 353, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (11, 'dogman-small-32', 'ДОГМАН Туалет кошачий Малый 32*25*6,5 см', 'Догман', 413, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (12, 'rolf-club-insecticidal-cats-400', 'ROLF CLUB Шампунь инсектицидный кошек 400мл', 'Рольф Клаб (Rolf Club 3D)', 696, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (13, 'rolf-club-keratin-intensive-400', 'ROLF CLUB KERATIN+ Intensive Шампунь для жесткошерстных кошек и собак 400мл', 'Рольф Клаб (Rolf Club 3D)', 586, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (14, 'dunya-dogush-small-rim-37', 'ДУНЯ ДОГУШ Туалет кошачий Малый с бортиком 37*27*13 см', 'Дуня Догуш', 590, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (15, 'triol-bowl-fish-0-45', 'ТРИОЛ Миска металлическая на резинке "Рыбка", 0,45л', 'Триол (Triol)', 675, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (16, 'rolf-club-keratin-kitty-puppy-400', 'ROLF CLUB KERATIN+ Kitty&Puppy Шампунь для котят и щенков 400 мл', 'Рольф Клаб (Rolf Club 3D)', 716, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (17, 'dunya-dogush-large-rim-43', 'ДУНЯ ДОГУШ Туалет кошачий Большой с бортиком 43*33*16 см', 'Дуня Догуш', 700, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (18, 'chistotel-bio-lavender-180', 'ЧИСТОТЕЛ Био Шампунь от блох и клещей Универсальный с Лавандой 180 мл', 'Чистотел', 288, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (19, 'dunya-dogush-xl-rim-50', 'ДУНЯ ДОГУШ Туалет кошачий Очень большой с бортиком 50*38*17 см', 'Дуня Догуш', 812, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (20, 'dunya-dogush-small-mesh-37', 'ДУНЯ ДОГУШ Туалет кошачий Малый с сеткой 37*27*8 см', 'Дуня Догуш', 590, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (21, 'dunya-dogush-medium-mesh-43', 'ДУНЯ ДОГУШ Туалет кошачий Средний с сеткой 43*33*10 см', 'Дуня Догуш', 638, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (22, 'buffalo-adult-salmon-85', 'БУФФАЛО MR. BUFFALO ADULT пауч для взрослых кошек с чувствительной кожей Лосось в соусе/ 85 гр', 'Буффало (Mr.Buffalo)', 59, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (23, 'buffalo-adult-turkey-85', 'БУФФАЛО MR. BUFFALO ADULT пауч для взрослых кошек с чувствительным пищеварением Индейка в соусе/ 85 гр', 'Буффало (Mr.Buffalo)', 63, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (24, 'buffalo-sterilised-lamb-85', 'БУФФАЛО MR. BUFFALO STERILISED пауч для стерилизованных кошек Ягненок в соусе/ 85 гр', 'Буффало (Mr.Buffalo)', 63, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (25, 'buffalo-sterilised-chicken-85', 'БУФФАЛО MR. BUFFALO STERILISED пауч для стерилизованных кошек Цыпленок в соусе/ 85 гр', 'Буффало (Mr.Buffalo)', 63, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (26, 'rolf-club-keratin-perfect-400', 'ROLF CLUB KERATIN+ Perfect Шампунь для всех типов шерсти кошек и собак 400 мл', 'Рольф Клаб (Rolf Club 3D)', 687, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (27, 'dunya-dogush-xxl-mesh-50', 'ДУНЯ ДОГУШ Туалет кошачий Экстра большой с сеткой 50*36*12,5см', 'Дуня Догуш', 858, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (28, 'triol-classic-brush-423a', 'ТРИОЛ Щетка КЛАССИКА двухсторонняя 70х240 мм (арт.423А)', 'Триол (Triol)', 394, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (29, 'rolf-club-keratin-shiny-400', 'ROLF CLUB KERATIN+ Shiny Шампунь для короткошерстных кошек и собак 400 мл', 'Рольф Клаб (Rolf Club 3D)', 716, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (30, 'rolf-club-keratin-beauty-400', 'ROLF CLUB KERATIN+ Beauty Шампунь для длинношерстных кошек и собак 400 мл', 'Рольф Клаб (Rolf Club 3D)', 716, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (31, 'triol-comb-sport-single-314', 'ТРИОЛ Расческа-грабли СПОРТ однорядная 80х155 мм (арт.314)', 'Триол (Triol)', 304, NULL, 'Акция', 'from-[#dcecf4] to-[#f6fbfe]'),
    (32, 'royal-canin-sterilised-pouch-85-meat', 'Royal Canin пауч 85г Sterilised для стерилизованных кошек кусочки в желе Мясо', 'Роял Канин (Royal Canin)', 92, 108, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (33, 'rolf-club-keratin-sensitive-400', 'ROLF CLUB KERATIN+ Sensitive Шампунь для кошек и собак склонных к аллергии 400 мл', 'Рольф Клаб (Rolf Club 3D)', 687, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (34, 'dunya-dogush-xl-mesh-rim-50', 'ДУНЯ ДОГУШ Туалет кошачий Очень большой с сеткой и бортом 50*38*17 см', 'Дуня Догуш', 1098, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (35, 'triol-comb-sport-double-314c', 'ТРИОЛ Расческа-грабли СПОРТ двухрядная 80х155 мм (арт.314С)', 'Триол (Triol)', 550, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (36, 'royal-canin-digest-sensitive-pouch-85-meat', 'Royal Canin пауч 85г Digest Sensitive для кошек с чувствительным пищеварением кусочки в соусе Мясо', 'Роял Канин (Royal Canin)', 119, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (37, 'zooexpress-kis-mesh-large-38', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий КИС с сеткой Большой 38,5*26,5*6,5 см', 'Зооэкспресс (Zooexpress)', 447, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (38, 'triol-comb-sport-single-313', 'ТРИОЛ Расческа-грабли СПОРТ однорядная 110х155 мм (арт.313)', 'Триол (Triol)', 372, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (39, 'royal-canin-hair-skin-pouch-85', 'Royal Canin пауч 85г Hair and Skin Care для кошек забота о здоровье кожи и шерсти кусочки в желе', 'Роял Канин (Royal Canin)', 119, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (40, 'rolf-club-3d-ectoparasite-200', 'ROLF CLUB 3D Шампунь инсектоакарицидный для кошек и собак 200 мл', 'Рольф Клаб (Rolf Club 3D)', 852, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]')
  ) AS v(n, slug, name, manufacturer, price, old_price, badge, color)
  WHERE NOT EXISTS (
    SELECT 1 FROM pet_products p WHERE p.category_id = v_cat_id AND p.name = v.name
  );
END $$;
