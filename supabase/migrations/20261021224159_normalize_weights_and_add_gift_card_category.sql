-- 1. Create "Подарочные карты" category
INSERT INTO pet_categories (id, slug, name, product_count_label, icon, tone, sort_order)
VALUES (
  'c0ffee00-0000-0000-0000-000000000001',
  'gift-cards',
  'Подарочные карты',
  '3 товаров',
  '🎁',
  'bg-[#fff0e6]',
  10
)
ON CONFLICT (slug) DO NOTHING;

-- 2. Reassign gift card products to the new category
UPDATE pet_products
SET category_id = 'c0ffee00-0000-0000-0000-000000000001'
WHERE name ILIKE '%подарочный сертификат%';

-- 3. Normalize weight formats in subtitles
-- Pattern: "X,000 кг" where X >= 1 → "X кг" (remove trailing zeros for whole kg)
UPDATE pet_products
SET subtitle = regexp_replace(
  subtitle,
  '([1-9][0-9]*),000\s*кг',
  '\1 кг',
  'g'
)
WHERE subtitle ~ '[1-9][0-9]*,000\s*кг';

-- Pattern: "X,Y00 кг" where X >= 1, Y != 0 → "X,Y кг" (trim trailing zero after first decimal)
-- e.g. "1,500 кг" → "1,5 кг", "2,500 кг" → "2,5 кг", "3,500 кг" → "3,5 кг", "4,500 кг" → "4,5 кг"
UPDATE pet_products
SET subtitle = regexp_replace(
  subtitle,
  '([1-9][0-9]*),([1-9])00\s*кг',
  '\1,\2 кг',
  'g'
)
WHERE subtitle ~ '[1-9][0-9]*,[1-9]00\s*кг';

-- Pattern: "X,YY0 кг" where X >= 1 → "X,YY кг" (trim trailing zero, e.g. "1,400 кг" → "1,4 кг")
UPDATE pet_products
SET subtitle = regexp_replace(
  subtitle,
  '([1-9][0-9]*),([0-9][1-9])0\s*кг',
  '\1,\2 кг',
  'g'
)
WHERE subtitle ~ '[1-9][0-9]*,[0-9][1-9]0\s*кг';
