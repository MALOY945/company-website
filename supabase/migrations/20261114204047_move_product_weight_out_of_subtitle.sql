/*
# Move weight out of product descriptions

Plain-English summary
The weight, volume or size of each product now lives only in its own "weight" field. This migration removes that part from the short description (subtitle) so it is not shown twice.

## 1. Products without a weight yet
- If a description contains a measure segment (for example "10 мм × 20–30 см · Красный" or "6 л · Крупная крошка"), that segment is copied into `weight` and removed from the description. The other parts of the description are kept in their original order.

## 2. Products with a weight already set
- When the description equals the weight, or ends with " · <weight>", that trailing weight text is removed. Other description text is not changed.

## 3. Security
- No table, column type, policy or grant changes.

## 4. Notes
- Rows with no measure in their description are not changed.
- Only the descriptive text of `subtitle` is modified; product names and prices are untouched.
*/

WITH split AS (
  SELECT p.id, s.seg, s.ord
  FROM pet_products p
  CROSS JOIN LATERAL unnest(string_to_array(p.subtitle, ' · ')) WITH ORDINALITY AS s(seg, ord)
  WHERE p.weight IS NULL
),
picked AS (
  SELECT DISTINCT ON (id) id, seg AS w, ord AS w_ord
  FROM split
  WHERE seg ~ '^\d.*(г|кг|гр|мл|л|см|мм|шт|таб)\.?$'
  ORDER BY id, ord
),
rests AS (
  SELECT s.id, string_agg(s.seg, ' · ' ORDER BY s.ord) AS rest
  FROM split s
  JOIN picked k ON k.id = s.id AND k.w_ord <> s.ord
  GROUP BY s.id
)
UPDATE pet_products p
SET weight = k.w,
    subtitle = COALESCE(r.rest, '')
FROM picked k
LEFT JOIN rests r ON r.id = k.id
WHERE p.id = k.id;

UPDATE pet_products
SET subtitle = CASE
  WHEN subtitle = weight THEN ''
  ELSE left(subtitle, length(subtitle) - length(' · ' || weight))
END
WHERE weight IS NOT NULL
  AND (subtitle = weight OR right(subtitle, length(' · ' || weight)) = ' · ' || weight);
