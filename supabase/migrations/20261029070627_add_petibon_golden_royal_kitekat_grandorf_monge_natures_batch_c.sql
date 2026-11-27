DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1940;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'chetveronogiy-petibon-veal-rabbit-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Petibon Smart консервы для взрослых кошек Нежный паштет с Телятиной и кроликом', '100 г', 'Четвероногий Гурман', 78::numeric, NULL::numeric, NULL::text, 'from-[#f1e4d3] to-[#fffaf1]', NULL::text),
    (1, 'chetveronogiy-petibon-chicken-veal-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Petibon Smart консервы для взрослых кошек Нежный паштет с Курицей и телятиной', '100 г', 'Четвероногий Гурман', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (2, 'chetveronogiy-petibon-turkey-duck-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Petibon Smart консервы для взрослых кошек Нежный паштет с Индейкой и уткой', '100 г', 'Четвероногий Гурман', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (3, 'chetveronogiy-petibon-turkey-rabbit-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Petibon Smart консервы для взрослых кошек Нежный паштет с Индейкой и кроликом', '100 г', 'Четвероногий Гурман', 78, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (4, 'chetveronogiy-golden-line-mousse-veal-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для кошек и котят мусс с Телятиной', '100 г', 'Четвероногий Гурман', 212, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (5, 'chetveronogiy-golden-line-mousse-chicken-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для кошек и котят мусс с Курицей', '100 г', 'Четвероногий Гурман', 221, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (6, 'chetveronogiy-golden-line-mousse-turkey-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для кошек и котят мусс с Индейкой', '100 г', 'Четвероногий Гурман', 221, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (7, 'chetveronogiy-golden-line-mousse-beef-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для кошек и котят мусс с Говядиной', '100 г', 'Четвероногий Гурман', 221, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (8, 'chetveronogiy-golden-line-adult-veal-jelly-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для взрослых кошек Телятина в желе', '100 г', 'Четвероногий Гурман', 214, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (9, 'chetveronogiy-golden-line-adult-chicken-jelly-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для взрослых кошек Курица в желе', '100 г', 'Четвероногий Гурман', 206, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (10, 'chetveronogiy-golden-line-adult-turkey-jelly-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для взрослых кошек Индейка в желе', '100 г', 'Четвероногий Гурман', 205, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (11, 'royal-canin-neutered-balance-pouch-85', 'Royal Canin Neutered Balance пауч для взрослых стерилизованных кошек, склонных к набору веса с момента стерилизации до 7 лет', '85 г', 'Роял Канин (Royal Canin)', 150, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (12, 'kitekat-lamb-jelly-85', 'КИТЕКАТ пауч для кошек Ягненок в желе', '85 г', 'Китекэт (Kitekat)', 26, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (13, 'kitekat-lamb-sauce-85', 'КИТЕКАТ пауч для кошек Ягненок в соусе', '85 г', 'Китекэт (Kitekat)', 27, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (14, 'kitekat-rabbit-jelly-85', 'КИТЕКАТ пауч для кошек Кролик в желе', '85 г', 'Китекэт (Kitekat)', 26, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (15, 'kitekat-beef-sauce-85', 'КИТЕКАТ пауч для кошек Говядина соус', '85 г', 'Китекэт (Kitekat)', 27, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (16, 'kitekat-beef-jelly-85', 'КИТЕКАТ пауч для кошек Говядина желе', '85 г', 'Китекэт (Kitekat)', 27, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (17, 'kitekat-chicken-sauce-85', 'КИТЕКАТ пауч для кошек Курица соус', '85 г', 'Китекэт (Kitekat)', 27, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (18, 'kitekat-fish-sauce-85', 'КИТЕКАТ пауч для кошек Рыба в соусе', '85 г', 'Китекэт (Kitekat)', 27, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (19, 'kitekat-chicken-jelly-85', 'КИТЕКАТ пауч для кошек Курица в желе', '85 г', 'Китекэт (Kitekat)', 27, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (20, 'kitekat-rabbit-sauce-85', 'КИТЕКАТ пауч для кошек Кролик в соусе', '85 г', 'Китекэт (Kitekat)', 26, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (21, 'grandorf-chicken-breast-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Куриная грудка', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (22, 'grandorf-chicken-breast-shrimp-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Куриная грудка с креветками', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (23, 'grandorf-chicken-breast-salmon-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Куриная грудка с лососем', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (24, 'grandorf-chicken-breast-crab-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Куриная грудка с мясом краба', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (25, 'grandorf-chicken-breast-sea-bass-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Куриная грудка с сибасом', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (26, 'grandorf-chicken-breast-duck-fillet-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Куриная грудка с утиным филе', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (27, 'grandorf-tuna-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Тунец', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (28, 'grandorf-tuna-shrimp-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Тунец с креветками', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (29, 'grandorf-tuna-chicken-breast-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Тунец с куриной грудкой', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (30, 'grandorf-tuna-crab-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Тунец с мясом краба', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (31, 'grandorf-tuna-mussel-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Тунец с мидиями', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (32, 'grandorf-tuna-salmon-70', 'ГРАНДОРФ GRANDORF Консервы для кошек Тунец с лососем', '70 г', 'Грандорф (Grandorf)', 210, 221, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (33, 'monge-grill-vitello-sterilised-85', 'МОНЖ GRILL CAT пауч Vitello Sterilised для стерилизованных кошек Итальянская телятина', '85 г', 'Монж (Monge)', 123, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (34, 'monge-grill-agnello-adult-85', 'МОНЖ GRILL CAT пауч Agnello Adult для взрослых кошек Новозеландский ягненок', '85 г', 'Монж (Monge)', 123, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (35, 'monge-natural-tonno-pacifico-salmone-80', 'МОНЖ NATURAL CAT консервы TONNO del PACIFICO con SALMONE для взрослых кошек с тунцом и лососем', '80 г', 'Монж (Monge)', 225, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (36, 'monge-natural-tonno-pacifico-pollo-80', 'МОНЖ NATURAL CAT консервы TONNO del PACIFICO con POLLO для взрослых кошек с тунцом и курицей', '80 г', 'Монж (Monge)', 225, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (37, 'monge-natural-tonno-atlantico-80', 'МОНЖ NATURAL CAT консервы TONNO dell’ATLANTICO для взрослых кошек с атлантическим тунцом', '80 г', 'Монж (Monge)', 225, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (38, 'natures-table-salmon-sauce-85', 'NATURE’S TABLE пауч для взрослых кошек Лосось в соусе', '85 г', 'Натур Тэйбл (Natures Table)', 48, 69, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (39, 'natures-table-turkey-sauce-85', 'NATURE’S TABLE пауч для взрослых кошек Индейка в соусе', '85 г', 'Натур Тэйбл (Natures Table)', 48, 69, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;