import { useEffect, useState, type ChangeEvent, type FormEvent } from 'react';
import { supabase } from '@/lib/supabase';
import { Dialog, dialogInputClass } from '@/components/Dialog';
import { parseOptionalNumber } from '@/components/admin/productGroups';
import { PRODUCT_IMAGE_ACCEPT, uploadProductPhoto, validateProductImage } from '@/lib/productImages';

type CategoryOption = { id: string; name: string };

type AddProductDialogProps = {
  nextSortOrder: number;
  onClose: () => void;
  onCreated: (message: string) => void;
};

export function AddProductDialog({ nextSortOrder, onClose, onCreated }: AddProductDialogProps) {
  const [categories, setCategories] = useState<CategoryOption[]>([]);
  const [categoriesState, setCategoriesState] = useState<'loading' | 'ready' | 'error'>('loading');
  const [name, setName] = useState('');
  const [subtitle, setSubtitle] = useState('');
  const [manufacturer, setManufacturer] = useState('');
  const [categoryId, setCategoryId] = useState('');
  const [price, setPrice] = useState('');
  const [oldPrice, setOldPrice] = useState('');
  const [stock, setStock] = useState('');
  const [photo, setPhoto] = useState<File | null>(null);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let cancelled = false;

    (async () => {
      const { data, error: loadError } = await supabase
        .from('pet_categories')
        .select('id, name')
        .order('sort_order', { ascending: true });

      if (cancelled) return;
      if (loadError || !data) {
        setCategoriesState('error');
        return;
      }
      const options = data as CategoryOption[];
      setCategories(options);
      setCategoryId(options[0]?.id ?? '');
      setCategoriesState('ready');
    })();

    return () => {
      cancelled = true;
    };
  }, []);

  const handlePhotoChange = (event: ChangeEvent<HTMLInputElement>) => {
    setPhoto(event.target.files?.[0] ?? null);
  };

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError(null);

    const trimmedName = name.trim();
    if (!trimmedName) {
      setError('Введите название товара');
      return;
    }
    if (!categoryId) {
      setError('Выберите категорию');
      return;
    }

    const parsedPrice = parseOptionalNumber(price, false);
    const parsedOldPrice = parseOptionalNumber(oldPrice, false);
    const parsedStock = parseOptionalNumber(stock, true);
    if (!parsedPrice.ok || !parsedOldPrice.ok || !parsedStock.ok) {
      setError('Проверьте цену и остаток: цены — числа, остаток — целое число');
      return;
    }

    if (photo) {
      const photoError = validateProductImage(photo);
      if (photoError) {
        setError(photoError);
        return;
      }
    }

    setSaving(true);
    const { data, error: insertError } = await supabase
      .from('pet_products')
      .insert({
        slug: `item-${crypto.randomUUID().slice(0, 8)}`,
        name: trimmedName,
        subtitle: subtitle.trim(),
        manufacturer: manufacturer.trim() || null,
        category_id: categoryId,
        price: parsedPrice.value,
        old_price: parsedOldPrice.value,
        stock_quantity: parsedStock.value,
        sort_order: nextSortOrder,
      })
      .select('id');

    if (insertError || !data || data.length === 0) {
      setSaving(false);
      setError('Не удалось добавить товар. Попробуйте ещё раз.');
      return;
    }

    const productId = data[0].id as string;

    if (photo) {
      try {
        await uploadProductPhoto({ productId, groupKey: null }, photo);
      } catch (photoUploadError) {
        setSaving(false);
        onCreated(
          `Товар «${trimmedName}» добавлен, но фото не загрузилось: ${
            photoUploadError instanceof Error ? photoUploadError.message : 'попробуйте позже'
          }`,
        );
        onClose();
        return;
      }
    }

    setSaving(false);
    onCreated(`Товар «${trimmedName}» добавлен в каталог`);
    onClose();
  };

  return (
    <Dialog title="Новый товар" onClose={onClose}>
      <form onSubmit={handleSubmit} className="grid gap-4 sm:grid-cols-2">
        <label className="block sm:col-span-2">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Название</span>
          <input value={name} onChange={(event) => setName(event.target.value)} className={dialogInputClass} />
        </label>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Категория</span>
          <select
            value={categoryId}
            onChange={(event) => setCategoryId(event.target.value)}
            disabled={categoriesState !== 'ready'}
            className={dialogInputClass}
          >
            {categories.map((category) => (
              <option key={category.id} value={category.id}>
                {category.name}
              </option>
            ))}
          </select>
          {categoriesState === 'error' && (
            <span className="mt-1 block text-xs text-[#c4472f]">Не удалось загрузить категории</span>
          )}
        </label>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Производитель</span>
          <input value={manufacturer} onChange={(event) => setManufacturer(event.target.value)} className={dialogInputClass} />
        </label>

        <label className="block sm:col-span-2">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Описание или вес</span>
          <input
            value={subtitle}
            onChange={(event) => setSubtitle(event.target.value)}
            placeholder="Например: Курица · 1,5 кг"
            className={dialogInputClass}
          />
        </label>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Цена, ₽</span>
          <input inputMode="decimal" value={price} onChange={(event) => setPrice(event.target.value)} className={dialogInputClass} />
        </label>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Старая цена, ₽</span>
          <input inputMode="decimal" value={oldPrice} onChange={(event) => setOldPrice(event.target.value)} className={dialogInputClass} />
        </label>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Остаток, шт.</span>
          <input inputMode="numeric" value={stock} onChange={(event) => setStock(event.target.value)} className={dialogInputClass} />
        </label>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Фото (необязательно)</span>
          <input
            type="file"
            accept={PRODUCT_IMAGE_ACCEPT}
            onChange={handlePhotoChange}
            className="w-full text-xs text-[#667276] file:mr-3 file:rounded-lg file:border-0 file:bg-[#fff0ec] file:px-3 file:py-2 file:font-semibold file:text-[#ff765d]"
          />
        </label>

        {error && <p className="rounded-xl bg-[#fff0ec] px-4 py-3 text-sm text-[#c4472f] sm:col-span-2">{error}</p>}

        <div className="flex justify-end gap-3 sm:col-span-2">
          <button
            type="button"
            onClick={onClose}
            className="rounded-xl px-5 py-3 text-sm font-semibold text-[#4e5b60] transition hover:bg-[#f7f3ef]"
          >
            Отмена
          </button>
          <button
            type="submit"
            disabled={saving || categoriesState !== 'ready'}
            className="rounded-xl bg-[#ff765d] px-6 py-3 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.22)] transition hover:bg-[#ef694f] disabled:cursor-not-allowed disabled:opacity-60"
          >
            {saving ? 'Добавляем...' : 'Добавить товар'}
          </button>
        </div>
      </form>
    </Dialog>
  );
}
