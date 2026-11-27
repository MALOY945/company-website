/*
# Product stock levels and admin product creation

1. Modified Tables
- `pet_products`: new column `stock_quantity` (whole number, optional). An empty value means stock is not tracked yet
  and the product is shown as available. A number of 0 means the product is out of stock. Negative numbers are rejected.

2. Security
- Administrators (accounts listed in `admin_users`) can insert new rows into `pet_products`.
- Visitors and non-admin accounts still cannot insert, update or delete products; the existing closed policies stay in place.

3. Important Notes
- Existing products keep an empty stock value until the owner sets a number for them.
*/

ALTER TABLE pet_products ADD COLUMN IF NOT EXISTS stock_quantity integer;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'pet_products_stock_quantity_check') THEN
    ALTER TABLE pet_products ADD CONSTRAINT pet_products_stock_quantity_check CHECK (stock_quantity IS NULL OR stock_quantity >= 0);
  END IF;
END $$;

DROP POLICY IF EXISTS "Admins can insert products" ON pet_products;
CREATE POLICY "Admins can insert products" ON pet_products FOR INSERT
TO authenticated
WITH CHECK (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()));
