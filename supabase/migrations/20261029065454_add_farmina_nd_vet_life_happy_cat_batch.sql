DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 1610;
BEGIN
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, sort_order)
  SELECT v_cat_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key, v_sort + n
  FROM (VALUES
    (0, 'farmina-nd-kitten-ocean-cod-03', 'ФАРМИНА N&D Cat Ocean Cod, Shrimp, Pumpkin and Cantaloupe Melon Kitten сухой беззерновой корм для котят Треска, креветка, тыква и дыня', '0.3 кг', 'Фармина (Farmina)', 1099, NULL::numeric, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'farmina-nd-kitten-ocean-cod'::text),
    (1, 'farmina-nd-kitten-ocean-cod-15', 'ФАРМИНА N&D Cat Ocean Cod, Shrimp, Pumpkin and Cantaloupe Melon Kitten сухой беззерновой корм для котят Треска, креветка, тыква и дыня', '1.5 кг', 'Фармина (Farmina)', 1099, NULL, 'Акция', 'from-[#f1e4d3] to-[#fffaf1]', 'farmina-nd-kitten-ocean-cod'),
    (2, 'farmina-vet-life-ultrahypo-04', 'ФАРМИНА Vet Life Cat UltraHypo сухой корм для взрослых кошек при пищевой аллергии и/или пищевой непереносимости', '0.4 кг', 'Фармина (Farmina)', 1408, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-ultrahypo'),
    (3, 'farmina-vet-life-ultrahypo-15', 'ФАРМИНА Vet Life Cat UltraHypo сухой корм для взрослых кошек при пищевой аллергии и/или пищевой непереносимости', '1.5 кг', 'Фармина (Farmina)', 1408, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-ultrahypo'),
    (4, 'farmina-vet-life-hepatic-04', 'ФАРМИНА Vet Life Cat Hepatic сухой корм для взрослых кошек при хронической печеночной недостаточности', '0.4 кг', 'Фармина (Farmina)', 1171, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-hepatic'),
    (5, 'farmina-vet-life-hepatic-2', 'ФАРМИНА Vet Life Cat Hepatic сухой корм для взрослых кошек при хронической печеночной недостаточности', '2 кг', 'Фармина (Farmina)', 1171, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-hepatic'),
    (6, 'farmina-vet-life-gastrointestinal-04', 'ФАРМИНА Vet Life Cat Gastrointestinal сухой корм для взрослых кошек с нарушениями пищеварения', '0.4 кг', 'Фармина (Farmina)', 1160, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-gastrointestinal'),
    (7, 'farmina-vet-life-gastrointestinal-2', 'ФАРМИНА Vet Life Cat Gastrointestinal сухой корм для взрослых кошек с нарушениями пищеварения', '2 кг', 'Фармина (Farmina)', 1160, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-gastrointestinal'),
    (8, 'farmina-vet-life-struvite-management-04', 'ФАРМИНА Vet Life Cat Struvite Management сухой корм для взрослых кошек для лечения и профилактики рецидивов струвитного уролитиаза и идиопатического цистита', '0.4 кг', 'Фармина (Farmina)', 1205, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-struvite-management'),
    (9, 'farmina-vet-life-struvite-management-2', 'ФАРМИНА Vet Life Cat Struvite Management сухой корм для взрослых кошек для лечения и профилактики рецидивов струвитного уролитиаза и идиопатического цистита', '2 кг', 'Фармина (Farmina)', 1205, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-struvite-management'),
    (10, 'farmina-vet-life-struvite-04', 'ФАРМИНА Vet Life Cat Struvite сухой корм для взрослых кошек для растворения уролитов струвитного типа', '0.4 кг', 'Фармина (Farmina)', 1160, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-struvite'),
    (11, 'farmina-vet-life-struvite-2', 'ФАРМИНА Vet Life Cat Struvite сухой корм для взрослых кошек для растворения уролитов струвитного типа', '2 кг', 'Фармина (Farmina)', 1160, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-struvite'),
    (12, 'farmina-vet-life-renal-04', 'ФАРМИНА Vet Life Cat Renal сухой корм для взрослых кошек для поддержания функции почек при почечной недостаточности', '0.4 кг', 'Фармина (Farmina)', 1205, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-renal'),
    (13, 'farmina-vet-life-renal-2', 'ФАРМИНА Vet Life Cat Renal сухой корм для взрослых кошек для поддержания функции почек при почечной недостаточности', '2 кг', 'Фармина (Farmina)', 1205, NULL, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 'farmina-vet-life-renal'),
    (14, 'happy-cat-kitten-veal-jelly-85', 'ХЭППИ КЭТ пауч для котят Телятина в желе', '85 г', 'Хэппи Кэт (Happy Cat)', 86, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (15, 'happy-cat-adult-chicken-liver-carrot-jelly-85', 'ХЭППИ КЭТ пауч для взрослых кошек Цыпленок и печень с морковью кусочки в желе', '85 г', 'Хэппи Кэт (Happy Cat)', 86, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL),
    (16, 'happy-cat-adult-beef-poultry-sauce-85', 'ХЭППИ КЭТ пауч для взрослых кошек Говядина и птица кусочки в соусе', '85 г', 'Хэппи Кэт (Happy Cat)', 86, NULL, NULL, 'from-[#f1e4d3] to-[#fffaf1]', NULL)
  ) AS v(n, slug, name, subtitle, manufacturer, price, old_price, badge, color, group_key);
END $$;