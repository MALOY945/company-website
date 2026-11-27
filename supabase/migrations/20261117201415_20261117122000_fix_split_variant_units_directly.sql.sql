/*
# Fix duplicated unit suffixes directly

Plain-English summary
Corrects the four newly split volume rows where the unit was repeated, such as `75 мл мл`.

## 1. Modified records
- Only weights ending in a duplicated `мл` suffix are changed to a single `мл` suffix.
- No prices, photos, stock, SKUs or group assignments are changed.

## 2. Security
- No policies, grants or access rules are changed.

## 3. Important notes
- The update is idempotent because corrected rows no longer contain the duplicated text.
*/

UPDATE public.pet_products
SET weight = replace(weight, ' мл мл', ' мл'),
    updated_at = now()
WHERE weight LIKE '% мл мл';