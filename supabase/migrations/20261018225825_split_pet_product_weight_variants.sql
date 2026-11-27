/*
# Split pet products into separate weight variants

1. Modified table
- `pet_products.price` is now nullable so a catalog variant can intentionally be listed without a price until the store team adds one.
- Existing products with multiple package sizes keep the current price on the smallest package size.
- Their subtitle is narrowed to one package size.

2. New catalog rows
- Adds separate rows for every larger weight or package size that previously appeared in the same product subtitle.
- New larger-size rows have `price = NULL` and retain the same manufacturer, badge, rating, and visual styling as the smaller variant.

3. Security
- Keeps the existing public read policy for active products.
- Keeps all browser catalog writes closed.

4. Important notes
- This migration is additive and safe to re-run.
- No existing product rows are deleted.
- A missing price is intentional and represents a variant awaiting a store price.
*/

ALTER TABLE public.pet_products
  ALTER COLUMN price DROP NOT NULL;

UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-indoor-appetite-control';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-indoor-long-hair';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-digestive-care';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-urinary-care';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-siberian-adult';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-sphynx-adult';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-siamese-adult';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-indoor-7-plus';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-hair-skin-care';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-indoor-27';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'royal-canin-sterilised-7-plus';
UPDATE public.pet_products SET subtitle = '0,400 кг', updated_at = now() WHERE slug = 'blitz-sensitive';

INSERT INTO public.pet_products (category_id, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT p.category_id, v.slug, p.name, v.subtitle, p.manufacturer, NULL, p.badge, p.rating, p.color, p.sort_order + v.sort_offset
FROM public.pet_products p
JOIN (VALUES
  ('royal-canin-indoor-appetite-control', 'royal-canin-indoor-appetite-control-2kg', '2,000 кг', 100),
  ('royal-canin-indoor-long-hair', 'royal-canin-indoor-long-hair-2kg', '2 кг', 100),
  ('royal-canin-digestive-care', 'royal-canin-digestive-care-2kg', '2 кг', 100),
  ('royal-canin-digestive-care', 'royal-canin-digestive-care-10kg', '10 кг', 101),
  ('royal-canin-urinary-care', 'royal-canin-urinary-care-2kg', '2,000 кг', 100),
  ('royal-canin-siberian-adult', 'royal-canin-siberian-adult-2kg', '2 кг', 100),
  ('royal-canin-sphynx-adult', 'royal-canin-sphynx-adult-2kg', '2 кг', 100),
  ('royal-canin-siamese-adult', 'royal-canin-siamese-adult-2kg', '2 кг', 100),
  ('royal-canin-indoor-7-plus', 'royal-canin-indoor-7-plus-1-5kg', '1,500 кг', 100),
  ('royal-canin-hair-skin-care', 'royal-canin-hair-skin-care-2kg', '2 кг', 100),
  ('royal-canin-hair-skin-care', 'royal-canin-hair-skin-care-10kg', '10 кг', 101),
  ('royal-canin-indoor-27', 'royal-canin-indoor-27-2kg', '2 кг', 100),
  ('royal-canin-sterilised-7-plus', 'royal-canin-sterilised-7-plus-1-5kg', '1,500 кг', 100),
  ('royal-canin-sterilised-7-plus', 'royal-canin-sterilised-7-plus-3-5kg', '3,500 кг', 101),
  ('blitz-sensitive', 'blitz-sensitive-1-8kg', '1,8 кг', 100)
) AS v(base_slug, slug, subtitle, sort_offset) ON p.slug = v.base_slug
ON CONFLICT (slug) DO UPDATE SET
  subtitle = EXCLUDED.subtitle,
  price = NULL,
  updated_at = now();