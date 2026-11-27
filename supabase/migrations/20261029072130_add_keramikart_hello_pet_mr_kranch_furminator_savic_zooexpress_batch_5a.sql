DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 2500;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, v.slug, v.name, '', v.manufacturer, v.price, v.old_price, v.badge, v.color, NULL, v_sort + v.n
  FROM (VALUES
    (1, 'keramikart-muzzle-200-black-white', 'КЕРАМИКАРТ Миска керамическая для кошек Мордочка кошки 200 мл, черная с белым', 'Керамикарт', 377::integer, NULL::integer, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]'),
    (2, 'keramikart-muzzle-200-pink', 'КЕРАМИКАРТ Миска керамическая для кошек Мордочка кошки 200 мл, розовая', 'Керамикарт', 383, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (3, 'hello-pet-trimming-18-short-teeth', 'ХЭЛЛОУ ПЭТ Тримминг 18 коротких зубьев', 'Хэллоу Пэт (Hello Pet)', 1322, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (4, 'hello-pet-trimmer-mini-25', 'ХЭЛЛОУ ПЭТ Триммер мини/ 25 зубьев', 'Хэллоу Пэт (Hello Pet)', 2914, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (5, 'hello-pet-trimmer-small-43', 'ХЭЛЛОУ ПЭТ Триммер малый/ 43 зуба', 'Хэллоу Пэт (Hello Pet)', 4337, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (6, 'mr-kranch-bowl-red-white-fish-300', 'МИСТЕР КРАНЧ (Mr.Kranch) Миска керамическая для кошек Красно-белая с рыбками, 300 мл', 'Мистер Кранч (Mr.Kranch)', 421, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (7, 'mr-kranch-bowl-white-cat-210', 'МИСТЕР КРАНЧ (Mr.Kranch) Миска керамическая для кошек Белая с кошкой, 210 мл', 'Мистер Кранч (Mr.Kranch)', 412, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (8, 'hello-pet-trimmer-medium-65', 'ХЭЛЛОУ ПЭТ Триммер средний/ 65 зубьев', 'Хэллоу Пэт (Hello Pet)', 3760, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (9, 'furminator-my-first-groomer-kitten-set', 'FURMINATOR Фурминатор My FURst Groomer набор для котят Мой первый грумер', 'Фурминатор (Furminator)', 3117, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (10, 'mr-kranch-bowl-muzzle-160-blue', 'МИСТЕР КРАНЧ (Mr.Kranch) Миска керамическая для кошек Мордочка кошки 160 мл, голубая', 'Мистер Кранч (Mr.Kranch)', 412, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (11, 'furminator-rake-18mm-rotating', 'FURMINATOR Гребень Rake зубцы вращающиеся 18 мм', 'Фурминатор (Furminator)', 1764, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (12, 'furminator-ml-short-hair-large-cats', 'FURMINATOR Фурминатор M/L для больших кошек с короткой шерстью', 'Фурминатор (Furminator)', 3840, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (13, 'trixie-round-brush-double-sided', 'ТРИКСИ Щётка круглая двухсторонняя', 'Трикси (Trixie)', 382, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (14, 'tru-touch-glove-comb', 'ТРУ ТАЧ Расческа-перчатка', 'Тру Тач (True Touch)', 250, NULL, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]'),
    (15, 'keramikart-fish-140-orange', 'КЕРАМИКАРТ Миска керамическая для кошек с рыбками 140 мл, оранжевая', 'Керамикарт', 392, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (16, 'mr-kranch-bow-cat-370-orange', 'МИСТЕР КРАНЧ (Mr.Kranch) Миска керамическая для кошек Кошка с бантиком 370 мл, оранжевая', 'Мистер Кранч (Mr.Kranch)', 564, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (17, 'hagen-le-salon-massage-brush-cats', 'ХАГЕН le salon Щетка массажная для кошек', 'Хаген (Hagen)', 351, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (18, 'triol-puszok-tray-white-grey', 'ТРИОЛ Туалет прямоугольный с высоким бортом "Пушок", белый/серый, 455*350*190мм', 'Триол (Triol)', 794, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (19, 'mr-kranch-bow-cat-370-lilac', 'МИСТЕР КРАНЧ (Mr.Kranch) Миска керамическая для кошек Кошка с бантиком 370 мл, лиловая', 'Мистер Кранч (Mr.Kranch)', 543, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (20, 'savic-iris-tray-50-blue', 'САВИК Туалет кошачий LITTER TRAY IRIZ с бортом 50 см Синий', 'Савик (Savic)', 1093, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (21, 'trixie-anti-fluff-brush', 'ТРИКСИ Щетка Анти-пух', 'Трикси (Trixie)', 514, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (22, 'keramikart-meow-200-white', 'КЕРАМИКАРТ Миска керамическая для кошек MEOW! 200 мл, белая', 'Керамикарт', 242, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (23, 'savic-iris-tray-50-bronze', 'САВИК Туалет кошачий LITTER TRAY IRIZ с бортом 50 см Бронзовый', 'Савик (Savic)', 932, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (24, 'keramikart-meow-200-lilac', 'КЕРАМИКАРТ Миска керамическая для кошек MEOW! 200 мл, сиреневая', 'Керамикарт', 242, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (25, 'savic-iris-tray-42-green', 'САВИК Туалет кошачий LITTER TRAY IRIZ с бортом 42 см Зеленый', 'Савик (Savic)', 710, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (26, 'savic-iris-42-assorted', 'САВИК Туалет кошачий LITTER IRIZ 42 см/ цвет в ассортименте', 'Савик (Savic)', 710, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (27, 'savic-iris-tray-42-bronze', 'САВИК Туалет кошачий LITTER TRAY IRIZ с бортом 42 см Бронзовый', 'Савик (Savic)', 710, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (28, 'keramikart-food-340-white', 'КЕРАМИКАРТ Миска керамическая для кошек и собак Food 340 мл, белая', 'Керамикарт', 608, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (29, 'savic-tray-small-38', 'САВИК Туалет кошачий LITTER TRAY Small 38 см', 'Савик (Savic)', 399, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (30, 'zooexpress-eva-mesh-high-legs', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий ЕВА с сеткой, высокие ножки 39,5*26,5*6,5 см', 'Зооэкспресс (Zooexpress)', 489, NULL, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]'),
    (31, 'mr-kranch-bowl-muzzle-250-green', 'МИСТЕР КРАНЧ (Mr.Kranch) Миска керамическая Мордочка кошки 250 мл, зеленая', 'Мистер Кранч (Mr.Kranch)', 325, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (32, 'zooexpress-rich-frame-41', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий RICH с рамкой на защелках 41*30*14 см', 'Зооэкспресс (Zooexpress)', 1123, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (33, 'zooexpress-lucky-39-5', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий LUCKY 39,5*26,5*6,5 см', 'Зооэкспресс (Zooexpress)', 153, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (34, 'home-pet-bowl-beige-pearl-200', 'ХОУМ ПЭТ Миска для животных Бежевый перламутр 200 мл', 'Хоум Пэт (Home Pet)', 85, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (35, 'home-pet-bowl-red-pearl-200', 'ХОУМ ПЭТ Миска для животных Красный перламутр 200 мл', 'Хоум Пэт (Home Pet)', 85, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (36, 'home-pet-bowl-turquoise-pearl-200', 'ХОУМ ПЭТ Миска для животных Бирюзовый перламутр 200 мл', 'Хоум Пэт (Home Pet)', 85, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (37, 'home-pet-bowl-green-pearl-200', 'ХОУМ ПЭТ Миска для животных Зеленый перламутр 200 мл', 'Хоум Пэт (Home Pet)', 85, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (38, 'home-pet-bowl-atlantis-pearl-200', 'ХОУМ ПЭТ Миска для животных Atlantis перламутр 200 мл/ цвет в ассортименте', 'Хоум Пэт (Home Pet)', 98, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (39, 'home-pet-double-bowl-atlantis-2x300', 'ХОУМ ПЭТ Миска двойная для кошек Atlantis 2 x 300 мл', 'Хоум Пэт (Home Pet)', 215, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]'),
    (40, 'zooexpress-kitty-mesh-small-32-5', 'ЗООЭКСПРЕСС ZOOEXPRESS Туалет кошачий КИТТИ с сеткой малый 32,5*23,5*5 см', 'Зооэкспресс (Zooexpress)', 346, NULL, NULL, 'from-[#dcecf4] to-[#f6fbfe]')
  ) AS v(n, slug, name, manufacturer, price, old_price, badge, color)
  WHERE NOT EXISTS (
    SELECT 1 FROM pet_products p WHERE p.category_id = v_cat_id AND p.name = v.name
  );
END $$;
