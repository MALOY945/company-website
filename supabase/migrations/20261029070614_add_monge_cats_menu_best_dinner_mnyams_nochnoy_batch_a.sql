DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1860;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'monge-supreme-adult-tuna-peas-carrot-80', 'МОНЖ Supreme Adult Cat пауч для взрослых кошек с тунцом, зелёным горошком и мини-морковью', '80 г', 'Монж (Monge)', 187::numeric, NULL::numeric, NULL::text, 'from-[#f1e4d3] to-[#fffaf1]', NULL::text),
    (1, 'cats-menu-kitten-veal-sauce-85', 'КЭТС МЕНЮ пауч для котят с Телятиной в соусе', '85 г', 'Кэтс Меню (Cats Menu)', 32, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (2, 'cats-menu-sterilised-chicken-sauce-85', 'КЭТС МЕНЮ пауч для стерилизованных кошек с Курочкой в соусе', '85 г', 'Кэтс Меню (Cats Menu)', 35, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (3, 'cats-menu-sterilised-turkey-sauce-85', 'КЭТС МЕНЮ пауч для стерилизованных кошек с Индейкой в соусе', '85 г', 'Кэтс Меню (Cats Menu)', 35, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (4, 'cats-menu-sterilised-rabbit-sauce-85', 'КЭТС МЕНЮ пауч для стерилизованных кошек с Кроликом в соусе', '85 г', 'Кэтс Меню (Cats Menu)', 35, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (5, 'cats-menu-adult-lamb-mkb-sauce-85', 'КЭТС МЕНЮ пауч для взрослых кошек Ягненок в соусе (Профилактика МКБ)', '85 г', 'Кэтс Меню (Cats Menu)', 35, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (6, 'cats-menu-adult-beef-mkb-sauce-85', 'КЭТС МЕНЮ пауч для взрослых кошек Говядина в соусе (Профилактика МКБ)', '85 г', 'Кэтс Меню (Cats Menu)', 35, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (7, 'best-dinner-mousse-veal-85', 'БЕСТ ДИННЕР BEST DINNER пауч для котят и взрослых кошек Мусс сливочный «Телятина»', '85 г', 'Бест Диннер (Best Dinner)', 126, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (8, 'best-dinner-mousse-turkey-85', 'БЕСТ ДИННЕР BEST DINNER пауч для котят и взрослых кошек Мусс сливочный «Индейка»', '85 г', 'Бест Диннер (Best Dinner)', 126, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (9, 'best-dinner-mousse-chicken-carrot-85', 'БЕСТ ДИННЕР BEST DINNER пауч для котят и взрослых кошек Мусс сливочный «Курочка с морковью»', '85 г', 'Бест Диннер (Best Dinner)', 126, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (10, 'best-dinner-sterilised-mousse-lamb-cranberry-85', 'БЕСТ ДИННЕР BEST DINNER пауч для стерилизованных кошек Мусс сливочный «Ягненок с клюквой»', '85 г', 'Бест Диннер (Best Dinner)', 126, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (11, 'best-dinner-sterilised-mousse-turkey-cranberry-85', 'БЕСТ ДИННЕР BEST DINNER пауч для стерилизованных кошек Мусс сливочный «Индейка с клюквой»', '85 г', 'Бест Диннер (Best Dinner)', 126, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (12, 'rodnye-korma-rabbit-lipetsk-pouch-85', 'РОДНЫЕ КОРМА пауч для кошек Кролик Кусочки в соусе по-липецки', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (13, 'rodnye-korma-rabbit-lipetsk-can-410', 'РОДНЫЕ КОРМА консервы для кошек Кролик Кусочки в соусе по-липецки', '410 г', 'Родные Корма', 143, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (14, 'rodnye-korma-lamb-krymsk-pouch-85', 'РОДНЫЕ КОРМА пауч для кошек Ягненок Кусочки в соусе по-крымски', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (15, 'rodnye-korma-lamb-krymsk-can-410', 'РОДНЫЕ КОРМА консервы для кошек Ягненок Кусочки в соусе по-крымски', '410 г', 'Родные Корма', 143, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (16, 'rodnye-korma-turkey-yelets-can-410', 'РОДНЫЕ КОРМА консервы для кошек Индейка Кусочки в соусе по-елецки', '410 г', 'Родные Корма', 143, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (17, 'rodnye-korma-beef-carrot-leningrad-can-410', 'РОДНЫЕ КОРМА консервы для кошек Говядина и морковка Кусочки в соусе по-ленинградски', '410 г', 'Родные Корма', 143, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (18, 'mnyams-fedor-duck-jelly-85', 'МНЯМС пауч для кошек Ферма кота Фёдора сочные кусочки в желе с уткой', '85 г', 'Мнямс', 53, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (19, 'mnyams-fedor-chicken-85', 'МНЯМС пауч для взрослых кошек Ферма кота Фёдора Сочные кусочки с курицей', '85 г', 'Мнямс', 53, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (20, 'mnyams-fedor-rabbit-85', 'МНЯМС пауч для взрослых кошек Ферма кота Фёдора Сочные кусочки с кроликом', '85 г', 'Мнямс', 53, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (21, 'mnyams-fedor-turkey-85', 'МНЯМС пауч для взрослых кошек Ферма кота Фёдора Сочные кусочки с индейкой', '85 г', 'Мнямс', 53, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (22, 'nochnoy-okhotnik-adult-chicken-liver-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Курица и печень - мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (23, 'nochnoy-okhotnik-adult-lamb-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Ягненок - мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (24, 'nochnoy-okhotnik-adult-lamb-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Ягненок - мясные кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (25, 'nochnoy-okhotnik-adult-beef-liver-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Говядина и печень - мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (26, 'nochnoy-okhotnik-adult-beef-liver-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Говядина и печень - мясные кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (27, 'nochnoy-okhotnik-adult-seafood-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Морской коктейль - кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (28, 'nochnoy-okhotnik-adult-veal-turkey-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Телятина и индейка - Мясные кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (29, 'nochnoy-okhotnik-adult-veal-turkey-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Телятина и индейка - Мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (30, 'nochnoy-okhotnik-adult-rabbit-heart-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Кролик и сердце - мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (31, 'nochnoy-okhotnik-adult-rabbit-heart-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Кролик и сердце - мясные кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (32, 'nochnoy-okhotnik-adult-mixed-meat-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Мясное ассорти - кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (33, 'nochnoy-okhotnik-adult-mixed-meat-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Мясное ассорти - кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (34, 'nochnoy-okhotnik-adult-chicken-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Курица - мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (35, 'nochnoy-okhotnik-adult-chicken-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Курица - мясные кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (36, 'nochnoy-okhotnik-adult-beef-sauce-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Говядина - мясные кусочки в соусе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (37, 'nochnoy-okhotnik-adult-beef-jelly-415', 'НОЧНОЙ ОХОТНИК консервы для взрослых кошек Говядина - мясные кусочки в желе', '415 г', 'Ночной охотник', 210, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (38, 'mnyams-delicatesse-kitten-tuna-souffle-70', 'МНЯМС DELICATESSE консервы для котят суфле из Тунца', '70 г', 'Мнямс', 144, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (39, 'mnyams-delicatesse-lamb-carrot-pate-100', 'МНЯМС DELICATESSE консервы для кошек Ягненок с морковью "Паштет по-валлийски"', '100 г', 'Мнямс', 108, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;