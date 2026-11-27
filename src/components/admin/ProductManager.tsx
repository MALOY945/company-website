import { useCallback, useEffect, useMemo, useRef, useState, type ChangeEvent } from 'react';
import { ImageOff, Loader2, Pencil, Plus, RotateCcw, Search, Trash2, Upload } from 'lucide-react';
import { supabase } from '@/lib/supabase';
import { PRODUCT_IMAGE_ACCEPT, uploadProductPhoto, validateProductImage } from '@/lib/productImages';
import { AddProductDialog } from '@/components/admin/AddProductDialog';
import { ProductEditor } from '@/components/admin/ProductEditor';
import {
  PRODUCT_LIST_COLUMNS,
  formatRub,
  normalizeProductRow,
  variantTitle,
  type AdminProductRow,
  type RawProductRow,
} from '@/components/admin/productGroups';

type Notice = { tone: 'success' | 'error'; text: string };
type LoadState = 'loading' | 'ready' | 'error';
type PresenceFilter = 'any' | 'with' | 'without';
type ProductTab = 'active' | 'deleted';

const ADMIN_FETCH_PAGE_SIZE = 1000;

const filterSelectClass =
  'w-full rounded-xl border border-[#e8e4df] bg-white px-3 py-2.5 text-xs font-semibold text-[#4e5b60] outline-none transition focus:border-[#ff9a86] focus:ring-4 focus:ring-[#ffebe6] sm:w-auto';

export function ProductManager() {
  const [rows, setRows] = useState<AdminProductRow[]>([]);
  const [loadState, setLoadState] = useState<LoadState>('loading');
  const [search, setSearch] = useState('');
  const [imageFilter, setImageFilter] = useState<PresenceFilter>('any');
  const [weightFilter, setWeightFilter] = useState<PresenceFilter>('any');
  const [subtitleFilter, setSubtitleFilter] = useState<PresenceFilter>('any');
  const [manufacturerFilter, setManufacturerFilter] = useState('');
  const [uploadTarget, setUploadTarget] = useState<AdminProductRow | null>(null);
  const [uploadingId, setUploadingId] = useState<string | null>(null);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [tab, setTab] = useState<ProductTab>('active');
  const [pendingDeleteId, setPendingDeleteId] = useState<string | null>(null);
  const [pendingRestoreId, setPendingRestoreId] = useState<string | null>(null);
  const [adding, setAdding] = useState(false);
  const [notice, setNotice] = useState<Notice | null>(null);
  const fileInputRef = useRef<HTMLInputElement>(null);

  const loadRows = useCallback(async () => {
    const allRows: RawProductRow[] = [];

    for (let from = 0; ; from += ADMIN_FETCH_PAGE_SIZE) {
      const { data, error } = await supabase
        .from('pet_products')
        .select(PRODUCT_LIST_COLUMNS)
        .order('sort_order', { ascending: true })
        .order('id', { ascending: true })
        .range(from, from + ADMIN_FETCH_PAGE_SIZE - 1);

      if (error || !data) {
        setLoadState('error');
        return;
      }

      allRows.push(...(data as unknown as RawProductRow[]));
      if (data.length < ADMIN_FETCH_PAGE_SIZE) break;
    }

    setRows(allRows.map(normalizeProductRow));
    setLoadState('ready');
  }, []);

  useEffect(() => {
    void loadRows();
  }, [loadRows]);

  const manufacturers = useMemo(
    () =>
      Array.from(new Set(rows.map((row) => row.manufacturer?.trim()).filter((value): value is string => Boolean(value)))).sort((a, b) =>
        a.localeCompare(b, 'ru-RU'),
      ),
    [rows],
  );

  const visibleRows = useMemo(() => {
    const query = search.trim().toLowerCase();
    return rows
      .filter((row) => (tab === 'deleted' ? row.deleted_at !== null : row.deleted_at === null))
      .filter((row) => {
        if (tab === 'deleted') return true;
        if (query && !`${row.name} ${row.subtitle} ${row.weight ?? ''}`.toLowerCase().includes(query)) return false;
        if (imageFilter === 'with' && !row.image_url) return false;
        if (imageFilter === 'without' && row.image_url) return false;
        if (weightFilter === 'with' && !row.weight) return false;
        if (weightFilter === 'without' && row.weight) return false;
        if (subtitleFilter === 'with' && !row.subtitle.trim()) return false;
        if (subtitleFilter === 'without' && row.subtitle.trim()) return false;
        if (manufacturerFilter && row.manufacturer?.trim() !== manufacturerFilter) return false;
        return true;
      });
  }, [rows, tab, search, imageFilter, weightFilter, subtitleFilter, manufacturerFilter]);

  const hasActiveFilters = imageFilter !== 'any' || weightFilter !== 'any' || subtitleFilter !== 'any' || manufacturerFilter !== '';

  const editingRow = rows.find((row) => row.id === editingId) ?? null;
  const nextSortOrder = rows.reduce((max, row) => Math.max(max, row.sort_order), 0) + 1;

  const choosePhoto = (row: AdminProductRow) => {
    setNotice(null);
    setUploadTarget(row);
    fileInputRef.current?.click();
  };

  const handleFileChange = async (event: ChangeEvent<HTMLInputElement>) => {
    const file = event.target.files?.[0];
    event.target.value = '';
    const row = uploadTarget;
    setUploadTarget(null);
    if (!file || !row) return;

    const validationError = validateProductImage(file);
    if (validationError) {
      setNotice({ tone: 'error', text: validationError });
      return;
    }

    setUploadingId(row.id);
    setNotice(null);
    try {
      const imageUrl = await uploadProductPhoto({ productId: row.id, groupKey: null }, file);
      setRows((current) => current.map((item) => (item.id === row.id ? { ...item, image_url: imageUrl } : item)));
      setNotice({ tone: 'success', text: `Фото для «${variantTitle(row)}» сохранено` });
    } catch (error) {
      setNotice({ tone: 'error', text: error instanceof Error ? error.message : 'Не удалось сохранить фото' });
    } finally {
      setUploadingId(null);
    }
  };

  const handleRowSaved = (updated: AdminProductRow) => {
    setRows((current) => current.map((row) => (row.id === updated.id ? updated : row)));
    setNotice({ tone: 'success', text: 'Изменения сохранены' });
  };

  const handleProductCreated = (message: string) => {
    setNotice({ tone: message.includes('не загрузилось') ? 'error' : 'success', text: message });
    void loadRows();
  };

  const handleSoftDelete = async (row: AdminProductRow) => {
    setPendingDeleteId(row.id);
    setNotice(null);
    const deletedAt = new Date().toISOString();
    const { error: updateError } = await supabase.from('pet_products').update({ deleted_at: deletedAt }).eq('id', row.id);
    setPendingDeleteId(null);

    if (updateError) {
      setNotice({ tone: 'error', text: 'Не удалось удалить товар. Обновите страницу и попробуйте снова.' });
      return;
    }

    setRows((current) => current.map((item) => (item.id === row.id ? { ...item, deleted_at: deletedAt } : item)));
    setNotice({ tone: 'success', text: `Товар «${row.name}» перемещен в раздел «Удаленные товары»` });
  };

  const handleRestore = async (row: AdminProductRow) => {
    setPendingRestoreId(row.id);
    setNotice(null);
    const { error: updateError } = await supabase.from('pet_products').update({ deleted_at: null }).eq('id', row.id);
    setPendingRestoreId(null);

    if (updateError) {
      setNotice({ tone: 'error', text: 'Не удалось восстановить товар. Обновите страницу и попробуйте снова.' });
      return;
    }

    setRows((current) => current.map((item) => (item.id === row.id ? { ...item, deleted_at: null } : item)));
    setNotice({ tone: 'success', text: `Товар «${row.name}» восстановлен` });
  };

  return (
    <section className="mx-auto w-full max-w-5xl">
      <div className="flex flex-col gap-4 sm:flex-row sm:items-end sm:justify-between">
        <div>
          <p className="mb-2 text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">Каталог</p>
          <h2 className="font-display text-3xl font-black tracking-[-0.04em] text-[#29343a]">
            {tab === 'deleted' ? 'Удаленные товары' : 'Товары'}
          </h2>
          <p className="mt-2 text-sm text-[#899294]">
            Каждый вес, объем или размер здесь отдельная карточка с собственным фото. Изменения сразу появятся в каталоге на сайте.
            Показано: {visibleRows.length} из {rows.length}.
          </p>
        </div>
        <div className="flex flex-col gap-3 sm:flex-row sm:items-center">
          <div className="relative w-full sm:w-64">
            <Search className="absolute left-3 top-3.5 text-[#96a0a1]" size={18} />
            <input
              value={search}
              onChange={(event) => setSearch(event.target.value)}
              placeholder="Найти товар..."
              className="w-full rounded-xl border border-[#e8e4df] bg-white py-3 pl-10 pr-4 text-sm outline-none transition focus:border-[#ff9a86] focus:ring-4 focus:ring-[#ffebe6]"
            />
          </div>
          <button
            type="button"
            onClick={() => setAdding(true)}
            disabled={loadState !== 'ready'}
            className="inline-flex items-center justify-center gap-2 rounded-xl bg-[#ff765d] px-5 py-3 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.22)] transition hover:bg-[#ef694f] disabled:cursor-not-allowed disabled:opacity-60"
          >
            <Plus size={16} /> Добавить товар
          </button>
        </div>
      </div>

      {loadState === 'ready' && (
        <div className="mt-6 flex flex-col gap-3">
          <div className="flex gap-2">
            <button
              type="button"
              onClick={() => setTab('active')}
              className={`rounded-xl px-4 py-2.5 text-sm font-bold transition ${
                tab === 'active'
                  ? 'bg-[#29343a] text-white'
                  : 'border border-[#e8e4df] bg-white text-[#4e5b60] hover:border-[#ffb1a1] hover:text-[#ff765d]'
              }`}
            >
              Товары
            </button>
            <button
              type="button"
              onClick={() => setTab('deleted')}
              className={`inline-flex items-center gap-2 rounded-xl px-4 py-2.5 text-sm font-bold transition ${
                tab === 'deleted'
                  ? 'bg-[#29343a] text-white'
                  : 'border border-[#e8e4df] bg-white text-[#4e5b60] hover:border-[#ffb1a1] hover:text-[#ff765d]'
              }`}
            >
              <Trash2 size={14} /> Удаленные товары
            </button>
          </div>
          {tab === 'active' && (
            <div className="flex flex-col gap-3 sm:flex-row sm:flex-wrap sm:items-center">
          <select
            value={imageFilter}
            onChange={(event) => setImageFilter(event.target.value as PresenceFilter)}
            className={filterSelectClass}
            aria-label="Фильтр по наличию картинок"
          >
            <option value="any">Картинки: все</option>
            <option value="with">Картинка есть</option>
            <option value="without">Картинки нет</option>
          </select>
          <select
            value={weightFilter}
            onChange={(event) => setWeightFilter(event.target.value as PresenceFilter)}
            className={filterSelectClass}
            aria-label="Фильтр по наличию веса"
          >
            <option value="any">Вес: все</option>
            <option value="with">Вес указан</option>
            <option value="without">Веса нет</option>
          </select>
          <select
            value={subtitleFilter}
            onChange={(event) => setSubtitleFilter(event.target.value as PresenceFilter)}
            className={filterSelectClass}
            aria-label="Фильтр по наличию описания"
          >
            <option value="any">Описание: все</option>
            <option value="with">Описание есть</option>
            <option value="without">Описания нет</option>
          </select>
          <select
            value={manufacturerFilter}
            onChange={(event) => setManufacturerFilter(event.target.value)}
            className={filterSelectClass}
            aria-label="Фильтр по производителю"
          >
            <option value="">Производитель: все</option>
            {manufacturers.map((manufacturer) => (
              <option key={manufacturer} value={manufacturer}>
                {manufacturer}
              </option>
            ))}
          </select>
          {hasActiveFilters && (
            <button
              type="button"
              onClick={() => {
                setImageFilter('any');
                setWeightFilter('any');
                setSubtitleFilter('any');
                setManufacturerFilter('');
              }}
              className="rounded-xl px-3 py-2.5 text-xs font-bold text-[#ff765d] transition hover:bg-[#fff0ec]"
            >
              Сбросить фильтры
            </button>
          )}
            </div>
          )}
        </div>
      )}

      {notice && (
        <p className={`mt-6 rounded-xl px-4 py-3 text-sm ${notice.tone === 'success' ? 'bg-[#eef8e9] text-[#3f6b37]' : 'bg-[#fff0ec] text-[#c4472f]'}`}>
          {notice.text}
        </p>
      )}

      {loadState === 'loading' && (
        <div className="mt-10 flex items-center justify-center gap-2 text-sm text-[#899294]">
          <Loader2 className="animate-spin" size={18} /> Загружаем товары...
        </div>
      )}

      {loadState === 'error' && (
        <p className="mt-10 rounded-xl bg-[#fff0ec] px-4 py-3 text-sm text-[#c4472f]">
          Не удалось загрузить товары. Обновите страницу и попробуйте снова.
        </p>
      )}

      {loadState === 'ready' && visibleRows.length === 0 && (
        <p className="mt-10 text-center text-sm text-[#899294]">Ничего не найдено</p>
      )}

      {loadState === 'ready' && visibleRows.length > 0 && (
        <div className="mt-8 grid gap-4 sm:grid-cols-2 xl:grid-cols-3">
          {visibleRows.map((row) => {
            const isUploading = uploadingId === row.id;
            return (
              <article key={row.id} className="flex gap-4 rounded-[22px] border border-[#eee9e3] bg-white p-3">
                <div className="flex h-24 w-24 shrink-0 items-center justify-center overflow-hidden rounded-2xl bg-[#f7f3ef]">
                  {row.image_url ? (
                    <img src={row.image_url} alt={variantTitle(row)} loading="lazy" className="h-full w-full object-cover" />
                  ) : (
                    <ImageOff className="text-[#c5ccca]" size={26} />
                  )}
                </div>
                <div className="flex min-w-0 flex-1 flex-col">
                  <h3 className="line-clamp-2 text-sm font-semibold leading-5 text-[#344147]">{row.name}</h3>
                  {row.subtitle && <p className="mt-0.5 line-clamp-2 text-xs text-[#899294]">{row.subtitle}</p>}
                  <p className="mt-1 text-xs font-bold text-[#a06b5d]">{variantTitle(row)}</p>
                  <p className="mt-1 text-xs text-[#899294]">
                    {row.price === null ? 'Цена уточняется' : formatRub(row.price)} ·{' '}
                    {row.stock_quantity === null ? 'остаток не учитывается' : `на складе: ${row.stock_quantity} шт.`}
                  </p>
                  <div className="mt-auto flex flex-wrap gap-2 pt-3">
                    {tab === 'active' ? (
                      <>
                        <button
                          type="button"
                          onClick={() => setEditingId(row.id)}
                          disabled={uploadingId !== null}
                          className="inline-flex items-center gap-1.5 rounded-lg border border-[#e8e4df] bg-white px-3 py-2 text-xs font-bold text-[#4e5b60] transition hover:border-[#ffb1a1] hover:text-[#ff765d] disabled:cursor-not-allowed disabled:opacity-50"
                        >
                          <Pencil size={13} /> Изменить товар
                        </button>
                        <button
                          type="button"
                          onClick={() => choosePhoto(row)}
                          disabled={uploadingId !== null}
                          className="inline-flex items-center gap-1.5 rounded-lg border border-[#ffd4ca] bg-[#fff7f4] px-3 py-2 text-xs font-bold text-[#ff765d] transition hover:bg-[#ffebe6] disabled:cursor-not-allowed disabled:opacity-50"
                        >
                          {isUploading ? <Loader2 className="animate-spin" size={13} /> : <Upload size={13} />}
                          {isUploading ? 'Загружаем...' : row.image_url ? 'Заменить фото' : 'Загрузить фото'}
                        </button>
                        <button
                          type="button"
                          onClick={() => handleSoftDelete(row)}
                          disabled={pendingDeleteId !== null || uploadingId !== null}
                          className="inline-flex items-center gap-1.5 rounded-lg border border-[#ffd4ca] bg-white px-3 py-2 text-xs font-bold text-[#c4472f] transition hover:border-[#c4472f] disabled:cursor-not-allowed disabled:opacity-50"
                        >
                          {pendingDeleteId === row.id ? <Loader2 className="animate-spin" size={13} /> : <Trash2 size={13} />}
                          {pendingDeleteId === row.id ? 'Удаляем...' : 'Удалить'}
                        </button>
                      </>
                    ) : (
                      <button
                        type="button"
                        onClick={() => handleRestore(row)}
                        disabled={pendingRestoreId !== null}
                        className="inline-flex items-center gap-1.5 rounded-lg border border-[#dcead4] bg-[#f4faf0] px-3 py-2 text-xs font-bold text-[#3f6b37] transition hover:bg-[#eef8e9] disabled:cursor-not-allowed disabled:opacity-50"
                      >
                        {pendingRestoreId === row.id ? <Loader2 className="animate-spin" size={13} /> : <RotateCcw size={13} />}
                        {pendingRestoreId === row.id ? 'Восстанавливаем...' : 'Восстановить'}
                      </button>
                    )}
                  </div>
                </div>
              </article>
            );
          })}
        </div>
      )}

      <input ref={fileInputRef} type="file" accept={PRODUCT_IMAGE_ACCEPT} className="hidden" onChange={handleFileChange} />

      {editingRow && (
        <ProductEditor key={editingRow.id} row={editingRow} onClose={() => setEditingId(null)} onSaved={handleRowSaved} />
      )}

      {adding && (
        <AddProductDialog
          nextSortOrder={nextSortOrder}
          onClose={() => setAdding(false)}
          onCreated={handleProductCreated}
        />
      )}
    </section>
  );
}
