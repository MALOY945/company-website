/*
# Add article number (SKU) to every product

Plain-English summary
Each product now has its own unique article number (артикул), for example KT-00001. Numbers are assigned to all existing products, and new products added later automatically receive the next free number.

## 1. Modified tables
- `pet_products`: new column `sku` (text, required, unique). Existing products are numbered in catalog order (sort order, then name).

## 2. New objects
- `pet_product_sku_seq`: a counter that hands out the next article number for newly added products. Its value is set past the numbers already in use.

## 3. Security
- No changes to existing policies. The article number can be read like any other product field and cannot be changed from the website, since the website has no permission to update it.
- The website's roles get permission to use the counter, which is required so that adding a product can assign its article number.

## 4. Notes
- Article numbers are not reused and are not changed once assigned.
- Running this migration again does not renumber products that already have an article number.
*/

ALTER TABLE pet_products ADD COLUMN IF NOT EXISTS sku text;

CREATE SEQUENCE IF NOT EXISTS pet_product_sku_seq;

WITH ordered AS (
  SELECT id, row_number() OVER (ORDER BY sort_order, name, id) AS n
  FROM pet_products
  WHERE sku IS NULL
)
UPDATE pet_products p
SET sku = 'KT-' || lpad(o.n::text, 5, '0')
FROM ordered o
WHERE p.id = o.id;

SELECT setval(
  'pet_product_sku_seq',
  GREATEST((SELECT count(*) FROM pet_products), 1),
  (SELECT count(*) FROM pet_products) > 0
);

ALTER TABLE pet_products ALTER COLUMN sku SET DEFAULT 'KT-' || lpad(nextval('pet_product_sku_seq')::text, 5, '0');

ALTER TABLE pet_products ALTER COLUMN sku SET NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS pet_products_sku_key ON pet_products (sku);

GRANT USAGE ON SEQUENCE pet_product_sku_seq TO anon, authenticated;
