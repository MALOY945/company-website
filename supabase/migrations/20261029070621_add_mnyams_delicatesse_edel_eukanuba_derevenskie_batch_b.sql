DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1900;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'mnyams-delicatesse-starter-turkey-souffle-200', 'МНЯМС DELICATESSE Starter консервы для котят Паштет из индейки "Суфле по-английски"', '200 г', 'Мнямс', 189::numeric, NULL::numeric, 'Новинка'::text, 'from-[#f1e4d3] to-[#fffaf1]', NULL::text),
    (1, 'mnyams-delicatesse-kitten-veal-veg-pate-100', 'МНЯМС DELICATESSE консервы для котят Телятина с овощами "Паштет по-бельгийски"', '100 г', 'Мнямс', 108, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (2, 'mnyams-delicatesse-kitten-chicken-broccoli-pate-100', 'МНЯМС DELICATESSE консервы для котят Курица с брокколи "Паштет по-итальянски"', '100 г', 'Мнямс', 108, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (3, 'mnyams-delicatesse-adult-chicken-lingonberry-pate-100', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с брусникой "Паштет по-голландски"', '100 г', 'Мнямс', 108, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (4, 'mnyams-delicatesse-adult-turkey-pumpkin-pate-100', 'МНЯМС DELICATESSE консервы для взрослых кошек Индейка с тыквой "Паштет по-оксфордски"', '100 г', 'Мнямс', 108, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (5, 'mnyams-delicatesse-sterilised-beef-cranberry-pate-100', 'МНЯМС DELICATESSE консервы для стерилизованных кошек Говядина с клюквой "Паштет по-шведски"', '100 г', 'Мнямс', 108, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (6, 'mnyams-delicatesse-adult-tuna-mackerel-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Тунец с макрелью в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (7, 'mnyams-delicatesse-adult-tuna-chicken-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Тунец с курицей в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (8, 'mnyams-delicatesse-adult-tuna-shrimp-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Тунец с креветками в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (9, 'mnyams-delicatesse-adult-tuna-dorado-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Тунец с дорадо в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (10, 'mnyams-delicatesse-adult-tuna-anchovy-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Тунец с анчоусами в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (11, 'mnyams-delicatesse-adult-tuna-jelly-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Тунец в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (12, 'mnyams-delicatesse-adult-chicken-salmon-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с лососем в нежном желе', '70 г', 'Мнямс', 173, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (13, 'mnyams-delicatesse-adult-chicken-cheese-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с сыром в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (14, 'mnyams-delicatesse-adult-chicken-beef-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с говядиной в нежном желе', '70 г', 'Мнямс', 173, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (15, 'mnyams-delicatesse-adult-chicken-duck-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с уткой в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (16, 'mnyams-delicatesse-adult-chicken-shrimp-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с креветками в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (17, 'mnyams-delicatesse-adult-chicken-ham-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица с ветчиной в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (18, 'mnyams-delicatesse-adult-chicken-jelly-70', 'МНЯМС DELICATESSE консервы для взрослых кошек Курица в нежном желе', '70 г', 'Мнямс', 144, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (19, 'mnyams-kitten-chicken-jelly-70', 'МНЯМС консервы для котят Курица в нежном желе', '70 г', 'Мнямс', 169, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (20, 'edel-cat-chicken-duck-400', 'ЭДЕЛЬ КЭТ консервы для кошек Кусочки в соусе с Курицей и уткой', '400 г', 'Эдель Кэт (Edel Cat)', 234, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (21, 'edel-cat-turkey-liver-400', 'ЭДЕЛЬ КЭТ консервы для кошек Кусочки в соусе с Индейкой и печенью', '400 г', 'Эдель Кэт (Edel Cat)', 234, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (22, 'edel-cat-three-poultry-400', 'ЭДЕЛЬ КЭТ консервы для кошек Кусочки в соусе 3мя видами мяса птицы', '400 г', 'Эдель Кэт (Edel Cat)', 234, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (23, 'edel-cat-salmon-trout-400', 'ЭДЕЛЬ КЭТ консервы для кошек Кусочки в соусе с Лососем и форелью', '400 г', 'Эдель Кэт (Edel Cat)', 234, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (24, 'eukanuba-senior-chicken-pouch-85', 'ЭУКАНУБА пауч для пожилых кошек с Курицей в соусе', '85 г', 'Эукануба (Eukanuba)', 99, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (25, 'eukanuba-adult-salmon-pouch-85', 'ЭУКАНУБА пауч для взрослых кошек с Лососем в соусе', '85 г', 'Эукануба (Eukanuba)', 99, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (26, 'eukanuba-adult-rabbit-pouch-85', 'ЭУКАНУБА пауч для взрослых кошек с Кроликом в соусе', '85 г', 'Эукануба (Eukanuba)', 99, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (27, 'eukanuba-adult-beef-pouch-85', 'ЭУКАНУБА пауч для взрослых кошек с Говядиной в соусе', '85 г', 'Эукануба (Eukanuba)', 99, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (28, 'eukanuba-adult-chicken-pouch-85', 'ЭУКАНУБА пауч для взрослых кошек с Курицей в соусе', '85 г', 'Эукануба (Eukanuba)', 99, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (29, 'eukanuba-kitten-chicken-pouch-85', 'ЭУКАНУБА пауч для котят с Курицей', '85 г', 'Эукануба (Eukanuba)', 99, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (30, 'derevenskie-tuna-shrimp-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Тунец с креветкой в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (31, 'derevenskie-tuna-perch-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Тунец с окунем в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (32, 'derevenskie-tuna-salmon-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Тунец с лососем в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (33, 'derevenskie-fillet-tuna-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Филейный тунец в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (34, 'derevenskie-fillet-chicken-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Филейная курица в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (35, 'derevenskie-chicken-salmon-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Курица с лососем в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (36, 'derevenskie-chicken-duck-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Курица с уткой в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (37, 'derevenskie-chicken-shrimp-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для взрослых кошек Курица с креветкой в нежном желе', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (38, 'derevenskie-kitten-tuna-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для котят Отборный тунец', '70 г', 'Деревенские лакомства', 119, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (39, 'derevenskie-kitten-chicken-70', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Домашние обеды пауч для котят Отборный цыпленок', '70 г', 'Деревенские лакомства', 120, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;