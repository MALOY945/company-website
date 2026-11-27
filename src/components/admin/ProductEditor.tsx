import { useState, type FormEvent } from 'react';
import { supabase } from '@/lib/supabase';
import { Dialog, dialogInputClass } from '@/components/Dialog';
import { parseOptionalNumber, type AdminProductRow } from '@/components/admin/productGroups';

type ProductEditorProps = {
  row: AdminProductRow;
  onClose: () => void;
  onSaved: (row: AdminProductRow) => void;
};

export function ProductEditor({ row, onClose, onSaved }: ProductEditorProps) {
  const [price, setPrice] = useState(row.price === null ? '' : String(row.price));
  const [oldPrice, setOldPrice] = useState(row.old_price === null ? '' : String(row.old_price));
  const [stock, setStock] = useState(row.stock_quantity === null ? '' : String(row.stock_quantity));
  const [name, setName] = useState(row.name);
  const [weight, setWeight] = useState(row.weight ?? '');
  const [subtitle, setSubtitle] = useState(row.subtitle);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setError(null);

    const parsedPrice = parseOptionalNumber(price, false);
    const parsedOldPrice = parseOptionalNumber(oldPrice, false);
    const parsedStock = parseOptionalNumber(stock, true);
    if (!parsedPrice.ok || !parsedOldPrice.ok || !parsedStock.ok) {
      setError('Проверьте значения: цены — числа, остаток — целое число.');
      return;
    }

    if (!name.trim()) {
      setError('Название не может быть пустым.');
      return;
    }

    const values = {
      price: parsedPrice.value,
      old_price: parsedOldPrice.value,
      stock_quantity: parsedStock.value,
      weight: weight.trim() || null,
      subtitle: subtitle.trim(),
      name: name.trim(),
    };

    const unchanged =
      row.price === values.price &&
      row.old_price === values.old_price &&
      row.stock_quantity === values.stock_quantity &&
      row.weight === values.weight &&
      row.subtitle === values.subtitle &&
      row.name === values.name;
    if (unchanged) {
      onClose();
      return;
    }

    setSaving(true);
    const { data, error: updateError } = await supabase.from('pet_products').update(values).eq('id', row.id).select('id');
    setSaving(false);

    if (updateError || !data || data.length === 0) {
      setError('Не удалось сохранить изменения. Обновите страницу и попробуйте снова.');
      return;
    }

    onSaved({ ...row, ...values });
    onClose();
  };

  return (
    <Dialog title={row.name} onClose={onClose}>
      <form onSubmit={handleSubmit} className="space-y-5">
        <p className="text-xs leading-5 text-[#899294]">
          Пустая цена покажет «Цена уточняется». Пустой остаток означает, что количество не учитывается.
          Старая цена нужна, чтобы показать скидку.
        </p>

        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Название</span>
          <input
            value={name}
            placeholder="Название товара"
            onChange={(event) => setName(event.target.value)}
            className={dialogInputClass}
          />
        </label>

        <div className="grid gap-3 sm:grid-cols-3">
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
        </div>
        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Вес, объем или размер</span>
          <input value={weight} placeholder="Например: 85 г" onChange={(event) => setWeight(event.target.value)} className={dialogInputClass} />
        </label>
        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Описание</span>
          <textarea
            value={subtitle}
            rows={3}
            placeholder="Короткое описание товара"
            onChange={(event) => setSubtitle(event.target.value)}
            className={`${dialogInputClass} resize-none`}
          />
        </label>

        {error && <p className="rounded-xl bg-[#fff0ec] px-4 py-3 text-sm text-[#c4472f]">{error}</p>}

        <div className="flex justify-end gap-3">
          <button
            type="button"
            onClick={onClose}
            className="rounded-xl px-5 py-3 text-sm font-semibold text-[#4e5b60] transition hover:bg-[#f7f3ef]"
          >
            Отмена
          </button>
          <button
            type="submit"
            disabled={saving}
            className="rounded-xl bg-[#ff765d] px-6 py-3 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.22)] transition hover:bg-[#ef694f] disabled:cursor-not-allowed disabled:opacity-60"
          >
            {saving ? 'Сохраняем...' : 'Сохранить'}
          </button>
        </div>
      </form>
    </Dialog>
  );
}
