/*
# Soft-delete products so admins can restore them

1. Modified Tables
- `pet_products`: new column `deleted_at` (timestamp, optional). A non-empty value marks the product
  as moved to the "Удаленные товары" bin; an empty value means the product is live.

2. Security
- Public catalog readers (anon and authenticated) now only see products that are active AND not deleted.
- Signed-in admins get a read policy to see every product, including deleted ones.
- Moving a product to the bin and restoring it are ordinary updates, covered by the existing
  "Admins can update product photos" policy. No row is ever destroyed, so order history stays intact.
*/

ALTER TABLE pet_products ADD COLUMN IF NOT EXISTS deleted_at timestamptz;

DROP POLICY IF EXISTS "Public can read pet products" ON pet_products;
CREATE POLICY "Public can read pet products" ON pet_products FOR SELECT
TO anon, authenticated
USING (is_active = true AND deleted_at IS NULL);

DROP POLICY IF EXISTS "Admins can read all products" ON pet_products;
CREATE POLICY "Admins can read all products" ON pet_products FOR SELECT
TO authenticated
USING (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()));

CREATE INDEX IF NOT EXISTS pet_products_deleted_at_idx ON pet_products (deleted_at);
