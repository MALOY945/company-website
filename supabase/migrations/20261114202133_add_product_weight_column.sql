/*
# Add weight column to pet products

Plain-English summary
Every product gets a new "weight" value. For food (cans, pouches, sachets, lamister packs) it is the package weight or volume, for beds and mats the size, and for bowls the volume. The value is taken from the existing details text, so nothing is retyped by hand.

## 1. Modified tables
- `pet_products`: new nullable column `weight` (text).

## 2. Backfill rule
- The last part of `subtitle` (the text after the final " · ") is copied into `weight`
  when it contains a digit (e.g. "85 г", "0.4 кг", "300 мл", "37×19×23 см") or is one of the size words
  "Малая", "Средняя", "Большая".
- Descriptive subtitles without a measure (e.g. "Утка и индейка", "Из норки") are left NULL.
- Rows that already have a weight are not changed.

## 3. Security
- No new table and no policy changes. The existing public read access covers the new column.

## 4. Notes
- Products added later through the admin screens will have no weight until it is set.
*/

ALTER TABLE pet_products ADD COLUMN IF NOT EXISTS weight text;

UPDATE pet_products
SET weight = NULLIF(trim(regexp_replace(subtitle, '^.*·\s*', '')), '')
WHERE weight IS NULL
  AND (
    regexp_replace(subtitle, '^.*·\s*', '') ~ '\d'
    OR trim(regexp_replace(subtitle, '^.*·\s*', '')) IN ('Малая', 'Средняя', 'Большая')
  );
