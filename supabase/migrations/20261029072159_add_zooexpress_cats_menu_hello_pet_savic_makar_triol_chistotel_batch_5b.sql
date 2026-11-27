DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 2540;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, v.slug, v.name, '', v.manufacturer, v.price, v.old_price, v.badge, v.color, NULL, v_sort + v.n
  FROM (VALUES
    (1, 'zooexpress-lucky-frame-40-5', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий LUCKY c рамкой 40,5*27,8 см', 'Зооэкспресс (Zooexpress)', 370::integer, NULL::integer, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (2, 'zooexpress-lux-frame-pattern-41', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий LUX c рамкой и рисунком 41*30*12 см', 'Зооэкспресс (Zooexpress)', 944, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (3, 'hello-pet-detangler-drop', 'ХЭЛЛОУ ПЭТ Колтунорез Капля', 'Хэллоу Пэт (Hello Pet)', 614, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (4, 'zooexpress-cat-mesh-small-41', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий КОШКА с сеткой Малый 41*25,5*6 см.', 'Зооэкспресс (Zooexpress)', 362, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (5, 'zooexpress-cat-mesh-large-44', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий КОШКА с сеткой Большой 44,5*29,5*6 см.', 'Зооэкспресс (Zooexpress)', 475, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (6, 'cats-menu-lamb-mkb-340', 'КЭТС МЕНЮ консервы для кошек с Ягненком (Профилактика МКБ)/ 340 гр', 'Кэтс Меню (Cats Menu)', 97, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (7, 'hello-pet-slicker-active-large', 'ХЭЛЛОУ ПЭТ Пуходерка пластик с активным кордом Большая', 'Хэллоу Пэт (Hello Pet)', 1357, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (8, 'zooexpress-lux-41-30-9', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий LUX 41*30*9 см', 'Зооэкспресс (Zooexpress)', 428, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (9, 'cats-menu-beef-mkb-340', 'КЭТС МЕНЮ консервы для кошек с Говядиной (Профилактика МКБ)/ 340 гр', 'Кэтс Меню (Cats Menu)', 97, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (10, 'hello-pet-slicker-active-medium', 'ХЭЛЛОУ ПЭТ Пуходерка пластик с активным кордом Средняя', 'Хэллоу Пэт (Hello Pet)', 1193, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (11, 'cats-menu-sterilised-rabbit-340', 'КЭТС МЕНЮ консервы для стерилизованных кошек с Кроликом/ 340 гр', 'Кэтс Меню (Cats Menu)', 97, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (12, 'hello-pet-slicker-active-small', 'ХЭЛЛОУ ПЭТ Пуходерка пластик с активным кордом Малая', 'Хэллоу Пэт (Hello Pet)', 1152, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (13, 'cats-menu-sterilised-turkey-340', 'КЭТС МЕНЮ консервы для стерилизованных кошек с Индейкой/ 340 гр', 'Кэтс Меню (Cats Menu)', 93, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (14, 'hello-pet-slicker-drop-mini', 'ХЭЛЛОУ ПЭТ Пуходерка пластик с каплей Мини', 'Хэллоу Пэт (Hello Pet)', 613, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (15, 'savic-isis-tray-50-grey', 'САВИК Туалет кошачий LITTER TRAY ISIS с бортом 50 см Серый', 'Савик (Savic)', 1093, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (16, 'cats-menu-sterilised-chicken-340', 'КЭТС МЕНЮ консервы для стерилизованных кошек с Курочкой/ 340 гр', 'Кэтс Меню (Cats Menu)', 97, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]'),
    (17, 'hello-pet-metal-triangle', 'ХЭЛЛОУ ПЭТ Пуходерка металлическая треугольная', 'Хэллоу Пэт (Hello Pet)', 1273, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (18, 'savic-aseo-high-grey', 'САВИК Туалет кошачий ASEO с высоким и съемным бортом Серый', 'Савик (Savic)', 1876, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (19, 'makar-box-grey-55', 'МАКАР Туалет-бокс кошачий с выдвижным поддоном Серый 55*42*43 см', 'Макар (Makar)', 12480, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (20, 'savic-gizmo-52-blue', 'САВИК Туалет кошачий GIZMO с бортом 52 см Голубой', 'Савик (Savic)', 1372, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (21, 'savic-nestor-white-grey', 'САВИК Туалет кошачий NESTOR закрытый Белый/серый', 'Савик (Savic)', 3515, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (22, 'hello-pet-metal-small', 'ХЭЛЛОУ ПЭТ Пуходерка металлическая малая', 'Хэллоу Пэт (Hello Pet)', 1007, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (23, 'savic-nestor-white-black', 'САВИК Туалет кошачий NESTOR закрытый Белый/черный', 'Савик (Savic)', 2729, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (24, 'hello-pet-metal-drop-xl', 'ХЭЛЛОУ ПЭТ Пуходерка металлическая с каплей большая XL', 'Хэллоу Пэт (Hello Pet)', 1739, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (25, 'triol-bowl-blue-band-0-49', 'ТРИОЛ Миска металлическая с синей резинкой, 0,49л', 'Триол (Triol)', 462, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (26, 'savic-nestor-white-blue', 'САВИК Туалет кошачий NESTOR закрытый Белый/синий', 'Савик (Savic)', 3515, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (27, 'hello-pet-metal-drop-l', 'ХЭЛЛОУ ПЭТ Пуходерка металлическая с каплей большая L', 'Хэллоу Пэт (Hello Pet)', 1431, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (28, 'triol-bowl-blue-band-0-3', 'ТРИОЛ Миска металлическая с синей резинкой, 0,3л', 'Триол (Triol)', 394, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (29, 'hello-pet-metal-drop-m', 'ХЭЛЛОУ ПЭТ Пуходерка металлическая с каплей средняя', 'Хэллоу Пэт (Hello Pet)', 737, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (30, 'hello-pet-metal-drop-s', 'ХЭЛЛОУ ПЭТ Пуходерка металлическая с каплей малая', 'Хэллоу Пэт (Hello Pet)', 698, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (31, 'hello-pet-plastic-drop-large', 'ХЭЛЛОУ ПЭТ Пуходерка пластик с каплей большая', 'Хэллоу Пэт (Hello Pet)', 890, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (32, 'chistotel-tar-shampoo-cats-dogs', 'ЧИСТОТЕЛ Дегтярный Шампунь для кошек и собак 220 мл', 'Чистотел', 359, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (33, 'dogman-triplex-small-31', 'ДОГМАН Туалет кошачий Триплекс малый 31*41*13 см', 'Догман', 746, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (34, 'dogman-triplex-medium-34', 'ДОГМАН Туалет кошачий Триплекс средний 34*44*15 см', 'Догман', 956, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (35, 'hello-pet-plastic-drop-small', 'ХЭЛЛОУ ПЭТ Пуходерка пластик с каплей малая', 'Хэллоу Пэт (Hello Pet)', 613, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (36, 'triol-bowl-dragonfly-0-75', 'ТРИОЛ Миска металлическая на резинке "Стрекоза", 0,75л', 'Триол (Triol)', 884, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (37, 'chistotel-untangling-cats', 'ЧИСТОТЕЛ Распутывающий Шампунь для кошек 220 мл', 'Чистотел', 252, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (38, 'triol-gamma-oval-brush-small', 'ТРИОЛ Gamma Щетка резиновая овальная малая, 125х80 мм', 'Триол (Triol)', 339, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (39, 'triol-bowl-dragonfly-0-45', 'ТРИОЛ Миска металлическая на резинке "Стрекоза", 0,45л', 'Триол (Triol)', 675, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (40, 'chistotel-hypoallergenic-cats', 'ЧИСТОТЕЛ Гипоаллергенный Шампунь для кошек 220 мл', 'Чистотел', 252, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]')
  ) AS v(n, slug, name, manufacturer, price, old_price, badge, color)
  WHERE NOT EXISTS (
    SELECT 1 FROM pet_products p WHERE p.category_id = v_cat_id AND p.name = v.name
  );
END $$;
