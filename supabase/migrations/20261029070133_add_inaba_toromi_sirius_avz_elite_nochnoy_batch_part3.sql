DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1760;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'inaba-churu-kitten-tuna-puree', 'ИНАБА INABA CIAO Churu Лакомство для котят Пюре с Тунцом', '4 шт по 14 г', 'Инаба (Inaba)', 330::numeric, NULL::numeric, NULL::text, 'from-[#f1e4d3] to-[#fffaf1]', NULL::text),
    (1, 'inaba-churu-adult-maguro-oyster-puree', 'ИНАБА INABA CIAO Churu Лакомство для кошек Пюре Тунец Магуро с устрицами', '4 шт по 14 г', 'Инаба (Inaba)', 330, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (2, 'inaba-churu-adult-katsuo-puree', 'ИНАБА INABA CIAO Churu Лакомство для кошек Пюре Тунец Кацуо', '4 шт по 14 г', 'Инаба (Inaba)', 330, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (3, 'inaba-churu-adult-maguro-puree', 'ИНАБА INABA CIAO Churu Лакомство для кошек Пюре Тунец Магуро', '4 шт по 14 г', 'Инаба (Inaba)', 330, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (4, 'inaba-toromi-chicken-maguro-scallop-cream-80', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе с тунцом Магуро и гребешком в сливочном бульоне', '80 г', 'Инаба (Inaba)', 186, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (5, 'inaba-toromi-chicken-maguro-scallop-flavor-80', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе с тунцом магуро со вкусом морского гребешка', '80 г', 'Инаба (Inaba)', 215, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (6, 'inaba-toromi-chicken-maguro-katsuobushi-80', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе с тунцом Магуро и кацуобуси', '80 г', 'Инаба (Inaba)', 215, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (7, 'inaba-toromi-chicken-maguro-surimi-80', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе и тунец Магуро с добавлением сурими', '80 г', 'Инаба (Inaba)', 215, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (8, 'inaba-toromi-chicken-katsuo-scallop-flavor-80', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе с тунцом Кацуо со вкусом морского гребешка', '80 г', 'Инаба (Inaba)', 215, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (9, 'inaba-toromi-chicken-maguro-squid-80', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе, тунец Магуро и кальмар', '80 г', 'Инаба (Inaba)', 215, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (10, 'sirius-sterilised-duck-cranberry-04', 'СИРИУС SIRIUS сухой корм для стерилизованных кошек Утка и клюква', '0.4 кг', 'Сириус (Sirius)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sterilised-duck-cranberry'),
    (11, 'sirius-sterilised-duck-cranberry-15', 'СИРИУС SIRIUS сухой корм для стерилизованных кошек Утка и клюква', '1.5 кг', 'Сириус (Sirius)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sterilised-duck-cranberry'),
    (12, 'sirius-sterilised-duck-cranberry-10', 'СИРИУС SIRIUS сухой корм для стерилизованных кошек Утка и клюква', '10 кг', 'Сириус (Sirius)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sterilised-duck-cranberry'),
    (13, 'sirius-meat-ration-04', 'СИРИУС SIRIUS сухой корм для взрослых кошек Мясной рацион', '0.4 кг', 'Сириус (Sirius)', 263, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-meat-ration'),
    (14, 'sirius-meat-ration-15', 'СИРИУС SIRIUS сухой корм для взрослых кошек Мясной рацион', '1.5 кг', 'Сириус (Sirius)', 325, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-meat-ration'),
    (15, 'sirius-salmon-rice-04', 'СИРИУС SIRIUS сухой корм для взрослых кошек Лосось и рис', '0.4 кг', 'Сириус (Sirius)', 282, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-salmon-rice'),
    (16, 'sirius-salmon-rice-15', 'СИРИУС SIRIUS сухой корм для взрослых кошек Лосось и рис', '1.5 кг', 'Сириус (Sirius)', 325, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-salmon-rice'),
    (17, 'sirius-sensitive-turkey-blueberry-04', 'СИРИУС SIRIUS сухой корм для взрослых кошек с чувствительным пищеварением Индейка с черникой', '0.4 кг', 'Сириус (Sirius)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sensitive-turkey-blueberry'),
    (18, 'sirius-sensitive-turkey-blueberry-15', 'СИРИУС SIRIUS сухой корм для взрослых кошек с чувствительным пищеварением Индейка с черникой', '1.5 кг', 'Сириус (Sirius)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sensitive-turkey-blueberry'),
    (19, 'sirius-kitten-turkey-04', 'СИРИУС SIRIUS сухой корм для котят с мясом Индейки', '0.4 кг', 'Сириус (Sirius)', 291, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-kitten-turkey'),
    (20, 'sirius-kitten-turkey-15', 'СИРИУС SIRIUS сухой корм для котят с мясом Индейки', '1.5 кг', 'Сириус (Sirius)', 349, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-kitten-turkey'),
    (21, 'sirius-sterilised-turkey-chicken-04', 'СИРИУС SIRIUS сухой корм для стерилизованных кошек Индейка и курица', '0.4 кг', 'Сириус (Sirius)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sterilised-turkey-chicken'),
    (22, 'sirius-sterilised-turkey-chicken-15', 'СИРИУС SIRIUS сухой корм для стерилизованных кошек Индейка и курица', '1.5 кг', 'Сириус (Sirius)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sterilised-turkey-chicken'),
    (23, 'sirius-sterilised-turkey-chicken-10', 'СИРИУС SIRIUS сухой корм для стерилизованных кошек Индейка и курица', '10 кг', 'Сириус (Sirius)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'sirius-sterilised-turkey-chicken'),
    (24, 'avz-elite-shampoo-deep-cleansing-270', 'АВЗ ELITE PROFESSIONAL Шампунь для собак и кошек для глубокой очистки шерсти', '270 мл', 'Агроветзащита (АВЗ)', 1017, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (25, 'avz-elite-balm-conditioner-moisturizing-270', 'АВЗ ELITE PROFESSIONAL Бальзам-кондиционер увлажняющий для собак и кошек', '270 мл', 'Агроветзащита (АВЗ)', 1017, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (26, 'avz-elite-shampoo-short-hair-cats-270', 'АВЗ ELITE PROFESSIONAL Шампунь для кошек короткошерстных пород', '270 мл', 'Агроветзащита (АВЗ)', 978, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (27, 'avz-elite-shampoo-white-coat-270', 'АВЗ ELITE PROFESSIONAL Шампунь для белой шерсти для собак и кошек', '270 мл', 'Агроветзащита (АВЗ)', 996, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (28, 'avz-elite-shampoo-moisturizing-270', 'АВЗ ELITE PROFESSIONAL Шампунь для собак и кошек увлажняющий', '270 мл', 'Агроветзащита (АВЗ)', 1017, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (29, 'avz-elite-shampoo-hairless-270', 'АВЗ ELITE PROFESSIONAL Шампунь для собак и кошек бесшерстных пород', '270 мл', 'Агроветзащита (АВЗ)', 978, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (30, 'avz-elite-shampoo-long-hair-cats-270', 'АВЗ ELITE PROFESSIONAL Шампунь для кошек длинношерстных пород', '270 мл', 'Агроветзащита (АВЗ)', 978, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (31, 'avz-elite-spray-conditioner-moisturizing-270', 'АВЗ ELITE PROFESSIONAL Спрей-кондиционер увлажняющий для собак и кошек', '270 мл', 'Агроветзащита (АВЗ)', 998, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (32, 'avz-elite-spray-conditioner-allantoin-270', 'АВЗ ELITE PROFESSIONAL Спрей-кондиционер с аллантоином для собак и кошек', '270 мл', 'Агроветзащита (АВЗ)', 905, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (33, 'nochnoy-okhotnik-sterilised-rabbit-415', 'НОЧНОЙ ОХОТНИК консервы для стерилизованных кошек с Кроликом', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (34, 'nochnoy-okhotnik-sterilised-turkey-415', 'НОЧНОЙ ОХОТНИК консервы для стерилизованных кошек с Индейкой', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (35, 'nochnoy-okhotnik-adult-chicken-liver-pate-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек паштет с Курицей и печенью', '415 г', 'Ночной охотник', 192, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (36, 'nochnoy-okhotnik-adult-veal-lamb-pate-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек паштет с Телятиной и ягненком', '415 г', 'Ночной охотник', 192, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (37, 'nochnoy-okhotnik-adult-rabbit-heart-pate-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек паштет с Кроликом и сердцем', '415 г', 'Ночной охотник', 192, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (38, 'nochnoy-okhotnik-adult-beef-pate-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек паштет с Говядиной', '415 г', 'Ночной охотник', 192, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;