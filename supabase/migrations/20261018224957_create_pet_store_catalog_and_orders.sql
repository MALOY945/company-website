/*
# Create pet store catalog and order foundation

1. New Tables
- `pet_categories` — public product categories with display names, icons, colors, and sort order.
- `pet_products` — catalog products with names, manufacturers, descriptions, prices, badges, ratings, and category links.
- `pet_orders` — future checkout records with customer contact information, totals, status, and timestamps.
- `pet_order_items` — line items connected to an order and a catalog product, including a price snapshot.

2. Catalog data
- Adds the six store categories used by the KOTЭ storefront.
- Seeds the catalog with the products supplied for the cat section, including Royal Canin, INABA, MPets, Mr.Kranch, Pchelодар, Blitz, treats, and gift certificates.

3. Security
- Enables Row Level Security on every new table.
- Anonymous and authenticated visitors can read categories and products.
- Catalog writes are intentionally closed to browser clients; trusted server-side tools can manage catalog data.
- Orders can be created by the public checkout flow, but order records and items cannot be read, changed, or deleted by browser clients.

4. Important notes
- This migration is additive and safe to re-run.
- No account or user ownership fields are added because the storefront currently has no sign-in screen.
- Prices are stored as numeric values in Russian rubles.
*/

CREATE TABLE IF NOT EXISTS public.pet_categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  name text NOT NULL,
  product_count_label text NOT NULL DEFAULT '',
  icon text NOT NULL DEFAULT 'paw',
  tone text NOT NULL DEFAULT 'coral',
  sort_order integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.pet_products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id uuid NOT NULL REFERENCES public.pet_categories(id) ON DELETE RESTRICT,
  slug text NOT NULL UNIQUE,
  name text NOT NULL,
  subtitle text NOT NULL DEFAULT '',
  manufacturer text,
  price numeric(12,2) NOT NULL CHECK (price >= 0),
  old_price numeric(12,2) CHECK (old_price IS NULL OR old_price >= 0),
  badge text,
  rating numeric(2,1) NOT NULL DEFAULT 5.0 CHECK (rating >= 0 AND rating <= 5),
  color text NOT NULL DEFAULT 'from-[#ffd9ce] to-[#fff1e5]',
  sort_order integer NOT NULL DEFAULT 0,
  is_active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.pet_orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_name text NOT NULL,
  customer_phone text NOT NULL,
  customer_email text,
  delivery_address text NOT NULL,
  total numeric(12,2) NOT NULL CHECK (total >= 0),
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'shipped', 'completed', 'cancelled')),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.pet_order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid NOT NULL REFERENCES public.pet_orders(id) ON DELETE CASCADE,
  product_id uuid NOT NULL REFERENCES public.pet_products(id) ON DELETE RESTRICT,
  product_name text NOT NULL,
  unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0),
  quantity integer NOT NULL CHECK (quantity > 0),
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS pet_products_category_id_idx ON public.pet_products(category_id);
CREATE INDEX IF NOT EXISTS pet_products_active_sort_idx ON public.pet_products(is_active, sort_order);
CREATE INDEX IF NOT EXISTS pet_order_items_order_id_idx ON public.pet_order_items(order_id);

ALTER TABLE public.pet_categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pet_products ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pet_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pet_order_items ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can read pet categories" ON public.pet_categories;
CREATE POLICY "Public can read pet categories" ON public.pet_categories FOR SELECT TO anon, authenticated USING (true);
DROP POLICY IF EXISTS "Catalog category inserts are closed" ON public.pet_categories;
CREATE POLICY "Catalog category inserts are closed" ON public.pet_categories FOR INSERT TO anon, authenticated WITH CHECK (false);
DROP POLICY IF EXISTS "Catalog category updates are closed" ON public.pet_categories;
CREATE POLICY "Catalog category updates are closed" ON public.pet_categories FOR UPDATE TO anon, authenticated USING (false) WITH CHECK (false);
DROP POLICY IF EXISTS "Catalog category deletes are closed" ON public.pet_categories;
CREATE POLICY "Catalog category deletes are closed" ON public.pet_categories FOR DELETE TO anon, authenticated USING (false);

DROP POLICY IF EXISTS "Public can read pet products" ON public.pet_products;
CREATE POLICY "Public can read pet products" ON public.pet_products FOR SELECT TO anon, authenticated USING (is_active = true);
DROP POLICY IF EXISTS "Catalog product inserts are closed" ON public.pet_products;
CREATE POLICY "Catalog product inserts are closed" ON public.pet_products FOR INSERT TO anon, authenticated WITH CHECK (false);
DROP POLICY IF EXISTS "Catalog product updates are closed" ON public.pet_products;
CREATE POLICY "Catalog product updates are closed" ON public.pet_products FOR UPDATE TO anon, authenticated USING (false) WITH CHECK (false);
DROP POLICY IF EXISTS "Catalog product deletes are closed" ON public.pet_products;
CREATE POLICY "Catalog product deletes are closed" ON public.pet_products FOR DELETE TO anon, authenticated USING (false);

DROP POLICY IF EXISTS "Orders are not publicly readable" ON public.pet_orders;
CREATE POLICY "Orders are not publicly readable" ON public.pet_orders FOR SELECT TO anon, authenticated USING (false);
DROP POLICY IF EXISTS "Public can create pending orders" ON public.pet_orders;
CREATE POLICY "Public can create pending orders" ON public.pet_orders FOR INSERT TO anon, authenticated WITH CHECK (status = 'pending' AND total >= 0);
DROP POLICY IF EXISTS "Orders cannot be changed from browser" ON public.pet_orders;
CREATE POLICY "Orders cannot be changed from browser" ON public.pet_orders FOR UPDATE TO anon, authenticated USING (false) WITH CHECK (false);
DROP POLICY IF EXISTS "Orders cannot be deleted from browser" ON public.pet_orders;
CREATE POLICY "Orders cannot be deleted from browser" ON public.pet_orders FOR DELETE TO anon, authenticated USING (false);

DROP POLICY IF EXISTS "Order items are not publicly readable" ON public.pet_order_items;
CREATE POLICY "Order items are not publicly readable" ON public.pet_order_items FOR SELECT TO anon, authenticated USING (false);
DROP POLICY IF EXISTS "Public can create order items" ON public.pet_order_items;
CREATE POLICY "Public can create order items" ON public.pet_order_items FOR INSERT TO anon, authenticated WITH CHECK (quantity > 0 AND unit_price >= 0 AND EXISTS (SELECT 1 FROM public.pet_orders WHERE pet_orders.id = order_id));
DROP POLICY IF EXISTS "Order items cannot be changed from browser" ON public.pet_order_items;
CREATE POLICY "Order items cannot be changed from browser" ON public.pet_order_items FOR UPDATE TO anon, authenticated USING (false) WITH CHECK (false);
DROP POLICY IF EXISTS "Order items cannot be deleted from browser" ON public.pet_order_items;
CREATE POLICY "Order items cannot be deleted from browser" ON public.pet_order_items FOR DELETE TO anon, authenticated USING (false);

INSERT INTO public.pet_categories (slug, name, product_count_label, icon, tone, sort_order)
VALUES
  ('cats', 'Для кошек', '2 480 товаров', 'cat', 'coral', 1),
  ('dogs', 'Для собак', '3 120 товаров', 'dog', 'yellow', 2),
  ('rodents', 'Грызуны', '860 товаров', 'hamster', 'green', 3),
  ('birds', 'Птицы', '540 товаров', 'bird', 'blue', 4),
  ('aquarium', 'Аквариумистика', '1 020 товаров', 'fish', 'sky', 5),
  ('reptiles', 'Рептилии', '280 товаров', 'turtle', 'olive', 6)
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name,
  product_count_label = EXCLUDED.product_count_label,
  icon = EXCLUDED.icon,
  tone = EXCLUDED.tone,
  sort_order = EXCLUDED.sort_order;

INSERT INTO public.pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT c.id, v.slug, v.name, v.subtitle, v.manufacturer, v.price, v.badge, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('royal-canin-renal-pouch', 'Royal Canin Renal пауч для кошек при почечной недостаточности, паштет', 'Пауч · 85 г', 'Роял Канин (Royal Canin)', 211, 'Хит', 'from-[#ffd9ce] to-[#fff1e5]', 1),
  ('royal-canin-indoor-appetite-control', 'Royal Canin Indoor Appetite Control сухой корм для кошек, склонных к перееданию', '0,400 кг · 2,000 кг', 'Роял Канин (Royal Canin)', 525, NULL, 'from-[#ffe8c8] to-[#fff7e9]', 2),
  ('royal-canin-indoor-long-hair', 'Royal Canin Indoor Long Hair сухой корм для кошек с длинной шерстью', 'Для живущих в помещении · 0,400 кг · 2 кг', 'Роял Канин (Royal Canin)', 717, NULL, 'from-[#f1ddcf] to-[#fff5ec]', 3),
  ('royal-canin-digestive-care', 'Royal Canin Digestive Care сухой корм для кошек, комфортное пищеварение', '0,400 кг · 2 кг · 10 кг', 'Роял Канин (Royal Canin)', 869, NULL, 'from-[#e8f0db] to-[#f8fbf0]', 4),
  ('royal-canin-urinary-care', 'Royal Canin Urinary Care сухой корм для кошек, профилактика МКБ', '0,400 кг · 2,000 кг', 'Роял Канин (Royal Canin)', 869, NULL, 'from-[#dff0ed] to-[#f4fbfa]', 5),
  ('royal-canin-siberian-adult', 'Royal Canin Siberian Adult сухой корм для взрослых сибирских кошек', '0,400 кг · 2 кг', 'Роял Канин (Royal Canin)', 798, NULL, 'from-[#e4e9f5] to-[#f6f7fc]', 6),
  ('royal-canin-sphynx-adult', 'Royal Canin Sphynx Adult сухой корм для взрослых кошек породы сфинкс', 'От 12 месяцев · 0,400 кг · 2 кг', 'Роял Канин (Royal Canin)', 798, NULL, 'from-[#f4ded8] to-[#fff6f3]', 7),
  ('royal-canin-siamese-adult', 'Royal Canin Siamese Adult сухой корм для взрослых сиамских кошек', '0,400 кг · 2 кг', 'Роял Канин (Royal Canin)', 791, 'Хит', 'from-[#e8e0f0] to-[#faf7fd]', 8),
  ('royal-canin-indoor-7-plus', 'Royal Canin Indoor 7+ сухой корм для кошек старше 7 лет', 'Для живущих в помещении · 0,400 кг · 1,500 кг', 'Роял Канин (Royal Canin)', 717, NULL, 'from-[#e5f0d7] to-[#f9fcf1]', 9),
  ('royal-canin-hair-skin-care', 'Royal Canin Hair&Skin Care сухой корм для кошек с чувствительной кожей', '0,400 кг · 2 кг · 10 кг', 'Роял Канин (Royal Canin)', 869, NULL, 'from-[#f8e7cb] to-[#fff9ed]', 10),
  ('royal-canin-indoor-27', 'Royal Canin Indoor 27 сухой корм для кошек, живущих в помещении', '0,400 кг · 2 кг', 'Роял Канин (Royal Canin)', 717, NULL, 'from-[#d9e9f0] to-[#f4fbfd]', 11),
  ('royal-canin-sterilised-7-plus', 'Royal Canin Sterilised 7+ сухой корм для стерилизованных кошек', '0,400 кг · 1,500 кг · 3,500 кг', 'Роял Канин (Royal Canin)', 691, 'Новинка', 'from-[#f1e4d3] to-[#fffaf1]', 12),
  ('inaba-toromi-milky-maguro', 'INABA Toromi Milky консервы для кошек: тунец Магуро и куриное филе', 'Сурими в овсяном молоке · 80 г', 'Инаба (Inaba)', 215, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', 13),
  ('inaba-toromi-milky-katsuo', 'INABA Toromi Milky консервы для кошек: тунец Кацуо и куриное филе', 'Кацуобуси в овсяном молоке · 80 г', 'Инаба (Inaba)', 215, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', 14),
  ('inaba-toromi-milky-scallop', 'INABA Toromi Milky консервы для кошек: тунец Магуро и гребешок', 'Куриное филе в овсяном молоке · 80 г', 'Инаба (Inaba)', 215, 'Новинка', 'from-[#dcecf4] to-[#f6fbfe]', 15),
  ('mpets-reusable-pad-xl', 'Mpets Пеленка многоразовая впитывающая, размер 4 XL 72×115', 'Серая', 'MPets', 2264, 'Новинка', 'from-[#dce5e4] to-[#f6fbfa]', 16),
  ('mpets-reusable-pad-l', 'Mpets Пеленка многоразовая впитывающая, размер 3 L 68×100', 'Серая', 'MPets', 1922, 'Новинка', 'from-[#dce5e4] to-[#f6fbfa]', 17),
  ('mpets-reusable-pad-m', 'Mpets Пеленка многоразовая впитывающая, размер 2 M 60×85', 'Серая', 'MPets', 1495, 'Новинка', 'from-[#dce5e4] to-[#f6fbfa]', 18),
  ('mpets-reusable-pad-s', 'Mpets Пеленка многоразовая впитывающая, размер 1 S 45×60', 'Серая', 'MPets', 844, 'Новинка', 'from-[#dce5e4] to-[#f6fbfa]', 19),
  ('mpets-keep-calm', 'Mpets Keep Calm успокаивающий феромон для кошек', 'Флакон 48 мл и диффузор', 'MPets', 2563, 'Новинка', 'from-[#e8def0] to-[#fbf7fd]', 20),
  ('mpets-finger-toothbrush', 'Mpets Зубная щетка-напальчник 360 градусов', '2×2×4,2 см · 2 шт. в упаковке', 'MPets', 317, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', 21),
  ('mpets-dental-whitening', 'Mpets Зубная паста DENTAL отбеливающая для собак и кошек', 'Зеленый чай и мята · 100 мл', 'MPets', 430, 'Новинка', 'from-[#e4f0dc] to-[#f7fbf2]', 22),
  ('mpets-dental-sensitive', 'Mpets Зубная паста DENTAL для чувствительных десен', 'Тунец · 100 мл', 'MPets', 430, NULL, 'from-[#e4f0dc] to-[#f7fbf2]', 23),
  ('sv-inflatable-collar-l', 'СВ Воротник защитный надувной для кошек и собак L', 'Обхват шеи 33–46 см', 'СВ', 1298, NULL, 'from-[#dceaf3] to-[#f5fbff]', 24),
  ('sv-inflatable-collar-s', 'СВ Воротник защитный надувной для кошек и собак S', 'Обхват шеи 15–25 см', 'СВ', 1096, NULL, 'from-[#dceaf3] to-[#f5fbff]', 25),
  ('sv-inflatable-collar-m', 'СВ Воротник защитный надувной для кошек и собак M', 'Обхват шеи 22–33 см', 'СВ', 1120, 'Новинка', 'from-[#dceaf3] to-[#f5fbff]', 26),
  ('mr-kranch-bamboo-bowl-860', 'МИСТЕР КРАНЧ Миска Bamboo керамическая на бамбуковой подставке', 'Сливочная · 860 мл', 'Мистер Кранч (Mr.Kranch)', 1108, 'Новинка', 'from-[#f0e0ca] to-[#fff8ed]', 27),
  ('mr-kranch-bamboo-bowl-470', 'МИСТЕР КРАНЧ Миска Bamboo керамическая на бамбуковой подставке', 'Сливочная · 470 мл', 'Мистер Кранч (Mr.Kranch)', 805, 'Новинка', 'from-[#f0e0ca] to-[#fff8ed]', 28),
  ('pchelодар-anti-tangle', 'ПЧЕЛОДАР Антиколтун спрей для распутывания шерсти животных', '125 мл', 'Пчелодар', 362, NULL, 'from-[#f1e2c8] to-[#fff9ed]', 29),
  ('blitz-sensitive', 'БЛИТЦ Sensitive сухой корм для взрослых кошек с чувствительным пищеварением', 'С ягненком · 0,400 кг · 1,8 кг', 'Блитц (Blitz)', 291, NULL, 'from-[#f5d9c9] to-[#fff4ec]', 30),
  ('gift-certificate-5000', 'Подарочный сертификат на 5000 ₽', 'Электронный сертификат', NULL, 5000, NULL, 'from-[#ffd7c6] to-[#fff0e8]', 31),
  ('gift-certificate-3000', 'Подарочный сертификат на 3000 ₽', 'Электронный сертификат', NULL, 3000, NULL, 'from-[#ffd7c6] to-[#fff0e8]', 32),
  ('gift-certificate-2000', 'Подарочный сертификат на 2000 ₽', 'Электронный сертификат', NULL, 2000, NULL, 'from-[#ffd7c6] to-[#fff0e8]', 33),
  ('titbit-tasty-mix', 'ТИТБИТ Вкусный микс 3 вида лакомств для кошек', 'Мусс и коктейли · 45 г', 'Тит Бит (Tit Bit)', 156, 'Новинка', 'from-[#f5e5be] to-[#fff9e7]', 34),
  ('mpets-eco-pads', 'Mpets Пеленки ECO из бамбукового волокна', '60×60 · 50 шт. в упаковке', 'MPets', 1537, 'Новинка', 'from-[#dcefdc] to-[#f6fcf4]', 35),
  ('mpets-easy-fix-pads', 'Mpets Пеленки EASY FIX с фиксирующими полосками', '90×60 · 30 шт. в упаковке', 'MPets', 1309, 'Новинка', 'from-[#dcefdc] to-[#f6fcf4]', 36)
) AS v(slug, name, subtitle, manufacturer, price, badge, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO UPDATE SET
  name = EXCLUDED.name,
  subtitle = EXCLUDED.subtitle,
  manufacturer = EXCLUDED.manufacturer,
  price = EXCLUDED.price,
  badge = EXCLUDED.badge,
  color = EXCLUDED.color,
  sort_order = EXCLUDED.sort_order,
  category_id = EXCLUDED.category_id,
  updated_at = now();