/*
# Split products with multiple simple volumes into selectable variants

Plain-English summary
Products whose weight field contains several alternative volumes separated by a slash are split into separate catalog rows. The rows keep the same product name and share one group, so the shop shows one product with selectable volume options while the admin panel can store a separate photo and price for every volume.

## 1. Modified records
- The original row keeps the first volume, keeps its current price and receives a stable group key.
- Its description is cleared because the volume is now shown from the dedicated weight field.

## 2. New records
- A new row is added for every remaining volume.
- New variants inherit the category, name, manufacturer, rating, visual style and active status.
- New variants start without a price, old price, stock count or photo so the store team can fill them in separately.
- Each new row receives its own generated SKU.

## 3. Security
- No policies, grants or access rules are changed.
- Existing public read and administrator write rules continue to apply.

## 4. Important notes
- Only simple alternatives such as `30 / 75 / 200 мл` are split.
- Dimensions such as `100/500 мм`, combined measurements such as `6 л / 1,5 кг`, and ranges such as `30-45 / 33-54 см` are left unchanged.
- The migration is safe to run again because the original rows no longer match the multi-volume pattern and inserted slugs are conflict-safe.
*/

WITH candidates AS (
  SELECT
    p.id,
    p.slug,
    COALESCE(p.group_key, 'g-' || p.slug) AS variant_group,
    (regexp_match(p.weight, '(кг|мл|шт\\.?|л|г)[[:space:]]*$'))[1] AS unit
  FROM public.pet_products p
  WHERE p.weight ~ '^\\s*[0-9]+([,.][0-9]+)?(\\s*/\\s*[0-9]+([,.][0-9]+)?)+\\s*(мл|л|г|кг|шт\\.?)[[:space:]]*$'
), sizes AS (
  SELECT
    p.*,
    c.variant_group,
    c.unit,
    trim(size_value.value) AS size_value,
    size_value.position
  FROM public.pet_products p
  JOIN candidates c ON c.id = p.id
  CROSS JOIN LATERAL regexp_split_to_table(regexp_replace(p.weight, '\\s*/\\s*', '/', 'g'), '/') WITH ORDINALITY AS size_value(value, position)
  WHERE size_value.position > 1
)
INSERT INTO public.pet_products (
  category_id,
  slug,
  name,
  subtitle,
  manufacturer,
  price,
  old_price,
  badge,
  rating,
  color,
  sort_order,
  is_active,
  group_key,
  weight
)
SELECT
  category_id,
  slug || '-variant-' || position,
  name,
  '',
  manufacturer,
  NULL,
  NULL,
  badge,
  rating,
  color,
  sort_order + position,
  is_active,
  variant_group,
  size_value || ' ' || unit
FROM sizes
ON CONFLICT (slug) DO NOTHING;

WITH candidates AS (
  SELECT
    p.id,
    trim((regexp_split_to_array(regexp_replace(p.weight, '\\s*/\\s*', '/', 'g'), '/'))[1]) || ' ' ||
      (regexp_match(p.weight, '(кг|мл|шт\\.?|л|г)[[:space:]]*$'))[1] AS first_weight,
    COALESCE(p.group_key, 'g-' || p.slug) AS variant_group
  FROM public.pet_products p
  WHERE p.weight ~ '^\\s*[0-9]+([,.][0-9]+)?(\\s*/\\s*[0-9]+([,.][0-9]+)?)+\\s*(мл|л|г|кг|шт\\.?)[[:space:]]*$'
)
UPDATE public.pet_products p
SET weight = c.first_weight,
    group_key = c.variant_group,
    subtitle = '',
    updated_at = now()
FROM candidates c
WHERE p.id = c.id;