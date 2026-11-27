import { PawPrint } from 'lucide-react';
import { formatPrice, type Product } from '@/lib/catalog';
import { stripMeasures } from '@/lib/productName';

type SimilarProductsProps = {
  products: Product[];
};

export function SimilarProducts({ products }: SimilarProductsProps) {
  return (
    <section className="mt-16 border-t border-[#eee7df] pt-12" aria-labelledby="similar-products-title">
      <p className="mb-2 text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">Вам может понравиться</p>
      <h2 id="similar-products-title" className="font-display text-3xl font-black tracking-[-0.04em] text-[#29343a]">
        Похожие товары
      </h2>
      <div className="mt-8 grid grid-cols-2 gap-3 sm:gap-4 lg:grid-cols-4">
        {products.map((product) => {
          const key = encodeURIComponent(String(product.groupKey ?? product.id));
          return (
            <a
              key={key}
              href={`#product/${key}`}
              className="group flex flex-col rounded-[22px] border border-[#eee9e3] bg-[#fcfaf7] p-3 transition hover:-translate-y-1 hover:border-[#ffd4ca] hover:shadow-[0_16px_32px_rgba(69,54,38,0.08)]"
            >
              <div
                className={`flex aspect-square items-center justify-center overflow-hidden rounded-[17px] ${
                  product.imageUrl ? 'bg-white' : `bg-gradient-to-br ${product.color}`
                }`}
              >
                {product.imageUrl ? (
                  <img
                    src={product.imageUrl}
                    alt={stripMeasures(product.name)}
                    loading="lazy"
                    className="h-full w-full object-contain p-3 transition duration-300 group-hover:scale-105"
                  />
                ) : (
                  <PawPrint size={48} strokeWidth={1.2} className="text-white/80" aria-hidden="true" />
                )}
              </div>
              <div className="flex flex-1 flex-col px-1 pb-1 pt-4">
                <h3 className="line-clamp-2 text-sm font-semibold leading-5 text-[#344147] transition group-hover:text-[#ff765d]">
                  {stripMeasures(product.name)}
                </h3>
                <p className="mt-auto pt-3 text-base font-black text-[#29343a]">
                  {product.price === null ? <span className="text-sm font-bold text-[#a06b5d]">Цена уточняется</span> : formatPrice(product.price)}
                </p>
              </div>
            </a>
          );
        })}
      </div>
    </section>
  );
}
