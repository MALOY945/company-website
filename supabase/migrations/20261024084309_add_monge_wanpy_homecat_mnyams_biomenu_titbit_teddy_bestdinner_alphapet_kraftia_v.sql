-- Batch: Monge jelly, Wanpy pouches/cans, Homecat litter, Home Pet bowls, scratchers, Mnyams pouches, Bergamno litter, BioMenu cans, Titbit treats, Teddy Pets wipes, Best Dinner cans/pates, Alphapet dry, Vita Pro paste, PetStar toy, Advantage drops, Kraftia Harmona dry, Veda odor remover, Karni vet dry, Home Pet wipes, Homecat toys, Best Dinner vet line, Schastlivye Lapki litter, Sheba pouches, Vernyy Drug wash bag, Veda vitamins, Hunter bowl, Darell scoop, Codos grinder, Savic litter box, Petpark toys, Furminator brush, Enroxil antibiotic, Astrafarm calming, Landor cans, Sirius pouches, Derevenskie Lakomstva dry, 8in1 shedder, Monge Gift sticks, Triol toys

DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 762;
BEGIN
  -- МОНЖ jelly Adult cat консервы
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'monge-jelly-tuna-80g', 'МОНЖ jelly Adult cat консервы для взрослых кошек с желтоперым тунцом', '80 г', 'Монж (Monge)', 199, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+0, 'monge-jelly-tuna'),
    (v_cat_id, 'monge-jelly-tuna-surimi-80g', 'МОНЖ jelly Adult cat консервы для взрослых кошек с желтоперым тунцом и сурими', '80 г', 'Монж (Monge)', 199, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+1, 'monge-jelly-tuna-surimi');

  -- ВАНПИ WANPY паучи 85г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'wanpy-pouch-chicken-crab-85g', 'ВАНПИ WANPY пауч для кошек курица с крабом', '85 г', 'Ванпи (Wanpy)', 122, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+2, 'wanpy-pouch-chicken-crab'),
    (v_cat_id, 'wanpy-pouch-chicken-scallop-85g', 'ВАНПИ WANPY пауч для кошек курица с гребешком', '85 г', 'Ванпи (Wanpy)', 122, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+3, 'wanpy-pouch-chicken-scallop'),
    (v_cat_id, 'wanpy-pouch-chicken-shrimp-85g', 'ВАНПИ WANPY пауч для кошек курица с креветкой', '85 г', 'Ванпи (Wanpy)', 122, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+4, 'wanpy-pouch-chicken-shrimp'),
    (v_cat_id, 'wanpy-pouch-chicken-cod-85g', 'ВАНПИ WANPY пауч для кошек курица с треской', '85 г', 'Ванпи (Wanpy)', 122, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+5, 'wanpy-pouch-chicken-cod');

  -- ВАНПИ WANPY консервы 95г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'wanpy-can-chicken-cod-95g', 'ВАНПИ WANPY консервы для кошек курица с треской', '95 г', 'Ванпи (Wanpy)', 133, NULL, 'from-[#fff5df] to-[#fffaef]', v_sort+6, 'wanpy-can-chicken-cod'),
    (v_cat_id, 'wanpy-can-chicken-tuna-95g', 'ВАНПИ WANPY консервы для кошек курица с тунцом', '95 г', 'Ванпи (Wanpy)', 133, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+7, 'wanpy-can-chicken-tuna'),
    (v_cat_id, 'wanpy-can-chicken-salmon-95g', 'ВАНПИ WANPY консервы для кошек курица с лососем', '95 г', 'Ванпи (Wanpy)', 133, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+8, 'wanpy-can-chicken-salmon'),
    (v_cat_id, 'wanpy-can-chicken-crab-95g', 'ВАНПИ WANPY консервы для кошек курица с крабом', '95 г', 'Ванпи (Wanpy)', 133, 'Новинка', 'from-[#fff5df] to-[#fffaef]', v_sort+9, 'wanpy-can-chicken-crab'),
    (v_cat_id, 'wanpy-can-chicken-scallop-95g', 'ВАНПИ WANPY консервы для кошек курица с гребешком', '95 г', 'Ванпи (Wanpy)', 133, 'Акция', 'from-[#fff5df] to-[#fffaef]', v_sort+10, 'wanpy-can-chicken-scallop');

  -- ХОУМ КЭТ ЭКОЛАЙН древесный наполнитель (варианты 6/12/18 л)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'homecat-ecoline-pellets-6l', 'ХОУМ КЭТ ЭКОЛАЙН древесный комкующийся в гранулах наполнитель для кошачьих туалетов', '6 л', 'Хоум Кэт (Homecat)', 697, 'Акция', 'from-[#eef8e9] to-[#f4fce9]', v_sort+11, 'homecat-ecoline-pellets'),
    (v_cat_id, 'homecat-ecoline-pellets-12l', 'ХОУМ КЭТ ЭКОЛАЙН древесный комкующийся в гранулах наполнитель для кошачьих туалетов', '12 л', 'Хоум Кэт (Homecat)', 697, 'Акция', 'from-[#eef8e9] to-[#f4fce9]', v_sort+12, 'homecat-ecoline-pellets'),
    (v_cat_id, 'homecat-ecoline-pellets-18l', 'ХОУМ КЭТ ЭКОЛАЙН древесный комкующийся в гранулах наполнитель для кошачьих туалетов', '18 л', 'Хоум Кэт (Homecat)', 697, 'Акция', 'from-[#eef8e9] to-[#f4fce9]', v_sort+13, 'homecat-ecoline-pellets');

  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'homecat-ecoline-6l', 'ХОУМ КЭТ ЭКОЛАЙН древесный комкующийся наполнитель для кошачьих туалетов', '6 л', 'Хоум Кэт (Homecat)', 571, NULL, 'from-[#eef8e9] to-[#f4fce9]', v_sort+14, 'homecat-ecoline'),
    (v_cat_id, 'homecat-ecoline-12l', 'ХОУМ КЭТ ЭКОЛАЙН древесный комкующийся наполнитель для кошачьих туалетов', '12 л', 'Хоум Кэт (Homecat)', 571, NULL, 'from-[#eef8e9] to-[#f4fce9]', v_sort+15, 'homecat-ecoline'),
    (v_cat_id, 'homecat-ecoline-18l', 'ХОУМ КЭТ ЭКОЛАЙН древесный комкующийся наполнитель для кошачьих туалетов', '18 л', 'Хоум Кэт (Homecat)', 571, NULL, 'from-[#eef8e9] to-[#f4fce9]', v_sort+16, 'homecat-ecoline');

  -- ХОУМ ПЭТ миски
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'homepet-bowl-premium-silicone-025l', 'ХОУМ ПЭТ Premium Миска металлическая на красной силиконовой подставке', '0,25 л', 'Хоум Пэт (Home Pet)', 227, 'from-[#f0e0ca] to-[#fff8ed]', v_sort+17),
    (v_cat_id, 'homepet-bowl-standard-paws-025l', 'ХОУМ ПЭТ Миска Standard Лапки металлическая', '0,25 л', 'Хоум Пэт (Home Pet)', 138, 'from-[#f0e0ca] to-[#fff8ed]', v_sort+18);

  -- ХОУМ КЭТ когтеточка
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'homecat-scratcher-corner-mint-58x21', 'ХОУМ КЭТ когтеточка с кошачьей мятой угловая малая', '58×21 см', 'Хоум Кэт (Homecat)', 580, 'from-[#eef8e9] to-[#f4fce9]', v_sort+19);

  -- МНЯМС паучи 85г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'mnyams-pouch-turkey-hairball-85g', 'МНЯМС пауч для кошек выведение шерсти с индейкой кусочки в соусе', '85 г', 'Мнямс', 69, NULL, 'from-[#f5e5be] to-[#fff9e7]', v_sort+20, 'mnyams-pouch-hairball'),
    (v_cat_id, 'mnyams-pouch-large-beef-85g', 'МНЯМС пауч для кошек крупных пород с говядиной кусочки в соусе', '85 г', 'Мнямс', 69, 'Новинка', 'from-[#f5e5be] to-[#fff9e7]', v_sort+21, 'mnyams-pouch-large'),
    (v_cat_id, 'mnyams-pouch-lamb-digest-85g', 'МНЯМС пауч для кошек комфортное пищеварение с ягненком кусочки в соусе', '85 г', 'Мнямс', 69, NULL, 'from-[#f5e5be] to-[#fff9e7]', v_sort+22, 'mnyams-pouch-digest'),
    (v_cat_id, 'mnyams-pouch-veal-active-85g', 'МНЯМС пауч для активных кошек с телятиной кусочки в соусе', '85 г', 'Мнямс', 69, NULL, 'from-[#f5e5be] to-[#fff9e7]', v_sort+23, 'mnyams-pouch-active'),
    (v_cat_id, 'mnyams-pouch-trout-beauty-85g', 'МНЯМС пауч для кошек для красивой шерсти с форелью кусочки в соусе', '85 г', 'Мнямс', 69, NULL, 'from-[#f5e5be] to-[#fff9e7]', v_sort+24, 'mnyams-pouch-beauty'),
    (v_cat_id, 'mnyams-pouch-salmon-steril-85g', 'МНЯМС пауч для стерилизованных кошек с лососем кусочки в соусе', '85 г', 'Мнямс', 69, NULL, 'from-[#f5e5be] to-[#fff9e7]', v_sort+25, 'mnyams-pouch-steril-salmon'),
    (v_cat_id, 'mnyams-pouch-rabbit-steril-85g', 'МНЯМС пауч для стерилизованных кошек с кроликом кусочки в соусе', '85 г', 'Мнямс', 69, NULL, 'from-[#f5e5be] to-[#fff9e7]', v_sort+26, 'mnyams-pouch-steril-rabbit');

  -- Bergamno туалет
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'bergamno-romeo-closed-litter-57x39x41', 'Bergamno туалет ROMEO закрытый с угольным фильтром', '57×39×41 см', 'Bergamno', 2810, 'from-[#dce5e4] to-[#f6fbfa]', v_sort+27);

  -- БиоМеню BioMenu консервы 100г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'biomenu-veal-souffle-100g', 'БиоМеню BioMenu Консервы для кошек телятина суфле', '100 г', 'БиоМеню BioMenu', 87, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+28, 'biomenu-souffle'),
    (v_cat_id, 'biomenu-turkey-souffle-100g', 'БиоМеню BioMenu Консервы для кошек индейка суфле', '100 г', 'БиоМеню BioMenu', 87, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+29, 'biomenu-souffle'),
    (v_cat_id, 'biomenu-lamb-souffle-100g', 'БиоМеню BioMenu Консервы для кошек ягненок суфле', '100 г', 'БиоМеню BioMenu', 87, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+30, 'biomenu-souffle'),
    (v_cat_id, 'biomenu-mix-souffle-100g', 'БиоМеню BioMenu Консервы для кошек мясное ассорти суфле', '100 г', 'БиоМеню BioMenu', 87, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+31, 'biomenu-souffle');

  -- ТИТБИТ колбаски и крем-суп
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'titbit-sausage-lamb-turkey-15g', 'ТИТБИТ Колбаски для кошек Двойное удовольствие с ягненком и индейкой', '15 г', 'Тит Бит (Tit Bit)', 104, 'from-[#f5e5be] to-[#fff9e7]', v_sort+32, 'titbit-sausage-lamb-turkey'),
    (v_cat_id, 'titbit-sausage-veal-liver-15g', 'ТИТБИТ Колбаски для кошек Двойное удовольствие с телятиной и печенью', '15 г', 'Тит Бит (Tit Bit)', 104, 'from-[#f5e5be] to-[#fff9e7]', v_sort+33, 'titbit-sausage-veal-liver'),
    (v_cat_id, 'titbit-sausage-salmon-trout-15g', 'ТИТБИТ Колбаски для кошек Двойное удовольствие с лососем и форелью', '15 г', 'Тит Бит (Tit Bit)', 104, 'from-[#f5e5be] to-[#fff9e7]', v_sort+34, 'titbit-sausage-salmon-trout'),
    (v_cat_id, 'titbit-sausage-chicken-liver-45g', 'ТИТБИТ Колбаски для кошек Двойное удовольствие с цыпленком и печенью', '45 г', 'Тит Бит (Tit Bit)', 88, 'from-[#f5e5be] to-[#fff9e7]', v_sort+35, 'titbit-sausage-chicken-liver'),
    (v_cat_id, 'titbit-cream-soup-turkey-4x10g', 'ТИТБИТ Крем-суп для кошек с кусочками индейки', '4 шт × 10 г', 'Тит Бит (Tit Bit)', 112, 'from-[#f5e5be] to-[#fff9e7]', v_sort+36, 'titbit-cream-soup-turkey'),
    (v_cat_id, 'titbit-cream-soup-rabbit-4x10g', 'ТИТБИТ Крем-суп для кошек с кусочками кролика', '4 шт × 10 г', 'Тит Бит (Tit Bit)', 112, 'from-[#f5e5be] to-[#fff9e7]', v_sort+37, 'titbit-cream-soup-rabbit'),
    (v_cat_id, 'titbit-cream-soup-salmon-4x10g', 'ТИТБИТ Крем-суп для кошек с кусочками лосося', '4 шт × 10 г', 'Тит Бит (Tit Bit)', 112, 'from-[#f5e5be] to-[#fff9e7]', v_sort+38, 'titbit-cream-soup-salmon'),
    (v_cat_id, 'titbit-cream-soup-veal-4x10g', 'ТИТБИТ Крем-суп для кошек с кусочками телятины', '4 шт × 10 г', 'Тит Бит (Tit Bit)', 112, 'from-[#f5e5be] to-[#fff9e7]', v_sort+39, 'titbit-cream-soup-veal');

  -- ТЕДДИ ПЕТС влажные салфетки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'teddy-pets-wipes-fur-shea-60', 'ТЕДДИ ПЕТС Влажные салфетки для ухода за шерстью и лапами с маслом Ши и витаминами', '60 шт', 'Тедди Петс (Teddy Pets)', 196, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+40),
    (v_cat_id, 'teddy-pets-wipes-eyes-ears-50', 'ТЕДДИ ПЕТС Влажные салфетки для ухода за глазами и ушами с экстрактом василька и витамином А', '50 шт', 'Тедди Петс (Teddy Pets)', 96, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+41);

  -- БЕСТ ДИННЕР консервы паштет 100г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'best-dinner-pate-turkey-100g', 'БЕСТ ДИННЕР BEST DINNER Консервы для взрослых и стерилизованных кошек паштет с индейкой', '100 г', 'Бест Диннер (Best Dinner)', 111, NULL, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+42, 'best-dinner-pate-turkey'),
    (v_cat_id, 'best-dinner-pate-lamb-100g', 'БЕСТ ДИННЕР BEST DINNER Консервы для взрослых и стерилизованных кошек паштет с ягненком', '100 г', 'Бест Диннер (Best Dinner)', 111, NULL, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+43, 'best-dinner-pate-lamb'),
    (v_cat_id, 'best-dinner-pate-beef-100g', 'БЕСТ ДИННЕР BEST DINNER Консервы для взрослых и стерилизованных кошек паштет с говядиной', '100 г', 'Бест Диннер (Best Dinner)', 111, NULL, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+44, 'best-dinner-pate-beef'),
    (v_cat_id, 'best-dinner-pate-chicken-100g', 'БЕСТ ДИННЕР BEST DINNER Консервы для взрослых и стерилизованных кошек паштет с курицей', '100 г', 'Бест Диннер (Best Dinner)', 111, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+45, 'best-dinner-pate-chicken');

  -- АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN сухой корм (варианты веса)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'alphapet-monoprotein-turkey-0400', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN Сухой полнорационный корм для взрослых кошек с индейкой', '0,400 кг', 'Альфа Пет (Alpha Pet)', 491, 'Новинка', 'from-[#f5d9c9] to-[#fff4ec]', v_sort+46, 'alphapet-monoprotein-turkey'),
    (v_cat_id, 'alphapet-monoprotein-turkey-1500', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN Сухой полнорационный корм для взрослых кошек с индейкой', '1,5 кг', 'Альфа Пет (Alpha Pet)', 491, 'Новинка', 'from-[#f5d9c9] to-[#fff4ec]', v_sort+47, 'alphapet-monoprotein-turkey'),
    (v_cat_id, 'alphapet-monoprotein-turkey-3000', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN Сухой полнорационный корм для взрослых кошек с индейкой', '3 кг', 'Альфа Пет (Alpha Pet)', 491, 'Новинка', 'from-[#f5d9c9] to-[#fff4ec]', v_sort+48, 'alphapet-monoprotein-turkey'),
    (v_cat_id, 'alphapet-monoprotein-whitefish-0400', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN Сухой полнорационный корм для взрослых кошек с белой рыбой', '0,400 кг', 'Альфа Пет (Alpha Pet)', 526, 'Новинка', 'from-[#dff0ed] to-[#f4fbfa]', v_sort+49, 'alphapet-monoprotein-whitefish'),
    (v_cat_id, 'alphapet-monoprotein-whitefish-1500', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN Сухой полнорационный корм для взрослых кошек с белой рыбой', '1,5 кг', 'Альфа Пет (Alpha Pet)', 526, 'Новинка', 'from-[#dff0ed] to-[#f4fbfa]', v_sort+50, 'alphapet-monoprotein-whitefish'),
    (v_cat_id, 'alphapet-monoprotein-whitefish-3000', 'АЛЬФАПЕТ SUPERPREMIUM MONOPROTEIN Сухой полнорационный корм для взрослых кошек с белой рыбой', '3 кг', 'Альфа Пет (Alpha Pet)', 526, 'Новинка', 'from-[#dff0ed] to-[#f4fbfa]', v_sort+51, 'alphapet-monoprotein-whitefish');

  -- ВИТА ПРО паста
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order)
  VALUES
    (v_cat_id, 'vita-pro-paste-hairball-biotin-30ml', 'ВИТА ПРО (VITA PRO) паста для вывода шерсти для кошек с биотином', '30 мл', 'Вита Про (Vita Pro)', 244, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+52);

  -- ПэтСтар игрушка
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'petstar-toy-cat-butt-white-beige', 'ПэтСтар (PetStar) Игрушка для кошек попка кота белая/бежевая плюшевая', '4,7×7,7 см', 'ПэтСтар (PetStar)', 287, 'from-[#dff1e8] to-[#f4fbef]', v_sort+53);

  -- АДВАНТЕЙДЖ капли от блох
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'advantage-drops-over-4kg', 'АДВАНТЕЙДЖ капли для кошек более 4 кг от блох, клещей и комаров', '1 пипетка', 'Эланко (Elanco)', 657, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+54, 'advantage-drops'),
    (v_cat_id, 'advantage-drops-under-4kg', 'АДВАНТЕЙДЖ капли для котят и кошек до 4 кг от блох, клещей и комаров', '1 пипетка', 'Эланко (Elanco)', 588, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+55, 'advantage-drops');

  -- КРАФТИЯ HARMONA сухой корм (варианты веса)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'kraftia-harmona-duck-turkey-0320', 'КРАФТИЯ HARMONA Сухой корм для взрослых кошек из утки и индейки', '0,320 кг', 'Крафтия', 777, 'Новинка', 'from-[#f1ddcf] to-[#fff5ec]', v_sort+56, 'kraftia-harmona-duck-turkey'),
    (v_cat_id, 'kraftia-harmona-duck-turkey-1400', 'КРАФТИЯ HARMONA Сухой корм для взрослых кошек из утки и индейки', '1,4 кг', 'Крафтия', 777, 'Новинка', 'from-[#f1ddcf] to-[#fff5ec]', v_sort+57, 'kraftia-harmona-duck-turkey'),
    (v_cat_id, 'kraftia-harmona-north-sea-fish-0320', 'КРАФТИЯ HARMONA Сухой корм для взрослых кошек из рыбы северного моря', '0,320 кг', 'Крафтия', 798, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+58, 'kraftia-harmona-fish'),
    (v_cat_id, 'kraftia-harmona-north-sea-fish-1400', 'КРАФТИЯ HARMONA Сухой корм для взрослых кошек из рыбы северного моря', '1,4 кг', 'Крафтия', 798, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+59, 'kraftia-harmona-fish'),
    (v_cat_id, 'kraftia-harmona-chicken-fish-0320', 'КРАФТИЯ HARMONA Сухой корм для взрослых кошек из курицы и рыбы', '0,320 кг', 'Крафтия', 781, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', v_sort+60, 'kraftia-harmona-chicken-fish'),
    (v_cat_id, 'kraftia-harmona-chicken-fish-1400', 'КРАФТИЯ HARMONA Сухой корм для взрослых кошек из курицы и рыбы', '1,4 кг', 'Крафтия', 781, 'Новинка', 'from-[#ffe9ba] to-[#fff6dc]', v_sort+61, 'kraftia-harmona-chicken-fish'),
    (v_cat_id, 'kraftia-harmona-steril-duck-turkey-0320', 'КРАФТИЯ HARMONA Сухой корм для стерилизованных кошек из утки и индейки', '0,320 кг', 'Крафтия', 777, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+62, 'kraftia-harmona-steril'),
    (v_cat_id, 'kraftia-harmona-steril-duck-turkey-1400', 'КРАФТИЯ HARMONA Сухой корм для стерилизованных кошек из утки и индейки', '1,4 кг', 'Крафтия', 777, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+63, 'kraftia-harmona-steril'),
    (v_cat_id, 'kraftia-harmona-steril-duck-turkey-4500', 'КРАФТИЯ HARMONA Сухой корм для стерилизованных кошек из утки и индейки', '4,5 кг', 'Крафтия', 777, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+64, 'kraftia-harmona-steril'),
    (v_cat_id, 'kraftia-harmona-kitten-chicken-fish-0320', 'КРАФТИЯ HARMONA Сухой корм для котят из курицы и рыбы', '0,320 кг', 'Крафтия', 689, 'Новинка', 'from-[#e8e0f0] to-[#faf7fd]', v_sort+65, 'kraftia-harmona-kitten'),
    (v_cat_id, 'kraftia-harmona-kitten-chicken-fish-1400', 'КРАФТИЯ HARMONA Сухой корм для котят из курицы и рыбы', '1,4 кг', 'Крафтия', 810, 'Новинка', 'from-[#e8e0f0] to-[#faf7fd]', v_sort+66, 'kraftia-harmona-kitten');

  -- Обновляем old_price для Kraftia kitten 0,320 (689 вместо 810)
  UPDATE pet_products SET old_price = 810 WHERE slug = 'kraftia-harmona-kitten-chicken-fish-0320';

  -- ВЕДА Tamachi ликвидатор запаха
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'veda-tamachi-odor-remover-400g', 'ВЕДА Tamachi LitterBox Odor Remover ликвидатор запаха кошачьего туалета', '400 г', NULL, 367, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+67);

  -- Карни KARNI Vet Diet
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order)
  VALUES
    (v_cat_id, 'karni-vet-gastrointestinal', 'Карни KARNI Vet Diet Cat Gastrointestinal диетический сухой корм для кошек при расстройствах ЖКТ', '', 'Карни KARNI', 2856, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+68);

  -- ХОУМ ПЭТ SILVER SERIES салфетки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'homepet-silver-fur-deodorant-25', 'ХОУМ ПЭТ SILVER SERIES влажные салфетки для ухода за шерстью домашних животных, с дезодорантом и кондиционером', '25 шт', 'Хоум Пэт (Home Pet)', 86, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+69, 'homepet-silver-fur'),
    (v_cat_id, 'homepet-silver-paws-shea-25', 'ХОУМ ПЭТ SILVER SERIES влажные салфетки для ухода за лапами домашних животных, с маслом Ши и витамином Е', '25 шт', 'Хоум Пэт (Home Pet)', 86, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+70, 'homepet-silver-paws'),
    (v_cat_id, 'homepet-silver-eyes-ears-25', 'ХОУМ ПЭТ SILVER SERIES влажные салфетки для ухода за глазами и ушами домашних животных, с витамином А и экстрактом цветков василька', '25 шт', 'Хоум Пэт (Home Pet)', 86, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+71, 'homepet-silver-eyes');

  -- ХОУМ КЭТ игрушка мышки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order)
  VALUES
    (v_cat_id, 'homecat-toy-mice-squeaker-grey-5cm-4pcs', 'ХОУМ КЭТ Игрушка для кошек мышки с пищалкой серые', '5 см · 4 шт', 'Хоум Кэт (Homecat)', 212, 'Новинка', 'from-[#eef8e9] to-[#f4fce9]', v_sort+72);

  -- БЕСТ ДИННЕР Exclusive Vet Profi
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'best-dinner-vet-renal-lamb-rice-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Renal консервы для кошек Ягненок с рисом', '100 г', 'Бест Диннер (Best Dinner)', 172, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+73, 'best-dinner-vet-renal-lamb'),
    (v_cat_id, 'best-dinner-vet-renal-quail-rice-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Renal консервы для кошек Перепелка с рисом', '100 г', 'Бест Диннер (Best Dinner)', 191, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+74, 'best-dinner-vet-renal-quail'),
    (v_cat_id, 'best-dinner-vet-renal-turkey-rice-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Renal консервы для кошек Индейка с рисом', '100 г', 'Бест Диннер (Best Dinner)', 179, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+75, 'best-dinner-vet-renal-turkey'),
    (v_cat_id, 'best-dinner-vet-urinary-chicken-veal-cranberry-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi URINARY консервы для стерилизованных кошек цыпленок с телятиной и клюквой в желе', '100 г', 'Бест Диннер (Best Dinner)', 181, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+76, 'best-dinner-vet-urinary-chicken'),
    (v_cat_id, 'best-dinner-vet-urinary-duck-cranberry-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Urinary консервы для стерилизованных кошек Утка с клюквой в желе', '100 г', 'Бест Диннер (Best Dinner)', 181, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+77, 'best-dinner-vet-urinary-duck'),
    (v_cat_id, 'best-dinner-vet-gastro-game-pate-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Gastro Intestinal консервы для кошек с чувствительным пищеварением Дичь паштет', '100 г', 'Бест Диннер (Best Dinner)', 132, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+78, 'best-dinner-vet-gastro-game'),
    (v_cat_id, 'best-dinner-vet-gastro-turkey-pate-100g', 'БЕСТ ДИННЕР BEST DINNER Exclusive Vet Profi Gastro Intestinal консервы для кошек с чувствительным пищеварением Индейка паштет', '100 г', 'Бест Диннер (Best Dinner)', 132, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+79, 'best-dinner-vet-gastro-turkey');

  -- СЧАСТЛИВЫЕ ЛАПКИ наполнитель
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order)
  VALUES
    (v_cat_id, 'schastlivye-lapki-silica-lavender-3-8l', 'СЧАСТЛИВЫЕ ЛАПКИ Наполнитель силикагелевый с ароматом лаванды', '3,8 л', 'Счастливые лапки', 798, 'Акция', 'from-[#eaf4ff] to-[#f4faff]', v_sort+80);

  -- ШЕБА паучи 75г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, old_price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'sheba-pouch-rabbit-jelly-75g', 'ШЕБА пауч для кошек Кролик в желе', '75 г', 'Шеба (Sheba)', 47, 55, 'Акция', 'from-[#f4ded8] to-[#fff6f3]', v_sort+81, 'sheba-pouch-rabbit'),
    (v_cat_id, 'sheba-pouch-trout-jelly-75g', 'ШЕБА пауч для кошек Форель в желе', '75 г', 'Шеба (Sheba)', 47, 55, 'Акция', 'from-[#f4ded8] to-[#fff6f3]', v_sort+82, 'sheba-pouch-trout'),
    (v_cat_id, 'sheba-pouch-veal-jelly-75g', 'ШЕБА пауч для кошек Телятина в желе', '75 г', 'Шеба (Sheba)', 47, 55, 'Акция', 'from-[#f4ded8] to-[#fff6f3]', v_sort+83, 'sheba-pouch-veal');

  -- ВЕРНЫЙ ДРУГ котокупальник
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'verny-drug-wash-bag', 'ВЕРНЫЙ ДРУГ Котокупальник Сетка-фиксатор для мытья кошек', '', 'Верный Друг', 1114, 'from-[#dceaf3] to-[#f5fbff]', v_sort+84);

  -- ВЕДА MY TOTEM VITAMINS
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'veda-my-totem-vitamins-75ml', 'ВЕДА MY TOTEM VITAMINS мультивитаминный гель для кошек', '75 мл', 'Веда (Veda)', 868, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+85);

  -- ХАНТЕР миска
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'hunter-smart-bowl-tropics-red-350ml', 'ХАНТЕР (HUNTER) Smart Миска меламиновая ТРОПИКИ красная', '350 мл', 'Хантер (Hunter)', 1080, 'from-[#f0e0ca] to-[#fff8ed]', v_sort+86);

  -- ДАРЭЛЛ совок
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'darell-scoop-12x27', 'ДАРЭЛЛ Совок для туалета', '12,5×27×2 см', 'Дарэлл', 98, 'from-[#dce5e4] to-[#f6fbfa]', v_sort+87);

  -- Кодос триммер-гриндер
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'codos-grinder-cp5200', 'Кодос (Codos) Триммер-гриндер для животных CP-5200', '', 'Кодос (Codos)', 4957, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+88);

  -- САВИК туалет
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'savic-nestor-closed-white-green-56x39', 'САВИК Туалет кошачий NESTOR закрытый Белый/темно-зеленый', '56×39×38,5 см', 'Савик (Savic)', 3515, 'from-[#dce5e4] to-[#f6fbfa]', v_sort+89);

  -- ПЭТПАРК игрушки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'petpark-toy-bird-feathers-grey-25', 'ПЕТПАРК (PETPARK) Игрушка для кошек Птичка с перьями', '25 см · серая', 'Пэтпарк (Petpark)', 434, NULL, 'from-[#dff1e8] to-[#f4fbef]', v_sort+90, 'petpark-bird-grey'),
    (v_cat_id, 'petpark-toy-bird-feathers-redwhite-25', 'ПЕТПАРК (PETPARK) Игрушка для кошек Птичка с перьями', '25 см · красно-белая', 'Пэтпарк (Petpark)', 434, NULL, 'from-[#dff1e8] to-[#f4fbef]', v_sort+91, 'petpark-bird-redwhite'),
    (v_cat_id, 'petpark-toy-ball-ponpon-feathers-red-24', 'ПЕТПАРК (PETPARK) Игрушка для кошек Мяч Пон-Пон с перьями', '24 см · красный', 'Пэтпарк (Petpark)', 348, 'Новинка', 'from-[#dff1e8] to-[#f4fbef]', v_sort+92, 'petpark-ball-ponpon'),
    (v_cat_id, 'petpark-toy teaser-brushes', 'ПЕТПАРК (PETPARK) Игрушка для кошек Дразнилка для кошек (сменные кисточки)', '', 'Пэтпарк (Petpark)', 718, 'Новинка', 'from-[#dff1e8] to-[#f4fbef]', v_sort+93, 'petpark-teaser-brushes'),
    (v_cat_id, 'petpark-toy-teaser-space-5tips-mint', 'ПЕТПАРК (PETPARK) Игрушка для кошек Дразнилка космическая 5 сменных наконечников с кошачьей мятой', '', 'Пэтпарк (Petpark)', 1092, 'Новинка', 'from-[#dff1e8] to-[#f4fbef]', v_sort+94, 'petpark-teaser-space'),
    (v_cat_id, 'petpark-toy-woven-balls-feathers-2pcs', 'ПЕТПАРК (PETPARK) Игрушка для кошек Плетёные мячики с перьями', '2 шт', 'Пэтпарк (Petpark)', 624, 'Новинка', 'from-[#dff1e8] to-[#f4fbef]', v_sort+95, 'petpark-woven-balls'),
    (v_cat_id, 'petpark-toy-space-dog-spring-mint-2pcs', 'ПЕТПАРК (PETPARK) Игрушка для кошек Космический пёс и пружинка с кошачьей мятой', '2 шт', 'Пэтпарк (Petpark)', 690, NULL, 'from-[#dff1e8] to-[#f4fbef]', v_sort+96, 'petpark-space-dog');

  -- Фурминатор щетка для купания
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'furminator-bath-brush', 'FURMINATOR Щетка для купания', '', 'Фурминатор (Furminator)', 1665, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+97);

  -- ЭНРОКСИЛ антибиотик
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'enroxil-15mg-10tabs', 'ЭНРОКСИЛ 15 мг Антибиотик широкого спектра действия', '10 таб.', 'КРКА ФАРМА', 688, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+98);

  -- ЭКСПРЕСС УСПОКОИН
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order)
  VALUES
    (v_cat_id, 'express-calm-tablets-2pcs', 'ЭКСПРЕСС УСПОКОИН таблетки для кошек', '2 шт', 'Астрафарм', 385, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+99);

  -- ЛАНДОР консервы
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'landor-pate-partridge-cranberry', 'ЛАНДОР (LANDOR) консервы для взрослых стерилизованных кошек паштет с Куропаткой и клюквой', '', 'Ландор (Landor)', 94, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+100, 'landor-partridge'),
    (v_cat_id, 'landor-pate-duck-cowberry', 'ЛАНДОР (LANDOR) консервы для взрослых кошек паштет с Уткой и брусникой', '', 'Ландор (Landor)', 94, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+101, 'landor-duck'),
    (v_cat_id, 'landor-pate-veal-rosehip', 'ЛАНДОР (LANDOR) консервы для взрослых кошек паштет с Телятиной и шиповником', '', 'Ландор (Landor)', 94, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+102, 'landor-veal'),
    (v_cat_id, 'landor-pate-rabbit-blueberry', 'ЛАНДОР (LANDOR) консервы для взрослых кошек паштет с Кроликом и черникой', '', 'Ландор (Landor)', 94, NULL, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+103, 'landor-rabbit');

  -- СИРИУС паучи 85г
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'sirius-pouch-kitten-turkey-85g', 'СИРИУС (SIRIUS) пауч для котят с мясом Индейки', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+104, 'sirius-pouch-kitten-turkey'),
    (v_cat_id, 'sirius-pouch-steril-beef-cranberry-85g', 'СИРИУС (SIRIUS) пауч для взрослых стерилизованных кошек Говядина с клюквой кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+105, 'sirius-pouch-steril-beef'),
    (v_cat_id, 'sirius-pouch-steril-turkey-chicken-85g', 'СИРИУС (SIRIUS) пауч для взрослых стерилизованных кошек Индейка с курицей кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+106, 'sirius-pouch-steril-turkey'),
    (v_cat_id, 'sirius-pouch-steril-duck-cranberry-85g', 'СИРИУС (SIRIUS) пауч для взрослых стерилизованных кошек Утка с клюквой кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+107, 'sirius-pouch-steril-duck'),
    (v_cat_id, 'sirius-pouch-turkey-blueberry-85g', 'СИРИУС (SIRIUS) пауч для взрослых кошек с чувствительным пищеварением Индейка с черникой кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+108, 'sirius-pouch-turkey-blueberry'),
    (v_cat_id, 'sirius-pouch-rabbit-carrot-85g', 'СИРИУС (SIRIUS) пауч для взрослых кошек Кролик с морковью кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+109, 'sirius-pouch-rabbit'),
    (v_cat_id, 'sirius-pouch-salmon-veg-85g', 'СИРИУС (SIRIUS) пауч для взрослых кошек Лосось с овощами кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+110, 'sirius-pouch-salmon'),
    (v_cat_id, 'sirius-pouch-meat-85g', 'СИРИУС (SIRIUS) пауч для взрослых кошек Мясной рацион кусочки в соусе', '85 г', 'Сириус (Sirius)', 71, 'from-[#f5e5be] to-[#fff9e7]', v_sort+111, 'sirius-pouch-meat');

  -- ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм (варианты 0,400 и 2 кг)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'derevenkie-holistic-premier-kitten-chicken-0400', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для котят с Курицей', '0,400 кг', 'Деревенские лакомства', 547, NULL, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+112, 'derevenskie-kitten-chicken'),
    (v_cat_id, 'derevenkie-holistic-premier-kitten-chicken-2kg', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для котят с Курицей', '2 кг', 'Деревенские лакомства', 547, NULL, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+113, 'derevenskie-kitten-chicken'),
    (v_cat_id, 'derevenskie-holistic-premier-turkey-digest-0400', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для кошек при чувствительном пищеварении с Индейкой', '0,400 кг', 'Деревенские лакомства', 547, 'Новинка', 'from-[#f5d9c9] to-[#fff4ec]', v_sort+114, 'derevenskie-turkey-digest'),
    (v_cat_id, 'derevenskie-holistic-premier-turkey-digest-2kg', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для кошек при чувствительном пищеварении с Индейкой', '2 кг', 'Деревенские лакомства', 547, 'Новинка', 'from-[#f5d9c9] to-[#fff4ec]', v_sort+115, 'derevenskie-turkey-digest'),
    (v_cat_id, 'derevenskie-holistic-premier-beef-immune-0400', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для кошек для поддержки иммунитета с Говядиной', '0,400 кг', 'Деревенские лакомства', 547, 'Хит', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+116, 'derevenskie-beef-immune'),
    (v_cat_id, 'derevenskie-holistic-premier-beef-immune-2kg', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для кошек для поддержки иммунитета с Говядиной', '2 кг', 'Деревенские лакомства', 547, 'Хит', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+117, 'derevenskie-beef-immune'),
    (v_cat_id, 'derevenskie-holistic-premier-steril-duck-0400', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для стерилизованных кошек с Уткой', '0,400 кг', 'Деревенские лакомства', 547, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+118, 'derevenskie-steril-duck'),
    (v_cat_id, 'derevenskie-holistic-premier-steril-duck-2kg', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для стерилизованных кошек с Уткой', '2 кг', 'Деревенские лакомства', 547, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', v_sort+119, 'derevenskie-steril-duck'),
    (v_cat_id, 'derevenskie-holistic-premier-steril-salmon-0400', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для стерилизованных кошек с Лососем', '0,400 кг', 'Деревенские лакомства', 547, NULL, 'from-[#dcecf4] to-[#f6fbfe]', v_sort+120, 'derevenskie-steril-salmon'),
    (v_cat_id, 'derevenskie-holistic-premier-steril-salmon-2kg', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для стерилизованных кошек с Лососем', '2 кг', 'Деревенские лакомства', 547, NULL, 'from-[#dcecf4] to-[#f6fbfe]', v_sort+121, 'derevenskie-steril-salmon'),
    (v_cat_id, 'derevenskie-holistic-premier-steril-beef-0400', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для стерилизованных кошек с Говядиной', '0,400 кг', 'Деревенские лакомства', 547, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+122, 'derevenskie-steril-beef'),
    (v_cat_id, 'derevenskie-holistic-premier-steril-beef-2kg', 'ДЕРЕВЕНСКИЕ ЛАКОМСТВА Холистик Премьер сухой корм для стерилизованных кошек с Говядиной', '2 кг', 'Деревенские лакомства', 547, 'Новинка', 'from-[#e8f0db] to-[#f8fbf0]', v_sort+123, 'derevenskie-steril-beef');

  -- 8 в 1 дешеддер
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order)
  VALUES
    (v_cat_id, '8in1-perfect-coat-shedder-s', '8 в 1 Perfect Coat Дешеддер для кошек, размер S', '', '8 в 1', 1714, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+124);

  -- МОНЖ Gift палочки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'monge-gift-dental-rabbit-sage-3pcs', 'МОНЖ Gift Dental «Мягкие палочки» для кошек со Свежим мясом кролика и шалфеем для чистки зубов', '3 шт', 'Монж (Monge)', 166, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+125, 'monge-gift-dental'),
    (v_cat_id, 'monge-gift-sterilised-duck-melissa-cranberry-3pcs', 'МОНЖ Gift Sterilised «Мягкие палочки» для стерилизованных кошек со Cвежей уткой, мелиссой лекарственной и клюквой', '3 шт', 'Монж (Monge)', 166, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+126, 'monge-gift-sterilised'),
    (v_cat_id, 'monge-gift-support-cod-clover-3pcs', 'МОНЖ Gift Support «Мягкие палочки» для кошек со Cвежей треской и красным клевером для здоровой кожи', '3 шт', 'Монж (Monge)', 166, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+127, 'monge-gift-support'),
    (v_cat_id, 'monge-gift-hairball-salmon-artichoke-3pcs', 'МОНЖ Gift Hairball «Мягкие палочки» для кошек с Лососем и артишоком для вывода шерсти', '3 шт', 'Монж (Monge)', 166, NULL, 'from-[#dcecf4] to-[#f6fbfe]', v_sort+128, 'monge-gift-hairball'),
    (v_cat_id, 'monge-gift-kitten-trout-chamomile-3pcs', 'МОНЖ Gift Kitten Мягкие палочки для котят Свежая форель и ромашка', '3 шт', 'Монж (Monge)', 166, NULL, 'from-[#dcecf4] to-[#f6fbfe]', v_sort+129, 'monge-gift-kitten');

  -- ТРИОЛ игрушки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'triol-jute-heart-bell-55x150', 'ТРИОЛ Игрушка для кошек из джута NATURAL «Сердечко с бубенчиком Кантри»', '55/150 мм', 'Триол (Triol)', 199, 'from-[#eef8e9] to-[#f4fce9]', v_sort+130, 'triol-jute-heart'),
    (v_cat_id, 'triol-mint-mouse-feathers-50x110', 'ТРИОЛ Игрушка для кошек из прессованной кошачьей мяты «Мышка с перьями»', '50/110 мм', 'Триол (Triol)', 147, 'from-[#eef8e9] to-[#f4fce9]', v_sort+131, 'triol-mint-mouse'),
    (v_cat_id, 'triol-teaser-star-160x450', 'ТРИОЛ Игрушка-дразнилка для кошек «Звезда»', '160/450 мм', 'Триол (Triol)', 249, 'from-[#eef8e9] to-[#f4fce9]', v_sort+132, 'triol-teaser-star'),
    (v_cat_id, 'triol-teaser-colorful-feathers-550', 'ТРИОЛ Игрушка-дразнилка для кошек «Разноцветные перья»', '550 мм', 'Триол (Triol)', 168, 'from-[#eef8e9] to-[#f4fce9]', v_sort+133, 'triol-teaser-colorful'),
    (v_cat_id, 'triol-teaser-two-mice-50x500', 'ТРИОЛ Игрушка-дразнилка для кошек «Две мышки»', '50/500 мм', 'Триол (Triol)', 279, 'from-[#eef8e9] to-[#f4fce9]', v_sort+134, 'triol-teaser-two-mice'),
    (v_cat_id, 'triol-teaser-feathers-185x620', 'ТРИОЛ Игрушка-дразнилка для кошек «Перья»', '185/620 мм', 'Триол (Triol)', 177, 'from-[#eef8e9] to-[#f4fce9]', v_sort+135, 'triol-teaser-feathers'),
    (v_cat_id, 'triol-teaser-blue-feathers-100x500', 'ТРИОЛ Игрушка-дразнилка для кошек «Синие перья»', '100/500 мм', 'Триол (Triol)', 177, 'from-[#eef8e9] to-[#f4fce9]', v_sort+136, 'triol-teaser-blue'),
    (v_cat_id, 'triol-teaser-green-feathers-100x500', 'ТРИОЛ Игрушка-дразнилка для кошек «Зеленые перья»', '100/500 мм', 'Триол (Triol)', 279, 'from-[#eef8e9] to-[#f4fce9]', v_sort+137, 'triol-teaser-green'),
    (v_cat_id, 'triol-teaser-pink-feathers-100x500', 'ТРИОЛ Игрушка-дразнилка для кошек «Розовые перья»', '100/500 мм', 'Триол (Triol)', 196, 'from-[#eef8e9] to-[#f4fce9]', v_sort+138, 'triol-teaser-pink'),
    (v_cat_id, 'triol- teaser-disney-marie-bow-120x500', 'ТРИОЛ Удочка-дразнилка Disney Marie «Бантик»', '120/500 мм', 'Триол (Triol)', 399, 'from-[#eef8e9] to-[#f4fce9]', v_sort+139, 'triol-teaser-disney');

END $$;
