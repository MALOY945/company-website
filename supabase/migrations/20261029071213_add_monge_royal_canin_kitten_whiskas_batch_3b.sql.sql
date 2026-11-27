DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 2300;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'royal-canin-sphynx-kitten-04', 'ROYAL CANIN Sphynx Kitten сухой корм для котят породы сфинкс', '0.4 кг', 'Роял Канин (Royal Canin)', NULL::numeric, NULL::numeric, NULL::text, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-sphynx-kitten'),
    (1, 'royal-canin-sphynx-kitten-2', 'ROYAL CANIN Sphynx Kitten сухой корм для котят породы сфинкс', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-sphynx-kitten'),
    (2, 'royal-canin-kitten-sterilised-04', 'ROYAL CANIN Kitten Sterilised сухой корм для стерилизованных котят', '0.4 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-kitten-sterilised'),
    (3, 'royal-canin-kitten-sterilised-2', 'ROYAL CANIN Kitten Sterilised сухой корм для стерилизованных котят', '2 кг', 'Роял Канин (Royal Canin)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'royal-canin-kitten-sterilised'),
    (4, 'monge-kitten-monoprotein-trout-04', 'МОНЖ SUPERPREMIUM KITTEN Monoprotein Trout сухой корм для котят с Форелью', '0.4 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-monoprotein-trout'),
    (5, 'monge-kitten-monoprotein-trout-15', 'МОНЖ SUPERPREMIUM KITTEN Monoprotein Trout сухой корм для котят с Форелью', '1.5 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-monoprotein-trout'),
    (6, 'monge-kitten-monoprotein-duck-04', 'МОНЖ SUPERPREMIUM KITTEN Monoprotein Duck сухой корм для котят с Уткой', '0.4 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-monoprotein-duck'),
    (7, 'monge-kitten-monoprotein-duck-15', 'МОНЖ SUPERPREMIUM KITTEN Monoprotein Duck сухой корм для котят с Уткой', '1.5 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-monoprotein-duck'),
    (8, 'monge-kitten-monoprotein-beef-04', 'МОНЖ SUPERPREMIUM KITTEN Monoprotein Beef сухой корм для котят с Говядиной', '0.4 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-monoprotein-beef'),
    (9, 'monge-kitten-monoprotein-beef-15', 'МОНЖ SUPERPREMIUM KITTEN Monoprotein Beef сухой корм для котят с Говядиной', '1.5 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-monoprotein-beef'),
    (10, 'monge-kitten-chicken-04', 'МОНЖ SUPERPREMIUM KITTEN сухой корм для котят с Курицей', '0.4 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-chicken'),
    (11, 'monge-kitten-chicken-15', 'МОНЖ SUPERPREMIUM KITTEN сухой корм для котят с Курицей', '1.5 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-kitten-chicken'),
    (12, 'monge-monoprotein-sterilised-trout', 'МОНЖ SUPERPREMIUM CAT Monoprotein Sterilised Trout сухой корм для стерилизованных кошек с Форелью', '', 'Монж (Monge)', 2147, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (13, 'monge-sterilised-chicken-04', 'МОНЖ SUPERPREMIUM CAT Sterilised сухой корм для стерилизованных кошек с Курицей', '0.4 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-sterilised-chicken'),
    (14, 'monge-sterilised-chicken-15', 'МОНЖ SUPERPREMIUM CAT Sterilised сухой корм для стерилизованных кошек с Курицей', '1.5 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-sterilised-chicken'),
    (15, 'monge-sterilised-chicken-10', 'МОНЖ SUPERPREMIUM CAT Sterilised сухой корм для стерилизованных кошек с Курицей', '10 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-sterilised-chicken'),
    (16, 'monge-monoprotein-sterilised-duck-15', 'МОНЖ SUPERPREMIUM CAT Monoprotein Sterilised Duck сухой корм для стерилизованных кошек с Уткой', '1.5 кг', 'Монж (Monge)', 2147, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (17, 'monge-adult-salmon', 'МОНЖ SUPERPREMIUM CAT Adult сухой корм для взрослых кошек с Лососем', '', 'Монж (Monge)', 2025, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (18, 'monge-hairball-chicken', 'МОНЖ SUPERPREMIUM CAT Hairball сухой корм для взрослых кошек для выведения комков шерсти с Курицей', '', 'Монж (Monge)', 1997, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (19, 'monge-urinary-chicken-04', 'МОНЖ SUPERPREMIUM CAT Urinary сухой корм для взрослых кошек с Курицей', '0.4 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-urinary-chicken'),
    (20, 'monge-urinary-chicken-15', 'МОНЖ SUPERPREMIUM CAT Urinary сухой корм для взрослых кошек с Курицей', '1.5 кг', 'Монж (Monge)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'monge-urinary-chicken'),
    (21, 'monge-indoor-chicken', 'МОНЖ SUPERPREMIUM CAT Indoor сухой корм для взрослых кошек, живущих в помещении, с Курицей', '', 'Монж (Monge)', 2080, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (22, 'whiskas-sterilised-chicken-pillows-035', 'ВИСКАС сухой корм для стерилизованных кошек с Курицей и вкусными подушечками', '0.35 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-sterilised-chicken-pillows'),
    (23, 'whiskas-sterilised-chicken-pillows-08', 'ВИСКАС сухой корм для стерилизованных кошек с Курицей и вкусными подушечками', '0.8 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-sterilised-chicken-pillows'),
    (24, 'whiskas-sterilised-chicken-pillows-13', 'ВИСКАС сухой корм для стерилизованных кошек с Курицей и вкусными подушечками', '1.3 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-sterilised-chicken-pillows'),
    (25, 'whiskas-sterilised-chicken-pillows-19', 'ВИСКАС сухой корм для стерилизованных кошек с Курицей и вкусными подушечками', '1.9 кг', 'Вискас (Whiskas)', NULL, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', 'whiskas-sterilised-chicken-pillows')
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;