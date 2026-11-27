DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1820;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'klan-vet-renal-240', 'КЛАН CLAN Vet Renal диетические консервы для кошек для профилактики болезней почек', '240 г', 'Клан (Clan)', 193::numeric, NULL::numeric, 'Новинка'::text, 'from-[#e4f0dc] to-[#f7fbf2]', NULL::text),
    (1, 'klan-de-file-duck-taurine-100', 'КЛАН CLAN De File консервы для кошек с Уткой и таурином', '100 г', 'Клан (Clan)', 125, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (2, 'zilli-light-sterilized-salmon-sauce-85', 'ЗИЛЛИ ZILLII Light/Sterilized пауч для стерилизованных кошек Лосось в соусе', '85 г', 'Зилли (Zilli)', 91, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (3, 'zilli-light-sterilized-veal-sauce-85', 'ЗИЛЛИ ZILLII Light/Sterilized пауч для стерилизованных кошек Телятина в соусе', '85 г', 'Зилли (Zilli)', 91, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (4, 'zilli-light-sterilized-turkey-jelly-85', 'ЗИЛЛИ ZILLII Light/Sterilized пауч для стерилизованных кошек Индейка в желе', '85 г', 'Зилли (Zilli)', 91, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (5, 'zilli-adult-turkey-sauce-85', 'ЗИЛЛИ ZILLII Adult пауч для взрослых кошек Индейка в соусе', '85 г', 'Зилли (Zilli)', 91, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (6, 'zilli-adult-veal-turkey-sauce-85', 'ЗИЛЛИ ZILLII Adult пауч для взрослых кошек Телятина и индейка в соусе', '85 г', 'Зилли (Zilli)', 91, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (7, 'rodnye-korma-slavic-turkey-giblets-jelly-85', 'РОДНЫЕ КОРМА пауч для кошек Кусочки в желе по-славянски с индейкой и желудочками', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (8, 'rodnye-korma-taiga-beef-liver-sterilised-85', 'РОДНЫЕ КОРМА пауч для стерилизованных кошек Кусочки в желе по-таежному с говядиной и печенью', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (9, 'rodnye-korma-arkhangelsk-lamb-rumen-85', 'РОДНЫЕ КОРМА пауч для кошек Кусочки в желе по-архангельски с ягнёнком и рубцом', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (10, 'rodnye-korma-steppe-chicken-tongue-sterilised-85', 'РОДНЫЕ КОРМА пауч для стерилизованных кошек Кусочки в желе по-степному с Цыпленком и языком', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (11, 'rodnye-korma-tula-rabbit-hearts-85', 'РОДНЫЕ КОРМА пауч для кошек Кусочки в желе по-тульски с кроликом и сердечками', '85 г', 'Родные Корма', 34, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (12, 'best-dinner-vet-profi-urinary-chicken-85', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Urinary пауч для взрослых кошек для профилактики МКБ, кусочки в соусе Курица', '85 г', 'Бест Диннер (Best Dinner)', 119, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (13, 'best-dinner-vet-profi-renal-chicken-85', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Renal пауч для взрослых кошек для профилактики заболевания почек, кусочки в соусе Курица', '85 г', 'Бест Диннер (Best Dinner)', 119, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (14, 'best-dinner-vet-profi-renal-beef-85', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Renal пауч для взрослых кошек для профилактики заболевания почек, кусочки в соусе Говядина', '85 г', 'Бест Диннер (Best Dinner)', 119, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (15, 'best-dinner-vet-profi-gi-lamb-85', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Gastro Intestinal пауч для взрослых кошек с чувствительным пищеварением, кусочки в соусе Ягненок', '85 г', 'Бест Диннер (Best Dinner)', 119, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (16, 'best-dinner-vet-profi-gi-turkey-85', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Gastro Intestinal пауч для взрослых кошек с чувствительным пищеварением, кусочки в соусе с индейкой', '85 г', 'Бест Диннер (Best Dinner)', 119, NULL, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', NULL),
    (17, 'best-dinner-high-premium-chicken-jelly-85', 'БЕСТ ДИННЕР BEST DINNER High Premium пауч для кошек Курица в желе, мясные волокна', '85 г', 'Бест Диннер (Best Dinner)', 132, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (18, 'best-dinner-holistic-sterilised-chicken-cranberry-70', 'БЕСТ ДИННЕР BEST DINNER Holistic пауч для стерилизованных кошек Цыпленок с клюквой в соусе', '70 г', 'Бест Диннер (Best Dinner)', 229, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (19, 'best-dinner-holistic-sterilised-tuna-chicken-70', 'БЕСТ ДИННЕР BEST DINNER Holistic пауч для стерилизованных кошек Тунец с цыпленком в соусе', '70 г', 'Бест Диннер (Best Dinner)', 229, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (20, 'best-dinner-holistic-sterilised-tuna-seaweed-70', 'БЕСТ ДИННЕР BEST DINNER Holistic пауч для стерилизованных кошек Тунец с морскими водорослями в соусе', '70 г', 'Бест Диннер (Best Dinner)', 229, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (21, 'best-dinner-holistic-adult-tuna-salmon-70', 'БЕСТ ДИННЕР BEST DINNER Holistic пауч для взрослых кошек Тунец с лососем в соусе', '70 г', 'Бест Диннер (Best Dinner)', 182, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (22, 'best-dinner-holistic-adult-tuna-shrimp-70', 'БЕСТ ДИННЕР BEST DINNER Holistic пауч для взрослых кошек Тунец с креветками в соусе', '70 г', 'Бест Диннер (Best Dinner)', 182, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (23, 'best-dinner-holistic-adult-tuna-crab-70', 'БЕСТ ДИННЕР BEST DINNER Holistic пауч для взрослых кошек Тунец с крабом в соусе', '70 г', 'Бест Диннер (Best Dinner)', 182, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (24, 'best-dinner-kitten-adult-souffle-lamb-85', 'БЕСТ ДИННЕР BEST DINNER пауч для котят и кошек Суфле с Ягненком', '85 г', 'Бест Диннер (Best Dinner)', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (25, 'best-dinner-sterilised-souffle-turkey-85', 'БЕСТ ДИННЕР BEST DINNER пауч для стерилизованных кошек Суфле с Индейкой', '85 г', 'Бест Диннер (Best Dinner)', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (26, 'best-dinner-sterilised-souffle-veal-85', 'БЕСТ ДИННЕР BEST DINNER пауч для стерилизованных кошек Суфле с Телятиной', '85 г', 'Бест Диннер (Best Dinner)', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (27, 'best-dinner-kitten-adult-souffle-turkey-85', 'БЕСТ ДИННЕР BEST DINNER пауч для котят и кошек Суфле с Индейкой', '85 г', 'Бест Диннер (Best Dinner)', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (28, 'best-dinner-kitten-adult-souffle-veal-85', 'БЕСТ ДИННЕР BEST DINNER пауч для котят и кошек Суфле с Телятиной', '85 г', 'Бест Диннер (Best Dinner)', 78, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (29, 'monge-supreme-kitten-tuna-spinach-carrot-80', 'МОНЖ Supreme Kitten пауч для котят Тунец со шпинатом и мини-морковью', '80 г', 'Монж (Monge)', 187::numeric, NULL::numeric, 'Новинка'::text, 'from-[#f1e4d3] to-[#fffaf1]', NULL::text),
    (30, 'monge-supreme-kitten-tuna-quinoa-carrot-80', 'МОНЖ Supreme Kitten пауч для котят Тунец с киноа и мини-морковью', '80 г', 'Монж (Monge)', 187, NULL, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (31, 'monge-supreme-kitten-tuna-peas-carrot-80', 'МОНЖ Supreme Kitten пауч для котят Тунец с зелёным горошком и мини-морковью', '80 г', 'Монж (Monge)', 187, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (32, 'monge-supreme-adult-tuna-mussel-olive-80', 'МОНЖ Supreme Adult Cat пауч для взрослых кошек с тунцом, мидиями и оливками', '80 г', 'Монж (Monge)', 187, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;