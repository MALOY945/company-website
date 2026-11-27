import { useState } from 'react';
import { ArrowLeft, Check, ChevronRight, Copy, Heart, PackageCheck, PawPrint, ShoppingBag, Star, Truck } from 'lucide-react';
import { formatPrice, variantLabel, type Product } from '@/lib/catalog';
import { stripMeasures } from '@/lib/productName';
import { SimilarProducts } from '@/components/product/SimilarProducts';

type ProductPageProps = {
  group: Product | null;
  isLoading: boolean;
  similarGroups: Product[];
  selectedVariantId: string | number | undefined;
  onSelectVariant: (variantId: string | number) => void;
  cart: Array<string | number>;
  liked: Array<string | number>;
  onAddToCart: (id: string | number) => void;
  onToggleLike: (id: string | number) => void;
};

export function ProductPage({
  group,
  isLoading,
  similarGroups,
  selectedVariantId,
  onSelectVariant,
  cart,
  liked,
  onAddToCart,
  onToggleLike,
}: ProductPageProps) {
  const [copied, setCopied] = useState(false);

  if (!group) {
    return (
      <main className="mx-auto flex min-h-[60vh] max-w-7xl flex-col items-center justify-center px-5 py-16 text-center">
        <p className="font-display text-2xl font-black text-[#29343a]">{isLoading ? 'Загружаем товар…' : 'Товар не найден'}</p>
        {!isLoading && (
          <a href="#catalog" className="mt-6 inline-flex items-center gap-2 rounded-xl bg-[#ff765d] px-5 py-3 text-sm font-bold text-white transition hover:bg-[#ef694f]">
            Вернуться в каталог
          </a>
        )}
      </main>
    );
  }

  const variants = group.variants ?? [group];
  const selected = variants.find((variant) => variant.id === selectedVariantId) ?? group;
  const galleryVariants = variants.filter(
    (variant, index) => variant.imageUrl && variants.findIndex((other) => other.imageUrl === variant.imageUrl) === index,
  );
  const isUnavailable = selected.price === null || selected.stock === 0;
  const inCart = cart.includes(selected.id);
  const isLiked = liked.includes(selected.id);
  const category = group.categories[0] ?? 'Каталог';
  const buttonLabel =
    selected.price === null ? 'Цена уточняется' : selected.stock === 0 ? 'Нет в наличии' : inCart ? 'Уже в корзине' : 'В корзину';

  const copyArticle = async () => {
    if (!selected.sku) return;
    try {
      await navigator.clipboard.writeText(selected.sku);
    } catch {
      return;
    }
    setCopied(true);
    window.setTimeout(() => setCopied(false), 1500);
  };

  return (
    <main className="mx-auto max-w-7xl px-5 pb-16 pt-6 lg:px-8 lg:pt-10">
      <div className="flex items-center gap-4">
        <a
          href="#catalog"
          className="inline-flex shrink-0 items-center gap-2 rounded-xl border border-[#e8e4df] bg-white px-4 py-2.5 text-sm font-bold text-[#4e5b60] transition hover:border-[#ffb1a1] hover:text-[#ff765d]"
        >
          <ArrowLeft size={16} />
          Назад
        </a>
        <nav aria-label="Навигация" className="flex min-w-0 flex-wrap items-center gap-2 text-sm text-[#5f6b70]">
          <a href="#catalog" className="transition hover:text-[#ff765d]">Каталог</a>
          <ChevronRight size={14} />
          <a href="#catalog" className="transition hover:text-[#ff765d]">{category}</a>
          <ChevronRight size={14} />
          <span className="min-w-0 truncate text-[#344147]">{stripMeasures(group.name)}</span>
        </nav>
      </div>

      <div className="mt-6 grid gap-10 lg:mt-8 lg:grid-cols-[1.1fr_1fr] lg:gap-14">
        <div className="flex gap-4">
          {galleryVariants.length > 1 && (
            <div className="flex w-16 shrink-0 flex-col gap-3 sm:w-20">
              {galleryVariants.map((variant) => (
                <button
                  key={variant.id}
                  type="button"
                  onClick={() => onSelectVariant(variant.id)}
                  aria-label={`Показать фото: ${variantLabel(variant)}`}
                  className={`aspect-square overflow-hidden rounded-2xl border bg-white p-1.5 transition ${
                    selected.imageUrl === variant.imageUrl
                      ? 'border-[#ff765d] shadow-[0_0_0_2px_rgba(255,118,92,0.2)]'
                      : 'border-[#eee9e3] hover:border-[#ffb1a1]'
                  }`}
                >
                  <img src={variant.imageUrl} alt="" loading="lazy" className="h-full w-full object-contain" />
                </button>
              ))}
            </div>
          )}

          <div
            className={`relative flex aspect-square flex-1 items-center justify-center overflow-hidden rounded-[28px] border border-[#eee9e3] ${
              selected.imageUrl ? 'bg-white' : `bg-gradient-to-br ${selected.color}`
            }`}
          >
            {selected.imageUrl ? (
              <img src={selected.imageUrl} alt={selected.name} className="h-full w-full object-contain p-8" />
            ) : (
              <PawPrint size={96} strokeWidth={1.2} className="text-white/80" aria-hidden="true" />
            )}
          </div>
        </div>

        <div className="flex flex-col">
          <h1 className="font-display text-3xl font-black leading-[1.2] tracking-[-0.04em] text-[#29343a] sm:text-4xl">
            {stripMeasures(group.name)}
          </h1>
          {selected.manufacturer && (
            <p className="mt-3 text-sm font-semibold text-[#a06b5d]">Производитель: {selected.manufacturer}</p>
          )}
          <p className="mt-2 text-sm text-[#5f6b70]">{selected.subtitle}</p>

          <div className="mt-6 flex flex-wrap items-center justify-between gap-4 border-b border-[#eee7df] pb-6">
            <button
              type="button"
              onClick={() => onToggleLike(selected.id)}
              className={`inline-flex items-center gap-2 rounded-xl px-4 py-2.5 text-sm font-bold transition ${
                isLiked ? 'bg-[#ffebe6] text-[#ff765d]' : 'bg-[#f7f3ef] text-[#4e5b60] hover:bg-[#ffebe6] hover:text-[#ff765d]'
              }`}
            >
              <Heart size={18} fill={isLiked ? 'currentColor' : 'none'} />
              {isLiked ? 'В избранном' : 'В избранное'}
            </button>
            {selected.sku && (
              <div className="flex items-center gap-2 text-sm text-[#4e5b60]">
                <span>Артикул</span>
                <span className="font-bold tabular-nums text-[#29343a]">{selected.sku}</span>
                <button
                  type="button"
                  onClick={copyArticle}
                  className="rounded-lg p-1.5 text-[#5f6b70] transition hover:bg-[#fff0ec] hover:text-[#ff765d]"
                  aria-label="Скопировать артикул"
                >
                  {copied ? <Check size={16} className="text-[#5a9761]" /> : <Copy size={16} />}
                </button>
              </div>
            )}
          </div>

          {variants.length > 1 && (
            <div className="mt-6">
              <p className="text-sm font-bold text-[#344147]">Вес, объем или размер</p>
              <div className="mt-3 grid grid-cols-2 gap-3 sm:grid-cols-3">
                {variants.map((variant) => {
                  const isSelected = variant.id === selected.id;
                  const isVariantUnavailable = variant.stock === 0;
                  return (
                    <button
                      key={variant.id}
                      type="button"
                      onClick={() => onSelectVariant(variant.id)}
                      aria-disabled={isVariantUnavailable}
                      className={`rounded-2xl border px-4 py-3 text-left transition ${
                        isSelected
                          ? 'border-[#ff765d] bg-[#fff0ec]'
                          : isVariantUnavailable
                            ? 'border-dashed border-[#e8e4df] bg-[#faf8f5] text-[#899294] hover:border-[#ffb1a1]'
                            : 'border-[#e8e4df] bg-white hover:border-[#ffb1a1]'
                      }`}
                    >
                      <div className="text-sm font-bold text-[#29343a]">{variantLabel(variant)}</div>
                      <div className="mt-1 text-xs text-[#5f6b70]">
                        {isVariantUnavailable ? 'Нет в наличии' : variant.price === null ? 'Цена уточняется' : formatPrice(variant.price)}
                      </div>
                    </button>
                  );
                })}
              </div>
            </div>
          )}

          <div className="mt-8 flex flex-wrap items-end gap-3">
            {selected.price === null ? (
              <span className="text-xl font-bold text-[#a06b5d]">Цена уточняется</span>
            ) : (
              <span className="font-display text-4xl font-black text-[#29343a]">{formatPrice(selected.price)}</span>
            )}
            {selected.oldPrice !== undefined && (
              <span className="pb-1 text-base text-[#7a8587] line-through">{formatPrice(selected.oldPrice)}</span>
            )}
          </div>

          <button
            type="button"
            disabled={isUnavailable}
            onClick={() => onAddToCart(selected.id)}
            className="mt-5 flex w-full items-center justify-between rounded-2xl bg-[#ff765d] px-6 py-4 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.25)] transition hover:-translate-y-0.5 hover:bg-[#ef694f] disabled:cursor-not-allowed disabled:bg-[#ece7e2] disabled:text-[#5f6b70] disabled:shadow-none disabled:hover:translate-y-0"
          >
            <span>{buttonLabel}</span>
            {inCart ? <PackageCheck size={20} /> : <ShoppingBag size={20} />}
          </button>

          <div className="mt-6 flex items-center gap-2 text-[#f4b63c]">
            {Array.from({ length: 5 }).map((_, index) => (
              <Star key={index} size={16} fill={index < selected.rating ? 'currentColor' : 'none'} />
            ))}
            <span className="ml-2 text-sm font-semibold text-[#4e5b60]">{selected.rating} из 5</span>
          </div>

          <a
            href="#delivery"
            className="group mt-6 flex items-center gap-4 rounded-2xl bg-[#f6f2ee] p-5 transition hover:bg-[#fff0ec]"
          >
            <Truck className="shrink-0 text-[#ff765d]" size={22} />
            <div className="min-w-0 flex-1">
              <div className="text-sm font-bold text-[#29343a]">Доставка</div>
              <p className="mt-1 text-sm text-[#4e5b60]">Бесплатно от 1 000 ₽</p>
            </div>
            <ChevronRight className="shrink-0 text-[#a2acab] transition group-hover:translate-x-0.5 group-hover:text-[#ff765d]" size={20} />
          </a>
        </div>
      </div>

      {similarGroups.length > 0 && <SimilarProducts products={similarGroups} />}
    </main>
  );
}
