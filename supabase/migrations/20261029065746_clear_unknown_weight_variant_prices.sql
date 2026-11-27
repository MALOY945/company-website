UPDATE pet_products
SET price = NULL
WHERE group_key IN (
  'pro-plan-sterilised-senior-turkey',
  'pro-plan-delicate-kitten-turkey',
  'pro-plan-sterilised-adult-salmon',
  'pro-plan-sterilised-adult-sensitive-chicken',
  'pro-plan-sterilised-adult-rabbit',
  'farmina-nd-kitten-ocean-cod',
  'farmina-vet-life-ultrahypo',
  'farmina-vet-life-hepatic',
  'farmina-vet-life-gastrointestinal',
  'farmina-vet-life-struvite-management',
  'farmina-vet-life-struvite',
  'farmina-vet-life-renal'
)
AND sort_order >= 1560;