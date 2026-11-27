/*
# Customer accounts and profiles

1. New Tables
- `customer_profiles`: one row per registered customer, linked to their sign-in account.
  - `user_id` (uuid, primary key): the customer's account. Defaults to the signed-in user.
  - `full_name` (text, up to 100 characters)
  - `phone` (text, up to 20 characters)
  - `delivery_address` (text, up to 300 characters)
  - `created_at`, `updated_at` (timestamps)

2. Security
- Row level security is enabled.
- A signed-in customer can read, create and update only their own profile. Profiles cannot be deleted from the app.
- Administrators can read all customer profiles (for support and order handling). They cannot change them.
- Visitors who are not signed in have no access.

3. Important Notes
- Profiles are created the first time a customer saves their details.
*/

CREATE TABLE IF NOT EXISTS customer_profiles (
  user_id uuid PRIMARY KEY DEFAULT auth.uid() REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name text NOT NULL DEFAULT '' CHECK (char_length(full_name) <= 100),
  phone text NOT NULL DEFAULT '' CHECK (char_length(phone) <= 20),
  delivery_address text NOT NULL DEFAULT '' CHECK (char_length(delivery_address) <= 300),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE customer_profiles ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE ON customer_profiles TO authenticated;

DROP POLICY IF EXISTS "Customers can read own profile" ON customer_profiles;
CREATE POLICY "Customers can read own profile" ON customer_profiles FOR SELECT
TO authenticated USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Customers can create own profile" ON customer_profiles;
CREATE POLICY "Customers can create own profile" ON customer_profiles FOR INSERT
TO authenticated WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Customers can update own profile" ON customer_profiles;
CREATE POLICY "Customers can update own profile" ON customer_profiles FOR UPDATE
TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Admins can read customer profiles" ON customer_profiles;
CREATE POLICY "Admins can read customer profiles" ON customer_profiles FOR SELECT
TO authenticated USING (EXISTS (SELECT 1 FROM admin_users WHERE admin_users.user_id = auth.uid()));
