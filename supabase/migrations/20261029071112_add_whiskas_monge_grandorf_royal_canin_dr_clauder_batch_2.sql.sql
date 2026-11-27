DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 2100;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'whiskas-adult-chicken-turkey-035', 'ВИСКАС сухой корм для взрослых кошек с Курицей и индейкой', '0.35 кг', 'Вискас (Whiskas)', NULL::numeric, NULL::numeric, 'Акция'::text, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-chicken-turkey'),
    (1, 'whiskas-adult-chicken-turkey-08', 'ВИСКАС сухой корм для взрослых кошек с Курицей и индейкой', '0.8 кг', 'Вискас (Whiskas)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-chicken-turkey'),
    (2, 'whiskas-adult-chicken-turkey-13', 'ВИСКАС сухой корм для взрослых кошек с Курицей и индейкой', '1.3 кг', 'Вискас (Whiskas)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-chicken-turkey'),
    (3, 'whiskas-adult-chicken-turkey-19', 'ВИСКАС сухой корм для взрослых кошек с Курицей и индейкой', '1.9 кг', 'Вискас (Whiskas)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-chicken-turkey'),
    (4, 'whiskas-adult-beef-035', 'ВИСКАС сухой корм для взрослых кошек с Говядиной', '0.35 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-beef'),
    (5, 'whiskas-adult-beef-08', 'ВИСКАС сухой корм для взрослых кошек с Говядиной', '0.8 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-beef'),
    (6, 'whiskas-adult-beef-13', 'ВИСКАС сухой корм для взрослых кошек с Говядиной', '1.3 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-beef'),
    (7, 'whiskas-adult-beef-19', 'ВИСКАС сухой корм для взрослых кошек с Говядиной', '1.9 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-adult-beef'),
    (8, 'monge-superpremium-sterilised-merluzzo-15', 'МОНЖ SUPERPREMIUM CAT Sterilised Monoprotein Merluzzo сухой корм для стерилизованных кошек с Треской', '1.5 кг', 'Монж (Monge)', 2549, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (9, 'monge-superpremium-sterilised-beef-15', 'МОНЖ SUPERPREMIUM CAT Sterilised Beef сухой корм для стерилизованных кошек с Говядиной', '1.5 кг', 'Монж (Monge)', 2147, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (10, 'grandorf-cat-sterilized-turkey-04', 'ГРАНДОРФ GRANDORF CAT STERILIZED сухой корм для стерилизованных кошек Индейка', '0.4 кг', 'Грандорф (Grandorf)', 897, NULL, 'Хит', 'from-[#f1e4d3] to-[#fffaf1]', 'grandorf-cat-sterilized-turkey'),
    (11, 'grandorf-cat-sterilized-turkey-2', 'ГРАНДОРФ GRANDORF CAT STERILIZED сухой корм для стерилизованных кошек Индейка', '2 кг', 'Грандорф (Grandorf)', 997, NULL, 'Хит', 'from-[#f1e4d3] to-[#fffaf1]', 'grandorf-cat-sterilized-turkey'),
    (12, 'royal-canin-indoor-appetite-control-04', 'ROYAL CANIN Indoor Appetite Control сухой корм для взрослых кошек склонных к перееданию, живущих в помещении', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-appetite-control'),
    (13, 'royal-canin-indoor-appetite-control-2', 'ROYAL CANIN Indoor Appetite Control сухой корм для взрослых кошек склонных к перееданию, живущих в помещении', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-appetite-control'),
    (14, 'royal-canin-indoor-long-hair-04', 'ROYAL CANIN Indoor Long Hair сухой корм для взрослых длинношерстных кошек, живущих в помещении', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-long-hair'),
    (15, 'royal-canin-indoor-long-hair-2', 'ROYAL CANIN Indoor Long Hair сухой корм для взрослых длинношерстных кошек, живущих в помещении', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-long-hair'),
    (16, 'royal-canin-digestive-care-04', 'ROYAL CANIN Digestive Care сухой корм для взрослых кошек с чувствительным пищеварением', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-digestive-care'),
    (17, 'royal-canin-digestive-care-2', 'ROYAL CANIN Digestive Care сухой корм для взрослых кошек с чувствительным пищеварением', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-digestive-care'),
    (18, 'royal-canin-digestive-care-10', 'ROYAL CANIN Digestive Care сухой корм для взрослых кошек с чувствительным пищеварением', '10 кг', 'Роял Канин (Royal Canin)', NULL, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-digestive-care'),
    (19, 'whiskas-sterilised-beef-pillows-035', 'ВИСКАС сухой корм для стерилизованных кошек с Говядиной и вкусными подушечками', '0.35 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-sterilised-beef-pillows'),
    (20, 'whiskas-sterilised-beef-pillows-13', 'ВИСКАС сухой корм для стерилизованных кошек с Говядиной и вкусными подушечками', '1.3 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-sterilised-beef-pillows'),
    (21, 'whiskas-kitten-turkey-carrot-035', 'ВИСКАС сухой корм для котят с Индейкой и морковью', '0.35 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-kitten-turkey-carrot'),
    (22, 'whiskas-kitten-turkey-carrot-19', 'ВИСКАС сухой корм для котят с Индейкой и морковью', '1.9 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-kitten-turkey-carrot'),
    (23, 'royal-canin-urinary-care-04', 'ROYAL CANIN Urinary Care сухой корм для взрослых кошек для профилактики мочекаменной болезни', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-urinary-care'),
    (24, 'royal-canin-urinary-care-2', 'ROYAL CANIN Urinary Care сухой корм для взрослых кошек для профилактики мочекаменной болезни', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-urinary-care'),
    (25, 'royal-canin-siberian-adult-04', 'ROYAL CANIN Siberian Adult сухой корм для взрослых кошек породы сибирская кошка', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-siberian-adult'),
    (26, 'royal-canin-siberian-adult-2', 'ROYAL CANIN Siberian Adult сухой корм для взрослых кошек породы сибирская кошка', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-siberian-adult'),
    (27, 'royal-canin-sphynx-adult-04', 'ROYAL CANIN Sphynx Adult сухой корм для взрослых кошек породы сфинкс', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, 'Хит', 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-sphynx-adult'),
    (28, 'royal-canin-sphynx-adult-2', 'ROYAL CANIN Sphynx Adult сухой корм для взрослых кошек породы сфинкс', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, 'Хит', 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-sphynx-adult'),
    (29, 'royal-canin-siamese-adult-04', 'ROYAL CANIN Siamese Adult сухой корм для взрослых кошек породы сиамская', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-siamese-adult'),
    (30, 'royal-canin-siamese-adult-2', 'ROYAL CANIN Siamese Adult сухой корм для взрослых кошек породы сиамская', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-siamese-adult'),
    (31, 'golden-line-beef-jelly-100', 'ЧЕТВЕРОНОГИЙ ГУРМАН Golden line консервы для взрослых кошек Говядина в желе', '100 г', 'Четвероногий Гурман', 214, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (32, 'royal-canin-indoor-7plus-04', 'ROYAL CANIN Indoor 7+ сухой корм для пожилых кошек, живущих в помещении', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-7plus'),
    (33, 'royal-canin-indoor-7plus-15', 'ROYAL CANIN Indoor 7+ сухой корм для пожилых кошек, живущих в помещении', '1.5 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-7plus'),
    (34, 'royal-canin-hair-skin-care-04', 'ROYAL CANIN Hair&Skin Care сухой корм для взрослых кошек для здоровья кожи и шерсти', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-hair-skin-care'),
    (35, 'royal-canin-hair-skin-care-2', 'ROYAL CANIN Hair&Skin Care сухой корм для взрослых кошек для здоровья кожи и шерсти', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-hair-skin-care'),
    (36, 'royal-canin-hair-skin-care-10', 'ROYAL CANIN Hair&Skin Care сухой корм для взрослых кошек для здоровья кожи и шерсти', '10 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-hair-skin-care'),
    (37, 'royal-canin-indoor-27-04', 'ROYAL CANIN Indoor 27 сухой корм для взрослых кошек, живущих в помещении', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-27'),
    (38, 'royal-canin-indoor-27-2', 'ROYAL CANIN Indoor 27 сухой корм для взрослых кошек, живущих в помещении', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-indoor-27'),
    (39, 'dr-clauder-sterilised-rabbit-liver-85', 'DR.CLAUDER’S пауч для стерилизованных кошек Кролик и печень в соусе', '85 г', 'Доктор Клаудер (Dr.Clauder''s)', 74, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (40, 'dr-clauder-adult-meat-turkey-85', 'DR.CLAUDER’S пауч для взрослых кошек Мясо и индейка в соусе', '85 г', 'Доктор Клаудер (Dr.Clauder''s)', 74, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (41, 'dr-clauder-adult-veal-turkey-85', 'DR.CLAUDER’S пауч для взрослых кошек Телятина и индейка в соусе', '85 г', 'Доктор Клаудер (Dr.Clauder''s)', 74, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (42, 'dr-clauder-sterilised-chicken-duck-jelly-85', 'DR.CLAUDER’S пауч для стерилизованных кошек Курица и утка в желе', '85 г', 'Доктор Клаудер (Dr.Clauder''s)', 74, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (43, 'dr-clauder-chicken-415', 'DR.CLAUDER’S консервы для взрослых кошек Курица', '415 г', 'Доктор Клаудер (Dr.Clauder''s)', 173, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (44, 'dr-clauder-salmon-tuna-415', 'DR.CLAUDER’S консервы для взрослых кошек Лосось и тунец', '415 г', 'Доктор Клаудер (Dr.Clauder''s)', 173, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (45, 'dr-clauder-heart-415', 'DR.CLAUDER’S консервы для взрослых кошек Сердце', '415 г', 'Доктор Клаудер (Dr.Clauder''s)', 173, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (46, 'dr-clauder-game-415', 'DR.CLAUDER’S консервы для взрослых кошек Дичь', '415 г', 'Доктор Клаудер (Dr.Clauder''s)', 173, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;