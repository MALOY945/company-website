/*
# Fix Blitz weight variant grouping

1. Corrected rows
- Corrects the two newly added Blitz base rows so their slugs identify the 0,400 kg variants.
- Assigns the shared group keys for duck and salmon recipes.

2. New rows
- Adds the missing 1,8 kg duck and salmon variants.
- Both larger variants intentionally have `price = NULL`.

3. Security
- Keeps the existing catalog RLS and public read policy unchanged.

4. Important notes
- This migration only corrects the newly added Blitz catalog entries.
- It is safe to re-run and does not delete data.
*/

UPDATE public.pet_products
SET slug = 'blitz-sensitive-duck-400', group_key = 'blitz-sensitive-duck', updated_at = now()
WHERE slug = 'blitz-sensitive-duck' AND group_key = 'blitz-sensitive-duck-400';

UPDATE public.pet_products
SET slug = 'blitz-sensitive-salmon-400', group_key = 'blitz-sensitive-salmon', updated_at = now()
WHERE slug = 'blitz-sensitive-salmon' AND group_key = 'blitz-sensitive-salmon-400';

INSERT INTO public.pet_products (category_id, group_key, slug, name, subtitle, manufacturer, price, badge, rating, color, sort_order)
SELECT c.id, v.group_key, v.slug, v.name, v.subtitle, v.manufacturer, NULL, NULL, 5.0, v.color, v.sort_order
FROM public.pet_categories c
CROSS JOIN (VALUES
  ('blitz-sensitive-duck', 'blitz-sensitive-duck-1800', 'БЛИТЦ BLITZ Sensitive сухой корм для стерилизованных кошек', 'Утка · 1,8 кг', 'Блитц (Blitz)', 'from-[#f5d9c9] to-[#fff4ec]', 148),
  ('blitz-sensitive-salmon', 'blitz-sensitive-salmon-1800', 'БЛИТЦ BLITZ Sensitive сухой корм для стерилизованных кошек', 'Лосось · 1,8 кг', 'Блитц (Blitz)', 'from-[#f5d9c9] to-[#fff4ec]', 155)
) AS v(group_key, slug, name, subtitle, manufacturer, color, sort_order)
WHERE c.slug = 'cats'
ON CONFLICT (slug) DO NOTHING;