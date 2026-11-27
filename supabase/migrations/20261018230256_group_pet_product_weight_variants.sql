/*
# Group catalog weight variants into one product card

1. Modified table
- Adds `pet_products.group_key`, a stable catalog group identifier shared by variants of the same product.
- Existing standalone products receive their own group key.
- Products split by package weight now share the smallest-size product's group key.

2. Storefront behavior
- The storefront can show one card per product family.
- Weight buttons can select an individual variant inside that card.
- The smaller variant keeps its existing price; larger variants remain price-free.

3. Security
- Keeps the existing RLS and public read policy for active products.
- No browser write permissions are added.

4. Important notes
- This migration is additive and safe to re-run.
- No product rows are deleted and no prices are changed.
*/

ALTER TABLE public.pet_products
  ADD COLUMN IF NOT EXISTS group_key text;

UPDATE public.pet_products
SET group_key = slug
WHERE group_key IS NULL;

UPDATE public.pet_products
SET group_key = 'royal-canin-indoor-appetite-control'
WHERE slug = 'royal-canin-indoor-appetite-control-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-indoor-long-hair'
WHERE slug = 'royal-canin-indoor-long-hair-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-digestive-care'
WHERE slug IN ('royal-canin-digestive-care-2kg', 'royal-canin-digestive-care-10kg');

UPDATE public.pet_products
SET group_key = 'royal-canin-urinary-care'
WHERE slug = 'royal-canin-urinary-care-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-siberian-adult'
WHERE slug = 'royal-canin-siberian-adult-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-sphynx-adult'
WHERE slug = 'royal-canin-sphynx-adult-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-siamese-adult'
WHERE slug = 'royal-canin-siamese-adult-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-indoor-7-plus'
WHERE slug = 'royal-canin-indoor-7-plus-1-5kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-hair-skin-care'
WHERE slug IN ('royal-canin-hair-skin-care-2kg', 'royal-canin-hair-skin-care-10kg');

UPDATE public.pet_products
SET group_key = 'royal-canin-indoor-27'
WHERE slug = 'royal-canin-indoor-27-2kg';

UPDATE public.pet_products
SET group_key = 'royal-canin-sterilised-7-plus'
WHERE slug IN ('royal-canin-sterilised-7-plus-1-5kg', 'royal-canin-sterilised-7-plus-3-5kg');

UPDATE public.pet_products
SET group_key = 'blitz-sensitive'
WHERE slug = 'blitz-sensitive-1-8kg';

UPDATE public.pet_products
SET group_key = 'best-dinner-hairball-400'
WHERE slug = 'best-dinner-hairball-1500';

UPDATE public.pet_products
SET group_key = 'alpha-pet-hairball-400'
WHERE slug IN ('alpha-pet-hairball-1500', 'alpha-pet-hairball-3000');

CREATE INDEX IF NOT EXISTS pet_products_group_key_idx ON public.pet_products(group_key);
