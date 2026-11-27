/*
# Let products belong to several categories

Products can now be listed in more than one category, for example a shampoo for both cats and dogs.

1. New Table
- `pet_product_categories`: one row per (product, category) pair.
  - `product_id` references the product, removed automatically if the product is deleted.
  - `category_id` references the category, removed automatically if the category is deleted.
  - The pair is the primary key, so a product cannot be linked to the same category twice.

2. Existing Data
- Every product's current category (`pet_products.category_id`) is copied into the new table, so nothing changes for existing products.
- Products whose name or description mention both cats and dogs are linked to both the cats and the dogs categories.

3. Security
- Row level security is enabled.
- Anyone (anon and signed-in users) can read the links, because the catalog is public.
- Only signed-in admins can add or remove links. Nobody can change links through any other route.
- Grants: SELECT for anon and authenticated; INSERT and DELETE for authenticated only.

4. Notes
- `pet_products.category_id` stays in place as the primary category. It is not removed.
- The migration is safe to re-run: all inserts ignore rows that already exist.
*/

CREATE TABLE IF NOT EXISTS pet_product_categories (
  product_id uuid NOT NULL REFERENCES pet_products(id) ON DELETE CASCADE,
  category_id uuid NOT NULL REFERENCES pet_categories(id) ON DELETE CASCADE,
  PRIMARY KEY (product_id, category_id)
);

CREATE INDEX IF NOT EXISTS pet_product_categories_category_id_idx ON pet_product_categories (category_id);

ALTER TABLE pet_product_categories ENABLE ROW LEVEL SECURITY;

GRANT SELECT ON pet_product_categories TO anon, authenticated;
GRANT INSERT, DELETE ON pet_product_categories TO authenticated;

DROP POLICY IF EXISTS "Public can read product category links" ON pet_product_categories;
CREATE POLICY "Public can read product category links"
ON pet_product_categories FOR SELECT
TO anon, authenticated
USING (true);

DROP POLICY IF EXISTS "Admins can add product category links" ON pet_product_categories;
CREATE POLICY "Admins can add product category links"
ON pet_product_categories FOR INSERT
TO authenticated
WITH CHECK (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()));

DROP POLICY IF EXISTS "Admins can remove product category links" ON pet_product_categories;
CREATE POLICY "Admins can remove product category links"
ON pet_product_categories FOR DELETE
TO authenticated
USING (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()));

INSERT INTO pet_product_categories (product_id, category_id)
SELECT id, category_id FROM pet_products WHERE category_id IS NOT NULL
ON CONFLICT DO NOTHING;

INSERT INTO pet_product_categories (product_id, category_id)
SELECT p.id, c.id
FROM pet_products p
CROSS JOIN pet_categories c
WHERE c.slug IN ('cats', 'dogs')
  AND p.category_id IN (SELECT id FROM pet_categories WHERE slug IN ('cats', 'dogs'))
  AND (p.name ~* 'кошк|кошек|кошач|\yкот\y|котов|котят|\yкота\y' OR p.subtitle ~* 'кошк|кошек|кошач|\yкот\y|котов|котят|\yкота\y')
  AND (p.name ~* 'собак|щенк|\yпес\y|\yпёс' OR p.subtitle ~* 'собак|щенк|\yпес\y|\yпёс')
ON CONFLICT DO NOTHING;
