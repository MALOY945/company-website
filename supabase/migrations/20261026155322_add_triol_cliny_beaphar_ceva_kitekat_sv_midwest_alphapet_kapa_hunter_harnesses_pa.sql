-- Batch: Triol toys, Cliny caps, Beaphar collar, Ceva cubes, Kitekat dry, SV beds, Midwest beds, Alphapet cans, KAPA harnesses, Hunter harnesses, Zoonik harness, Trixie harness, AVZ parasitic, Chistotel collars, Doctor Zoo collar, Bolfo collar, Rolf 3D collars, Foresto collar, GreenFort collar, AVZ Bars sprays/drops/collars, Advocate drops, Selafort drops, Inspector drops, Rolf 3D drops, AVZ Dironet, Apicenna Prazicid, Milbemax, Prazitel, Apicenna Hepatovet, AVZ Emicidin, Flexoprofen, Maksidin, Fosprenil, Gamavit, Helvet Traimatin/Liarsin/Verakol, Marfloxin, AVZ Ciprovet, Arthroglycan, Helvet Chondartron, Stride Plus, Laktobifadol Forte, Enterozoo, Veda Dentavedin, Apicenna Zubastik, Veda Oralvet, Citoderm, Apicenna Ranosan, Pettric cans

DO $$
DECLARE
  v_cat_id uuid := '5fdcaabd-3613-4ef6-aa5f-67990aa196eb';
  v_sort integer := 902;
BEGIN
  -- ТРИОЛ дразнилки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'triol-teaser-rainbow-feathers-80x500', 'ТРИОЛ Игрушка-дразнилка для кошек «Радужные перья»', '80/500 мм', 'Триол (Triol)', 168, 'from-[#eef8e9] to-[#f4fce9]', v_sort+0, 'triol-teaser-rainbow'),
    (v_cat_id, 'triol-teaser-mouse-mini-45x500', 'ТРИОЛ Игрушка-дразнилка для кошек «Мышка мини»', '45/500 мм', 'Триол (Triol)', 243, 'from-[#eef8e9] to-[#f4fce9]', v_sort+1, 'triol-teaser-mouse-mini');

  -- КЛИНИ мягкие коготки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'cliny-soft-claws-purple-40', 'КЛИНИ CLINY Мягкие коготки Защитные колпачки для когтей пурпурные', '40 шт', 'Клини (Cliny)', 336, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+2, 'cliny-claws-purple'),
    (v_cat_id, 'cliny-soft-claws-pink-40', 'КЛИНИ CLINY Мягкие коготки Защитные колпачки для когтей розовые', '40 шт', 'Клини (Cliny)', 336, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+3, 'cliny-claws-pink'),
    (v_cat_id, 'cliny-soft-claws-pearl-white-40', 'КЛИНИ CLINY Мягкие коготки Защитные колпачки для когтей жемчужно-белые', '40 шт', 'Клини (Cliny)', 336, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+4, 'cliny-claws-white');

  -- БЕАФАР ошейник
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'beaphar-flea-collar-35cm', 'БЕАФАР Ошейник для кошек от блох и клещей', '35 см', 'Беафар (Beaphar)', 892, 'from-[#f4ded8] to-[#fff6f3]', v_sort+5);

  -- CEVA сахарные кубики
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'ceva-diarkan-1cube', 'CEVA ДИАРКАН Сахарные кубики жевательные от диареи для кошек и собак', '1 кубик', 'Ceva', 120, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+6, 'ceva-diarkan'),
    (v_cat_id, 'ceva-polyverkan-1cube', 'CEVA ПОЛИВЕРКАН Сахарные кубики жевательные противогельминтные для кошек и собак', '1 кубик', 'Ceva', 97, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+7, 'ceva-polyverkan'),
    (v_cat_id, 'ceva-execan-16cubes', 'CEVA ЭКЗЕКАН Сахарные кубики жевательные от аллергии для кошек и собак', '16 куб.', 'Ceva', 1925, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+8, 'ceva-execan');

  -- КИТЕКАТ сухой корм (варианты веса)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'kitekat-chicken-0350', 'КИТЕКАТ сухой корм для кошек Курочка аппетитная', '0,350 кг', 'Китекэт (Kitekat)', 155, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+9, 'kitekat-chicken'),
    (v_cat_id, 'kitekat-chicken-0800', 'КИТЕКАТ сухой корм для кошек Курочка аппетитная', '0,800 кг', 'Китекэт (Kitekat)', 155, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+10, 'kitekat-chicken'),
    (v_cat_id, 'kitekat-veal-0350', 'КИТЕКАТ сухой корм для кошек Телятинка аппетитная', '0,350 кг', 'Китекэт (Kitekat)', 155, 'from-[#f5d9c9] to-[#fff4ec]', v_sort+11, 'kitekat-veal'),
    (v_cat_id, 'kitekat-veal-0800', 'КИТЕКАТ сухой корм для кошек Телятинка аппетитная', '0,800 кг', 'Китекэт (Kitekat)', 155, 'from-[#f5d9c9] to-[#fff4ec]', v_sort+12, 'kitekat-veal'),
    (v_cat_id, 'kitekat-veal-1900', 'КИТЕКАТ сухой корм для кошек Телятинка аппетитная', '1,9 кг', 'Китекэт (Kitekat)', 155, 'from-[#f5d9c9] to-[#fff4ec]', v_sort+13, 'kitekat-veal'),
    (v_cat_id, 'kitekat-fish-catch-0350', 'КИТЕКАТ сухой корм для кошек Улов рыбака', '0,350 кг', 'Китекэт (Kitekat)', 155, 'from-[#dcecf4] to-[#f6fbfe]', v_sort+14, 'kitekat-fish'),
    (v_cat_id, 'kitekat-fish-catch-1900', 'КИТЕКАТ сухой корм для кошек Улов рыбака', '1,9 кг', 'Китекэт (Kitekat)', 155, 'from-[#dcecf4] to-[#f6fbfe]', v_sort+15, 'kitekat-fish'),
    (v_cat_id, 'kitekat-meat-feast-0350', 'КИТЕКАТ сухой корм для кошек Мясной пир', '0,350 кг', 'Китекэт (Kitekat)', 155, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+16, 'kitekat-meat'),
    (v_cat_id, 'kitekat-meat-feast-0800', 'КИТЕКАТ сухой корм для кошек Мясной пир', '0,800 кг', 'Китекэт (Kitekat)', 155, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+17, 'kitekat-meat'),
    (v_cat_id, 'kitekat-meat-feast-1900', 'КИТЕКАТ сухой корм для кошек Мясной пир', '1,9 кг', 'Китекэт (Kitekat)', 155, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+18, 'kitekat-meat'),
    (v_cat_id, 'kitekat-meat-feast-15kg', 'КИТЕКАТ сухой корм для кошек Мясной пир', '15 кг', 'Китекэт (Kitekat)', 155, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+19, 'kitekat-meat');

  -- СВ лежаки-диваны
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'sv-bed-spartak-m-black-80x60x20', 'СВ Лежак-диван прямоугольный с бортами СПАРТАК, М', '80×60×20 см · черный', 'СВ', 4400, 'from-[#dce5e4] to-[#f6fbfa]', v_sort+20, 'sv-spartak'),
    (v_cat_id, 'sv-bed-65x45x15-blue', 'СВ Лежак-диван прямоугольный с бортами', '65×45×15 см · голубой', 'СВ', 2580, 'from-[#eaf4ff] to-[#f4faff]', v_sort+21, 'sv-bed-65-blue'),
    (v_cat_id, 'sv-bed-65x45x15-light-blue', 'СВ Лежак-диван прямоугольный с бортами', '65×45×15 см · светло-голубой', 'СВ', 2580, 'from-[#eaf4ff] to-[#f4faff]', v_sort+22, 'sv-bed-65-lightblue'),
    (v_cat_id, 'sv-bed-merle-60x55x25-rogozha-fur', 'СВ Лежак-диван с бортами MERLE PETS', '60×55×25 см · рогожка/мех', 'СВ', 2300, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+23, 'sv-merle-rogozha'),
    (v_cat_id, 'sv-bed-merle-60x55x25-velour-fur', 'СВ Лежак-диван с бортами MERLE PETS', '60×55×25 см · велюр/мех', 'СВ', 2680, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+24, 'sv-merle-velour'),
    (v_cat_id, 'sv-bed-65x45x15-turquoise', 'СВ Лежак-диван прямоугольный с бортами', '65×45×15 см · бирюзовый', 'СВ', 2580, 'from-[#eaf4ff] to-[#f4faff]', v_sort+25, 'sv-bed-65-turquoise'),
    (v_cat_id, 'sv-bed-75x50x15-green', 'СВ Лежак-диван прямоугольный с бортами', '75×50×15 см · зеленый', 'СВ', 3500, 'from-[#eef8e9] to-[#f4fce9]', v_sort+26, 'sv-bed-75-green'),
    (v_cat_id, 'sv-bed-65x45x15-green', 'СВ Лежак-диван прямоугольный с бортами', '65×45×15 см · зеленый', 'СВ', 2580, 'from-[#eef8e9] to-[#f4fce9]', v_sort+27, 'sv-bed-65-green'),
    (v_cat_id, 'sv-bed-75x50x15-beige', 'СВ Лежак-диван прямоугольный с бортами', '75×50×15 см · бежевый', 'СВ', 3500, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+28, 'sv-bed-75-beige'),
    (v_cat_id, 'sv-bed-65x45x15-beige', 'СВ Лежак-диван прямоугольный с бортами', '65×45×15 см · бежевый', 'СВ', 2580, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+29, 'sv-bed-65-beige'),
    (v_cat_id, 'sv-bed-sectional-oxford-cotton-55x50x20', 'СВ Лежак секционный с бортом, оксфорд/хлопок', '55×50×20 см', 'СВ', 2350, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+30, 'sv-sectional');

  -- МИДВЭСТ лежанки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'midwest-fleece-double-bolster-55x30', 'МИДВЭСТ MidWest Лежанка флисовая с двойным бортом Double Bolster', '55×30 см', 'Мидвест (MidWest)', 1534, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+31),
    (v_cat_id, 'midwest-ombre-mokko-89x58', 'МИДВЭСТ MidWest Лежанка плюшевая Ombre Мокко', '89×58 см', 'Мидвест (MidWest)', 5473, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+32),
    (v_cat_id, 'midwest-ombre-mokko-104x64', 'МИДВЭСТ MidWest Лежанка плюшевая Ombre Мокко', '104×64 см', 'Мидвест (MidWest)', 6963, 'from-[#f1e4d3] to-[#fffaf1]', v_sort+33);

  -- АЛЬФАПЕТ Superpremium консервы
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'alphapet-superpremium-beef-raspberry-80g', 'АЛЬФАПЕТ Superpremium консервы для взрослых кошек Говядина и малина мясные кусочки в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 96, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+34, 'alphapet-beef-raspberry'),
    (v_cat_id, 'alphapet-superpremium-steril-lamb-heart-80g', 'АЛЬФАПЕТ Superpremium консервы для взрослых стерилизованных кошек Ягненок и сердце мясные кусочки в желе', '80 г', 'Альфа Пет (Alpha Pet)', 96, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+35, 'alphapet-steril-lamb'),
    (v_cat_id, 'alphapet-superpremium-steril-anchovy-shrimp-80g', 'АЛЬФАПЕТ Superpremium консервы для взрослых стерилизованных кошек Анчоусы и креветки мясные кусочки в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 96, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+36, 'alphapet-steril-anchovy'),
    (v_cat_id, 'alphapet-wow-chicken-sauce', 'АЛЬФАПЕТ WOW Superpremium консервы для взрослых кошек Цыпленок сочные кусочки в соусе', '', 'Альфа Пет (Alpha Pet)', 65, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+37, 'alphapet-wow-chicken'),
    (v_cat_id, 'alphapet-wow-steril-turkey-sauce', 'АЛЬФАПЕТ WOW Superpremium консервы для взрослых стерилизованных кошек Индейка нежные ломтики в соусе', '', 'Альфа Пет (Alpha Pet)', 64, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+38, 'alphapet-wow-steril-turkey'),
    (v_cat_id, 'alphapet-wow-kitten-turkey-sauce', 'АЛЬФАПЕТ WOW Superpremium консервы для котят, беременных и кормящих кошек Индейка нежные ломтики в соусе', '', 'Альфа Пет (Alpha Pet)', 64, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+39, 'alphapet-wow-kitten-turkey'),
    (v_cat_id, 'alphapet-superpremium-rabbit-blueberry-80g', 'АЛЬФАПЕТ Superpremium консервы для кошек с чувствительным пищеварением Кролик и черника мясные кусочки в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 96, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+40, 'alphapet-rabbit-blueberry'),
    (v_cat_id, 'alphapet-wow-lamb-offal-80g', 'АЛЬФАПЕТ WOW Superpremium консервы для кошек с чувствительным пищеварением Ягненок с потрошками нежные ломтики в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+41, 'alphapet-wow-lamb'),
    (v_cat_id, 'alphapet-wow-duck-offal-80g', 'АЛЬФАПЕТ WOW Superpremium консервы для кошек с чувствительным пищеварением Утка с потрошками нежные ломтики в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+42, 'alphapet-wow-duck'),
    (v_cat_id, 'alphapet-wow-rabbit-offal-80g', 'АЛЬФАПЕТ WOW Superpremium консервы для кошек с чувствительным пищеварением Кролик с потрошками нежные ломтики в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 64, 'from-[#ffe9ba] to-[#fff6dc]', v_sort+43, 'alphapet-wow-rabbit'),
    (v_cat_id, 'alphapet-superpremium-lamb-cowberry-80g', 'АЛЬФАПЕТ Superpremium консервы для кошек с чувствительным пищеварением Ягненок и брусника мясные кусочки в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 96, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+44, 'alphapet-lamb-cowberry'),
    (v_cat_id, 'alphapet-superpremium-duck-cranberry-80g', 'АЛЬФАПЕТ Superpremium консервы для кошек с чувствительным пищеварением Утка и клюква мясные кусочки в соусе', '80 г', 'Альфа Пет (Alpha Pet)', 96, 'from-[#e8f0db] to-[#f8fbf0]', v_sort+45, 'alphapet-duck-cranberry');

  -- КАПА шлейки-жилетки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'kapa-harness-vest-4-52cm', 'КАПА Шлейка-жилетка капроновая на подкладе № 4', '52 см', 'КАПА', 740, 'from-[#eaf4ff] to-[#f4faff]', v_sort+46, 'kapa-harness-4'),
    (v_cat_id, 'kapa-harness-vest-3-42cm', 'КАПА Шлейка-жилетка капроновая на подкладе № 3', '42 см', 'КАПА', 690, 'from-[#eaf4ff] to-[#f4faff]', v_sort+47, 'kapa-harness-3'),
    (v_cat_id, 'kapa-harness-vest-2-34cm', 'КАПА Шлейка-жилетка капроновая на подкладе № 2', '34 см', 'КАПА', 790, 'from-[#eaf4ff] to-[#f4faff]', v_sort+48, 'kapa-harness-2'),
    (v_cat_id, 'kapa-harness-vest-1-28cm', 'КАПА Шлейка-жилетка капроновая на подкладе № 1', '28 см', 'КАПА', 725, 'from-[#eaf4ff] to-[#f4faff]', v_sort+49, 'kapa-harness-1');

  -- ХАНТЕР шлейки для собак
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'hunter-ecco-sport-s-red-30-45', 'ХАНТЕР (HUNTER) шлейка для собак Ecco Sport S нейлоновая, красная', '30-45 / 33-54 см', 'Хантер (Hunter)', 752, 'from-[#f4ded8] to-[#fff6f3]', v_sort+50, 'hunter-ecco-sport'),
    (v_cat_id, 'hunter-tripoli-pink-37-52', 'ХАНТЕР (HUNTER) шлейка для собак Tripoli нейлоновая светоотражающая, розовая', '37-52 см', 'Хантер (Hunter)', 1271, 'from-[#f4ded8] to-[#fff6f3]', v_sort+51, 'hunter-tripoli-pink'),
    (v_cat_id, 'hunter-tripoli-blue-32-44', 'ХАНТЕР (HUNTER) шлейка для собак Tripoli нейлоновая светоотражающая, голубая', '32-44 см', 'Хантер (Hunter)', 1027, 'from-[#eaf4ff] to-[#f4faff]', v_sort+52, 'hunter-tripoli-blue');

  -- ЗООНИК комплект поводок + шлейка
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'zoonik-leash-harness-cat-1-5m-10mm', 'ЗООНИК 1,5 м комплект поводок + шлейка для кошек из стропы 10 мм', '1,5 м', 'Зооник', 526, 'from-[#eef8e9] to-[#f4fce9]', v_sort+53);

  -- ТРИКСИ комплект шлейка с поводком
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'trixie-harness-leash-large-cat-41960', 'ТРИКСИ (TRIXIE) Комплект Шлейка с поводком для крупных кошек (41960)', '', 'Трикси (Trixie)', 1220, 'from-[#eef8e9] to-[#f4fce9]', v_sort+54);

  -- АВЗ ДЕЛЬЦИД эмульсия
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'avz-deltsid-2ml', 'АВЗ ДЕЛЬЦИД эмульсия для наружного применения для собак', '1 шт × 2 мл', 'Агроветзащита (АВЗ)', 77, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+55);

  -- ЧИСТОТЕЛ ошейники
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'chistotel-collar-puppies-kittens-purple-50', 'ЧИСТОТЕЛ Ошейник для щенков и котят от блох и клещей Фиолетовый', '50 см', 'Чистотел', 256, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+56, 'chistotel-puppy'),
    (v_cat_id, 'chistotel-bio-collar-lavender-40', 'ЧИСТОТЕЛ БИО ошейник для кошек и собак мелких пород от блох и клещей с Лавандой', '40 см', 'Чистотел', 182, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+57, 'chistotel-bio-lavender'),
    (v_cat_id, 'chistotel-collar-cat-purple-40', 'ЧИСТОТЕЛ Ошейник для кошек от блох и клещей Фиолетовый', '40 см', 'Чистотел', 261, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+58, 'chistotel-cat-purple'),
    (v_cat_id, 'chistotel-collar-cat-red-40', 'ЧИСТОТЕЛ Ошейник для кошек от блох и клещей Красный', '40 см', 'Чистотел', 261, 'from-[#f4ded8] to-[#fff6f3]', v_sort+59, 'chistotel-cat-red'),
    (v_cat_id, 'chistotel-collar-cat-black-40', 'ЧИСТОТЕЛ Ошейник для кошек от блох и клещей Черный', '40 см', 'Чистотел', 261, 'from-[#dce5e4] to-[#f6fbfa]', v_sort+60, 'chistotel-cat-black');

  -- ДОКТОР ЗОО БИОошейник
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'doctor-zoo-bio-collar-red-35', 'ДОКТОР ЗОО БИОошейник для кошек от блох и клещей Красный', '35 см', 'Доктор Зоо', 212, 'from-[#f4ded8] to-[#fff6f3]', v_sort+61, 'doctor-zoo-bio-red'),
    (v_cat_id, 'doctor-zoo-bio-collar-blue-35', 'ДОКТОР ЗОО БИОошейник для кошек от блох и клещей Синий', '35 см', 'Доктор Зоо', 212, 'from-[#eaf4ff] to-[#f4faff]', v_sort+62, 'doctor-zoo-bio-blue');

  -- БОЛЬФО ошейник (Elanco)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'bolfo-collar-38cm', 'БОЛЬФО Ошейник для кошек и собак мелких пород от блох и клещей', '38 см', 'Эланко (Elanco)', 1056, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+63);

  -- РОЛЬФ 3D ошейники
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'rolf-3d-collar-kitten-40', 'РОЛЬФ 3D Ошейник для котят от блох, клещей и комаров', '40 см', 'Рольф Клаб (Rolf Club 3D)', 665, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+64, 'rolf-3d-collar-kitten'),
    (v_cat_id, 'rolf-3d-collar-cat-40', 'РОЛЬФ 3D Ошейник для кошек от блох, клещей и комаров', '40 см', 'Рольф Клаб (Rolf Club 3D)', 599, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+65, 'rolf-3d-collar-cat');

  -- ФОРЕСТО ошейник (Elanco)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'foresto-collar-cat-38', 'ФОРЕСТО Ошейник для кошек от блох, вшей и клещей', '38 см', 'Эланко (Elanco)', 4390, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+66);

  -- ГРИН ФОРТ NEO биоошейник
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'greenfort-neo-bio-collar-40', 'ГРИН ФОРТ NEO БиоОшейник от блох и клещей для кошек и собак мелких пород', '40 см', 'Грин Форт (GreenFort)', 526, 'from-[#eef8e9] to-[#f4fce9]', v_sort+67);

  -- АВЗ БАРС спреи, ошейник, капли
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'avz-bars-forte-spray-100ml', 'АВЗ БАРС Форте спрей инсектоакарицидный для кошек', '100 мл', 'Агроветзащита (АВЗ)', 971, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+68, 'avz-bars-forte-spray'),
    (v_cat_id, 'avz-bars-spray-100ml', 'АВЗ БАРС спрей инсектоакарицидный для кошек', '100 мл', 'Агроветзащита (АВЗ)', 728, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+69, 'avz-bars-spray'),
    (v_cat_id, 'avz-bars-collar-35', 'АВЗ БАРС ошейник для кошек от блох и клещей', '35 см', 'Агроветзащита (АВЗ)', 499, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+70, 'avz-bars-collar'),
    (v_cat_id, 'avz-bars-forte-drops-kittens-1kg', 'АВЗ БАРС Форте капли для котят (до 1 кг) от блох и клещей', '3 пипетки × 0,5 мг', 'Агроветзащита (АВЗ)', 645, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+71, 'avz-bars-forte-drops-kittens'),
    (v_cat_id, 'avz-bars-drops-5-10kg', 'АВЗ БАРС капли для кошек (5-10 кг) от блох и клещей', '1 мл × 1 пипетка', 'Агроветзащита (АВЗ)', 561, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+72, 'avz-bars-drops-5-10'),
    (v_cat_id, 'avz-bars-drops-up-to-5kg', 'АВЗ БАРС капли для кошек (до 5 кг) от блох и клещей', '', 'Агроветзащита (АВЗ)', 399, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+73, 'avz-bars-drops-5');

  -- АДВОКАТ капли (Elanco)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'advocate-drops-4-8kg', 'АДВОКАТ Антипаразитарный препарат для кошек 4-8 кг', '1 пипетка', 'Эланко (Elanco)', 1323, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+74, 'advocate-4-8'),
    (v_cat_id, 'advocate-drops-up-to-4kg', 'АДВОКАТ Антипаразитарный препарат для кошек до 4 кг', '1 пипетка', 'Эланко (Elanco)', 1124, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+75, 'advocate-4');

  -- СЕЛАФОРТ капли (КРКА ФАРМА)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'selafort-7-6-10kg', 'СЕЛАФОРТ Антипаразитарный препарат для кошек 7,6 - 10 кг', '', 'КРКА ФАРМА', 865, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+76, 'selafort-7-10'),
    (v_cat_id, 'selafort-2-6-7-5kg', 'СЕЛАФОРТ Антипаразитарный препарат для кошек 2,6 - 7,5 кг', '', 'КРКА ФАРМА', 752, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+77, 'selafort-2-7'),
    (v_cat_id, 'selafort-up-to-2-5kg', 'СЕЛАФОРТ Антипаразитарный препарат для кошек и собак до 2,5 кг', '', 'КРКА ФАРМА', 598, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+78, 'selafort-2');

  -- ИНСПЕКТОР капли (Неотерика)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'inspector-4-8kg', 'ИНСПЕКТОР Антипаразитарный препарат для кошек 4-8 кг', '1 пипетка', 'Неотерика (Neoterica)', 948, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+79, 'inspector-4-8'),
    (v_cat_id, 'inspector-quadro-0-5-2kg', 'ИНСПЕКТОР Quadro Антипаразитарный препарат для собак мелких пород и кошек 0,5-2 кг', '1 таблетка', 'Неотерика (Neoterica)', 262, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+80, 'inspector-quadro'),
    (v_cat_id, 'inspector-8-15kg', 'ИНСПЕКТОР Антипаразитарный препарат для кошек 8-15 кг', '1 пипетка', 'Неотерика (Neoterica)', 953, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+81, 'inspector-8-15'),
    (v_cat_id, 'inspector-1-4kg', 'ИНСПЕКТОР Антипаразитарный препарат для кошек 1-4 кг', '1 пипетка', 'Неотерика (Neoterica)', 845, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+82, 'inspector-1-4');

  -- РОЛЬФ 3D капли (производитель Неотерика по описанию)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'rolf-3d-drops-8-15kg', 'РОЛЬФ 3D капли для кошек (8-15 кг) от блох, клещей и комаров', '', 'Неотерика (Neoterica)', 638, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+83, 'rolf-3d-drops-8-15'),
    (v_cat_id, 'rolf-3d-drops-over-4kg', 'РОЛЬФ 3D капли для кошек (более 4 кг) от блох, клещей и комаров', '1 пип в блистере', 'Неотерика (Neoterica)', 498, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+84, 'rolf-3d-drops-over-4'),
    (v_cat_id, 'rolf-3d-drops-up-to-4kg', 'РОЛЬФ 3D капли для кошек (до 4 кг) от блох, клещей и комаров', '1 пип в блистере', 'Неотерика (Neoterica)', 453, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+85, 'rolf-3d-drops-4');

  -- АВЗ ДИРОНЕТ антигельминтный
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'avz-dironet-200-2tabs', 'АВЗ ДИРОНЕТ 200 Антигельминтный препарат для кошек и котят', '2 шт.', 'Агроветзащита (АВЗ)', 520, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+86);

  -- АПИСЕННА ПРАЗИЦИД-КОМПЛЕКС НЕО капли
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'apicenna-prazicid-neo-over-4kg', 'АПИСЕННА ПРАЗИЦИД-КОМПЛЕКС НЕО Антипаразитарный препарат для кошек более 4 кг, капли на холку', '1 шт', 'Аписенна (Apicenna)', 476, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+87, 'apicenna-prazicid-neo-over4'),
    (v_cat_id, 'apicenna-prazicid-neo-up-to-4kg', 'АПИСАН ПРАЗИЦИД-КОМПЛЕКС НЕО Антипаразитарный препарат для кошек и котят до 4 кг, капли на холку', '1 шт', 'Аписенна (Apicenna)', 457, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+88, 'apicenna-prazicid-neo-4');

  -- АПИСЕННА ПРАЗИЦИД ПЛЮС суспензия
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'apicenna-prazicid-plus-cat-7ml', 'АПИСЕННА ПРАЗИЦИД ПЛЮС Антигельминтный препарат для кошек, суспензия', '7 мл', 'Аписенна (Apicenna)', 312, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+89, 'apicenna-prazicid-plus-cat'),
    (v_cat_id, 'apicenna-prazicid-plus-kitten-5ml', 'АПИСЕННА ПРАЗИЦИД ПЛЮС Антигельминтный препарат для котят, суспензия', '5 мл', 'Аписенна (Apicenna)', 321, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+90, 'apicenna-prazicid-plus-kitten');

  -- МИЛЬБЕМАКС антигельминтный (Elanco)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'milbemax-cat-2tabs', 'МИЛЬБЕМАКС Антигельминтный препарат для кошек', '2 таб', 'Эланко (Elanco)', 1421, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+91, 'milbemax-cat'),
    (v_cat_id, 'milbemax-kitten-2tabs', 'МИЛЬБЕМАКС Антигельминтный препарат для котят и молодых кошек', '2 таб', 'Эланко (Elanco)', 855, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+92, 'milbemax-kitten');

  -- ПРАЗИТЕЛ антигельминтный (Астрафарм)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'prazitel-cat-2tabs', 'ПРАЗИТЕЛ Антигельминтный препарат для кошек', '2 таб', 'Астрафарм', 270, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+93, 'prazitel-cat'),
    (v_cat_id, 'prazitel-cat-kitten-suspension-15ml', 'ПРАЗИТЕЛ Антигельминтный препарат для кошек и котят, суспензия', '15 мл', 'Астрафарм', 428, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+94, 'prazitel-suspension');

  -- АПИСЕННА ГЕПАТОВЕТ-Актив
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'apicenna-hepatovet-active-cat-25ml', 'АПИСЕННА ГЕПАТОВЕТ-Актив для нормализации и улучшения работы печени и желчного пузыря для кошек', '25 мл', 'Аписенна (Apicenna)', 586, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+95);

  -- АВЗ ЭМИЦИДИН капсулы
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'avz-emicidin-50mg-30tabs', 'АВЗ ЭМИЦИДИН капсулы 50 мг', '30 таб', 'Агроветзащита (АВЗ)', 689, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+96, 'avz-emicidin-50'),
    (v_cat_id, 'avz-emicidin-15mg-30tabs', 'АВЗ ЭМИЦИДИН капсулы 15 мг', '30 таб', 'Агроветзащита (АВЗ)', 613, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+97, 'avz-emicidin-15');

  -- ФЛЕКСОПРОФЕН (VIC)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'flexoprofen-2-5-10ml', 'ФЛЕКСОПРОФЕН 2,5% противовоспалительное лекарственное средство', '10 мл · инъекции', 'VIC', 732, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+98);

  -- МИКРО-ПЛЮС препараты
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'maksidin-0-15-5ml', 'МАКСИДИН 0,15 капли глазные и интраназальные', '5 мл × 1 фл', 'МИКРО-ПЛЮС', 171, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+99, 'maksidin'),
    (v_cat_id, 'fosprenil-10ml', 'ФОСПРЕНИЛ лечение и профилактика вирусных заболеваний', '10 мл × 1 фл', 'МИКРО-ПЛЮС', 657, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+100, 'fosprenil'),
    (v_cat_id, 'gamavit-10ml', 'ГАМАВИТ иммуномодулирующий лекарственный препарат', '10 мл × 1 фл', 'МИКРО-ПЛЮС', 577, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+101, 'gamavit-10'),
    (v_cat_id, 'gamavit-6ml-5fl', 'ГАМАВИТ иммуномодулирующий лекарственный препарат', '6 мл × 5 фл · упаковка', 'МИКРО-ПЛЮС', 1452, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+102, 'gamavit-6x5');

  -- ХЕЛВЕТ препараты
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'helvet-traimatin-10ml', 'ХЕЛВЕТ ТРАВМАТИН комплексная терапия травм', '10 мл · инъекции', 'Хелвет', 513, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+103, 'helvet-traimatin'),
    (v_cat_id, 'helvet-liarsin-20ml', 'ХЕЛВЕТ ЛИАРСИН Профилактика и лечение хронических заболеваний, сопровождающихся нарушением обмена веществ и функций ЖКТ', '20 мл', 'Хелвет', 458, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+104, 'helvet-liarsin-20'),
    (v_cat_id, 'helvet-liarsin-10ml', 'ХЕЛВЕТ ЛИАРСИН Препарат для коррекции метаболических процессов, лечения и профилактики желудочно-кишечных заболеваний у животных', '10 мл · инъекции', 'Хелвет', 491, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+105, 'helvet-liarsin-10'),
    (v_cat_id, 'helvet-verakol-20ml', 'ВЕРАКОЛ Лечение заболеваний желудочно-кишечного тракта', '20 мл', 'Хелвет', 641, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+106, 'helvet-verakol-20'),
    (v_cat_id, 'helvet-verakol-10ml', 'ХЕЛВЕТ ВЕРАКОЛ Лечение заболеваний желудочно-кишечного тракта', '10 мл · инъекции', 'Хелвет', 498, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+107, 'helvet-verakol-10'),
    (v_cat_id, 'helvet-chondartron-10ml', 'ХЕЛВЕТ ХОНДАРТРОН для лечения заболеваний опорно-двигательного аппарата у животных', '10 мл · инъекции', 'Хелвет', 492, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+108, 'helvet-chondartron');

  -- МАРФЛОКСИН таблетки (КРКА ФАРМА)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'marfloxin-20mg', 'МАРФЛОКСИН таблетки 20 мг', '', 'КРКА ФАРМА', 1220, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+109, 'marfloxin-20'),
    (v_cat_id, 'marfloxin-5mg', 'МАРФЛОКСИН таблетки 5 мг', '', 'КРКА ФАРМА', 804, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+110, 'marfloxin-5');

  -- АВЗ ЦИПРОВЕТ таблетки
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'avz-ciprovet-15mg-10tabs', 'АВЗ ЦИПРОВЕТ таблетки для кошек, щенков и собак мелких пород', '15 мг × 10 таб', 'Агроветзащита (АВЗ)', 352, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+111);

  -- АРТРОГЛИКАН хондропротектор (БИОЦЕНТР)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'arthroglycan-30tabs', 'АРТРОГЛИКАН Хондропротектор для восстановления и укрепления опорно-двигательного аппарата', '30 таб', 'БИОЦЕНТР', 675, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+112);

  -- СТРАЙД Плюс (TRM)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'stride-plus-cat-160ml', 'СТРАЙД Плюс для кошек', '160 мл', 'TRM', 3887, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+113);

  -- ЛАКТОБИФАДОЛ ФОРТЕ пробиотик (Компонент)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'laktobifadol-forte-dog-50g', 'ЛАКТОБИФАДОЛ ФОРТЕ пробиотик для собак', '50 г', 'Компонент (Conponent Biotechnologies)', 434, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+114, 'laktobifadol-dog'),
    (v_cat_id, 'laktobifadol-forte-cat-50g', 'ЛАКТОБИФАДОЛ ФОРТЕ пробиотик для кошек', '50 г', 'Компонент (Conponent Biotechnologies)', 434, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+115, 'laktobifadol-cat');

  -- ЭНТЕРОЗОО суспензия
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'enterozoo-suspension-100g', 'ЭНТЕРОЗОО суспензия для приема внутрь', '100 г', 'Энтерозоо', 466, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+116);

  -- ВЕДА ДЕНТАВЕДИН (производитель Аписенна по описанию)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'veda-dentavedin-15g', 'ВЕДА ДЕНТАВЕДИН', '15 г', 'Аписенна (Apicenna)', 221, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+117);

  -- АПИСЕННА ЗУБАСТИК
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'apicenna-zubastik-gel-30ml', 'АПИСЕННА ЗУБАСТИК гель', '30 мл', 'Аписенна (Apicenna)', 348, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+118, 'apicenna-zubastik-gel'),
    (v_cat_id, 'apicenna-zubastik-spray-30ml', 'АПИСЕННА ЗУБАСТИК спрей', '30 мл', 'Аписенна (Apicenna)', 493, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+119, 'apicenna-zubastik-spray');

  -- ВЕДА MY TOTEM ORALVET
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'veda-my-totem-oralvet-40ml', 'ВЕДА MY TOTEM ORALVET гель для зубов и полости рта собак и кошек', '40 мл', 'Веда (Veda)', 414, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+120);

  -- ЦИТОДЕРМ капли (Неотерика)
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, color, sort_order)
  VALUES
    (v_cat_id, 'citoderm-drops-up-to-10kg-4pip', 'ЦИТОДЕРМ Капли дерматологические для кошек и собак, до 10 кг', 'уп-ка 4 пип.', 'Неотерика (Neoterica)', 840, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+121);

  -- АПИСЕННА РАНОСАН
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'apicenna-ranosan-powder-5g', 'АПИСЕННА РАНОСАН порошок для наружного применения', '5 г', 'Аписенна (Apicenna)', 342, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+122, 'apicenna-ranosan-powder'),
    (v_cat_id, 'apicenna-ranosan-ointment-10g', 'АПИСЕННА РАНОСАН мазь для наружного применения', '10 г', 'Аписенна (Apicenna)', 339, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', v_sort+123, 'apicenna-ranosan-ointment');

  -- ПЕТТРИК консервы
  INSERT INTO pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, color, sort_order, group_key)
  VALUES
    (v_cat_id, 'pettric-tuna-lucian-sauce-70g', 'ПЕТТРИК (PETTRIC) Original Taste консервы для кошек Тунец с луцианом в соусе', '70 г', 'Петтрик (Pettric)', 129, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+124, 'pettric-tuna-lucian'),
    (v_cat_id, 'pettric-tuna-salmon-sauce-70g', 'ПЕТТРИК (PETTRIC) Original Taste консервы для кошек Тунец с лососем в соусе', '70 г', 'Петтрик (Pettric)', 129, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+125, 'pettric-tuna-salmon'),
    (v_cat_id, 'pettric-tuna-chicken-sauce-70g', 'ПЕТТРИК (PETTRIC) Original Taste консервы для кошек Тунец с курицей в соусе', '70 г', 'Петтрик (Pettric)', 129, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', v_sort+126, 'pettric-tuna-chicken');

END $$;
