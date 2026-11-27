DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1320;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'alphapet-menu-sterilized-poultry-035', 'АЛЬФАПЕТ Menu сухой корм для взрослых стерилизованных кошек и котов с Домашней птицей', '0,35 кг', 'Альфа Пет (Alpha Pet)', 220, NULL::numeric, 'Хит', 'from-[#f1e4d3] to-[#fffaf1]', 'alphapet-menu-sterilized-poultry'),
    (1, 'alphapet-menu-sterilized-poultry-15', 'АЛЬФАПЕТ Menu сухой корм для взрослых стерилизованных кошек и котов с Домашней птицей', '1,5 кг', 'Альфа Пет (Alpha Pet)', 220, NULL, 'Хит', 'from-[#f1e4d3] to-[#fffaf1]', 'alphapet-menu-sterilized-poultry'),
    (2, 'alphapet-menu-beef-035', 'АЛЬФАПЕТ Menu сухой корм для взрослых кошек и котов с Говядиной', '0,35 кг', 'Альфа Пет (Alpha Pet)', 220, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'alphapet-menu-beef'),
    (3, 'alphapet-menu-beef-15', 'АЛЬФАПЕТ Menu сухой корм для взрослых кошек и котов с Говядиной', '1,5 кг', 'Альфа Пет (Alpha Pet)', 220, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'alphapet-menu-beef'),
    (4, 'alphapet-menu-beef-10', 'АЛЬФАПЕТ Menu сухой корм для взрослых кошек и котов с Говядиной', '10 кг', 'Альфа Пет (Alpha Pet)', 220, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'alphapet-menu-beef'),
    (5, 'cliny-calcium-plus-toothpaste', 'КЛИНИ CLINY Зубная паста кальций+', '', 'Клини (Cliny)', 622, NULL, NULL, 'from-[#dce5e4] to-[#f6fbfa]', NULL),
    (6, 'homecat-vet-urine-collection-kit', 'ХОУМ КЭТ Vet Набор для сбора мочи у котов и кошек без консерванта', '', 'Хоум Кэт (Homecat)', 524, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (7, 'premier-adult-turkey-04', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо индейки', '0,4 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-turkey'),
    (8, 'premier-adult-turkey-2', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо индейки', '2 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-turkey'),
    (9, 'premier-adult-salmon-turkey-04', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо Лосося с индейкой', '0,4 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-salmon-turkey'),
    (10, 'premier-adult-salmon-turkey-2', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо Лосося с индейкой', '2 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-salmon-turkey'),
    (11, 'premier-adult-salmon-turkey-8', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо Лосося с индейкой', '8 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-salmon-turkey'),
    (12, 'premier-sterilised-salmon-turkey-04', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо Лосося с индейкой', '0,4 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-salmon-turkey'),
    (13, 'premier-sterilised-salmon-turkey-2', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо Лосося с индейкой', '2 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-salmon-turkey'),
    (14, 'premier-sterilised-lamb-turkey-04', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо Ягненка с индейкой', '0,4 кг', 'Премьер (Premier)', 649, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-lamb-turkey'),
    (15, 'premier-sterilised-lamb-turkey-2', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо Ягненка с индейкой', '2 кг', 'Премьер (Premier)', 649, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-lamb-turkey'),
    (16, 'premier-sterilised-lamb-turkey-8', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо Ягненка с индейкой', '8 кг', 'Премьер (Premier)', 649, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-lamb-turkey'),
    (17, 'premier-sterilised-turkey-04', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо индейки', '0,4 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-turkey'),
    (18, 'premier-sterilised-turkey-2', 'ПРЕМЬЕР PREMIER Sterilised сухой корм для взрослых кошек Свежее мясо индейки', '2 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-sterilised-turkey'),
    (19, 'premier-kitten-turkey-04', 'ПРЕМЬЕР PREMIER Kitten сухой корм для котят Свежее мясо индейки', '0,4 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-kitten-turkey'),
    (20, 'premier-kitten-turkey-2', 'ПРЕМЬЕР PREMIER Kitten сухой корм для котят Свежее мясо индейки', '2 кг', 'Премьер (Premier)', 698, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'premier-kitten-turkey'),
    (21, 'premier-adult-lamb-turkey-04', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо ягненка с индейкой', '0,4 кг', 'Премьер (Premier)', 698, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-lamb-turkey'),
    (22, 'premier-adult-lamb-turkey-2', 'ПРЕМЬЕР PREMIER Adult сухой корм для взрослых кошек Свежее мясо ягненка с индейкой', '2 кг', 'Премьер (Premier)', 698, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', 'premier-adult-lamb-turkey'),
    (23, 'inaba-churu-chicken-squid-4x14', 'ИНАБА INABA CIAO Churu Лакомство для кошек Пюре Куриное филе и кальмар', '4 шт × 14 г', 'Инаба (Inaba)', 330, NULL, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (24, 'inaba-churu-chicken-beef-4x14', 'ИНАБА INABA CIAO Churu Лакомство для кошек Пюре Куриное филе и говядина', '4 шт × 14 г', 'Инаба (Inaba)', 330, NULL, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (25, 'inaba-churu-bee-tuna-maguro-katsuo-3x10', 'ИНАБА INABA CIAO Churu Bee Лакомство для кошек Запеченные трубочки Тунец Магуро и запеченный тунец Кацуо', '3 шт × 10 г', 'Инаба (Inaba)', 276, NULL, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (26, 'inaba-churu-bee-chicken-katsuo-3x10', 'ИНАБА INABA CIAO Churu Bee Лакомство для кошек Запеченные трубочки Куриное филе и запеченный тунец Кацуо', '3 шт × 10 г', 'Инаба (Inaba)', 276, NULL, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (27, 'inaba-churu-bee-tuna-maguro-chicken-3x10', 'ИНАБА INABA CIAO Churu Bee Лакомство для кошек Запеченные трубочки Тунец Магуро и запеченное куриное филе', '3 шт × 10 г', 'Инаба (Inaba)', 276, NULL, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (28, 'inaba-churu-chicken-puree-4x14', 'ИНАБА INABA CIAO Churu Лакомство для кошек Пюре Куриное филе', '4 шт × 14 г', 'Инаба (Inaba)', 330, NULL, NULL, 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (29, 'inaba-churu-kitten-chicken-puree-4x14', 'ИНАБА INABA CIAO Churu Лакомство для котят Пюре Куриное филе', '4 шт × 14 г', 'Инаба (Inaba)', 330, NULL, NULL, 'from-[#ffe9ba] to-[#fff6dc]', NULL),
    (30, 'inaba-toromi-chicken-tuna-shirasu-80g', 'ИНАБА INABA CIAO Toromi Консервы для кошек Куриное филе, тунец Кацуо с мальками Ширасу', '80 г', 'Инаба (Inaba)', 215, NULL, 'Акция', 'from-[#ffe9ba] to-[#fff6dc]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;
