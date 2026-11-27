import { supabase } from '@/lib/supabase';

const PRODUCT_IMAGES_BUCKET = 'product-images';
const MAX_IMAGE_BYTES = 5 * 1024 * 1024;

const EXTENSION_BY_TYPE: Record<string, string> = {
  'image/jpeg': 'jpg',
  'image/png': 'png',
  'image/webp': 'webp',
};

export const PRODUCT_IMAGE_ACCEPT = Object.keys(EXTENSION_BY_TYPE).join(',');

export function validateProductImage(file: File): string | null {
  if (!EXTENSION_BY_TYPE[file.type]) return 'Выберите фото в формате JPEG, PNG или WebP';
  if (file.size > MAX_IMAGE_BYTES) return 'Фото должно быть не больше 5 МБ';
  return null;
}

type PhotoTarget = {
  productId: string;
  groupKey: string | null;
};

export async function uploadProductPhoto(target: PhotoTarget, file: File): Promise<string> {
  const extension = EXTENSION_BY_TYPE[file.type];
  if (!extension) throw new Error('Неподдерживаемый формат фото');

  const path = `${target.productId}/${crypto.randomUUID()}.${extension}`;
  const storage = supabase.storage.from(PRODUCT_IMAGES_BUCKET);

  const { error: uploadError } = await storage.upload(path, file, { contentType: file.type, upsert: false });
  if (uploadError) throw new Error('Не удалось загрузить фото. Попробуйте ещё раз.');

  const imageUrl = storage.getPublicUrl(path).data.publicUrl;

  const baseQuery = supabase.from('pet_products').update({ image_url: imageUrl });
  const { data, error } = await (target.groupKey
    ? baseQuery.eq('group_key', target.groupKey)
    : baseQuery.eq('id', target.productId)
  ).select('id');

  if (error || !data || data.length === 0) {
    throw new Error('Не удалось сохранить фото для товара. Проверьте доступ администратора.');
  }

  return imageUrl;
}
