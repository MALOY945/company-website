export type Product = {
  id: string | number;
  groupKey?: string;
  name: string;
  subtitle: string;
  sku?: string;
  manufacturer?: string;
  weight?: string;
  price: number | null;
  oldPrice?: number;
  categories: string[];
  color: string;
  imageUrl?: string;
  stock?: number | null;
  rating: number;
  variants?: Product[];
};

function fallbackGroupBase(product: Product) {
  return [
    product.name.trim().toLocaleLowerCase('ru-RU'),
    (product.manufacturer ?? '').trim().toLocaleLowerCase('ru-RU'),
    [...product.categories].sort().join('|').toLocaleLowerCase('ru-RU'),
  ].join('::');
}

export function groupProducts(items: Product[]) {
  const groups = new Map<string, Product>();
  const fallbackBuckets = new Map<string, Product[]>();

  const addToGroup = (key: string, product: Product) => {
    const current = groups.get(key);
    if (current) {
      current.variants = [...(current.variants ?? [current]), product];
      return;
    }
    groups.set(key, { ...product, groupKey: key, variants: [product] });
  };

  items.forEach((product) => {
    if (product.groupKey) {
      addToGroup(product.groupKey, product);
      return;
    }

    const base = fallbackGroupBase(product);
    fallbackBuckets.set(base, [...(fallbackBuckets.get(base) ?? []), product]);
  });

  fallbackBuckets.forEach((bucket, base) => {
    const distinctSizes = new Set(bucket.map((product) => product.weight?.trim() ?? ''));
    if (bucket.length > 1 && distinctSizes.size > 1) {
      bucket.forEach((product) => addToGroup(base, product));
      return;
    }
    bucket.forEach((product) => addToGroup(String(product.id), product));
  });

  return Array.from(groups.values());
}

export function findSimilarGroups(group: Product, groups: Product[], limit = 4) {
  const groupKey = String(group.groupKey ?? group.id);
  return groups
    .filter((candidate) => String(candidate.groupKey ?? candidate.id) !== groupKey && candidate.categories.some((category) => group.categories.includes(category)))
    .map((candidate) => ({
      candidate,
      score: (candidate.manufacturer && candidate.manufacturer === group.manufacturer ? 2 : 0) + (candidate.imageUrl ? 1 : 0),
    }))
    .sort((a, b) => b.score - a.score)
    .slice(0, limit)
    .map(({ candidate }) => candidate);
}

export function variantLabel(product: Product) {
  if (product.weight) return product.weight;
  const parts = product.subtitle.split(' · ');
  return parts[parts.length - 1] ?? product.subtitle;
}

export function formatPrice(value: number) {
  return `${value.toLocaleString('ru-RU')} ₽`;
}
