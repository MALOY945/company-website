export type AdminProductRow = {
  id: string;
  group_key: string | null;
  name: string;
  subtitle: string;
  manufacturer: string | null;
  weight: string | null;
  price: number | null;
  old_price: number | null;
  stock_quantity: number | null;
  image_url: string | null;
  sort_order: number;
  deleted_at: string | null;
};

export type RawProductRow = Omit<AdminProductRow, 'price' | 'old_price'> & {
  price: number | string | null;
  old_price: number | string | null;
};

export const PRODUCT_LIST_COLUMNS =
  'id, group_key, name, subtitle, manufacturer, weight, price, old_price, stock_quantity, image_url, sort_order, deleted_at';

export function normalizeProductRow(raw: RawProductRow): AdminProductRow {
  return {
    ...raw,
    price: raw.price === null ? null : Number(raw.price),
    old_price: raw.old_price === null ? null : Number(raw.old_price),
  };
}

export function variantTitle(row: AdminProductRow) {
  return row.weight || row.subtitle || 'Без веса';
}

export type ParsedNumber = { ok: true; value: number | null } | { ok: false };

export function parseOptionalNumber(raw: string, integer: boolean): ParsedNumber {
  const normalized = raw.trim().replace(/\s/g, '').replace(',', '.');
  if (normalized === '') return { ok: true, value: null };
  const value = Number(normalized);
  if (!Number.isFinite(value) || value < 0 || (integer && !Number.isInteger(value))) return { ok: false };
  return { ok: true, value };
}

export function formatRub(value: number) {
  return `${value.toLocaleString('ru-RU')} ₽`;
}
