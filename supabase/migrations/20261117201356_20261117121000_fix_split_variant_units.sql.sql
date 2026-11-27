/*
# Fix duplicated units on split volume variants

Plain-English summary
Removes a duplicated unit suffix created on the last volume of split variants, for example changing `200 мл мл` to `200 мл`.

## 1. Modified records
- Only product weight text ending with the same unit twice is corrected.
- Prices, photos, stock, SKUs, groups and all other product fields remain unchanged.

## 2. Security
- No policies, grants or access rules are changed.

## 3. Important notes
- The update is idempotent because corrected values no longer match the duplicate-unit pattern.
*/

UPDATE public.pet_products
SET weight = regexp_replace(weight, '[[:space:]]+(мл|л|г|кг|шт\\.?)[[:space:]]+\\1$', ' \\1'),
    updated_at = now()
WHERE weight ~ '[[:space:]]+(мл|л|г|кг|шт\\.?)[[:space:]]+\\1$';