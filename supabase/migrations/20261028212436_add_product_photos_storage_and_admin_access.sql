/*
# Product photos, storage bucket and admin access

1. Modified Tables
- `pet_products`: new nullable column `image_url` (text) holding the public address of the product photo.

2. New Tables
- `admin_users`: one row per store administrator. `user_id` references the sign-in account in `auth.users`.
  Rows are added manually by the store owner; the app never writes to this table.

3. Storage
- New public bucket `product-images` for product photos. Accepts JPEG, PNG and WebP files up to 5 MB.
- Anyone can view photos. Only administrators can upload them.

4. Security
- `admin_users` has RLS enabled; a signed-in user can read only their own row.
- `pet_products` gets an extra UPDATE policy that lets administrators change products. The existing closed-to-everyone
  policies stay in place, so visitors and non-admin accounts still cannot modify products.
- Administrators can insert objects into the `product-images` bucket; no delete or overwrite permission is granted.

5. Important Notes
- No administrators are created by this migration. The owner must be added to `admin_users` before the admin area works.
- Existing products keep their colour placeholder until a photo is uploaded.
*/

ALTER TABLE pet_products ADD COLUMN IF NOT EXISTS image_url text;

CREATE TABLE IF NOT EXISTS admin_users (
  user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE admin_users ENABLE ROW LEVEL SECURITY;

GRANT SELECT ON admin_users TO authenticated;

DROP POLICY IF EXISTS "Admins can read own admin row" ON admin_users;
CREATE POLICY "Admins can read own admin row" ON admin_users FOR SELECT
TO authenticated USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Admins can update product photos" ON pet_products;
CREATE POLICY "Admins can update product photos" ON pet_products FOR UPDATE
TO authenticated
USING (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()))
WITH CHECK (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()));

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES ('product-images', 'product-images', true, 5242880, ARRAY['image/jpeg', 'image/png', 'image/webp'])
ON CONFLICT (id) DO UPDATE SET
  public = true,
  file_size_limit = EXCLUDED.file_size_limit,
  allowed_mime_types = EXCLUDED.allowed_mime_types;

DROP POLICY IF EXISTS "Product images are publicly readable" ON storage.objects;
CREATE POLICY "Product images are publicly readable" ON storage.objects FOR SELECT
TO anon, authenticated
USING (bucket_id = 'product-images');

DROP POLICY IF EXISTS "Admins can upload product images" ON storage.objects;
CREATE POLICY "Admins can upload product images" ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (
  bucket_id = 'product-images'
  AND EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid())
);
