import { ArrowLeft, Truck } from 'lucide-react';

const deliveryTerms = [
  'Бесплатная доставка при заказе от 990 ₽ по Пушкино и Пушкинскому району - Правда, Лесной, Мамонтовка, Тарасовка, Ивантеевка, Тишково',
  'Бесплатная доставка при заказе от 3000 ₽ - Королев, Мытищи, Красноармейск, Хотьково, Софрино',
  'Бесплатная доставка при заказе от 5000 ₽ - Москва',
  'Доставка по России - СДЭК, Яндекс, Boxberry. Стоимость зависит от оператора',
];

export function DeliveryPage() {
  return (
    <main className="mx-auto max-w-4xl px-5 pb-20 pt-6 lg:px-8 lg:pt-10">
      <button
        type="button"
        onClick={() => window.history.back()}
        className="inline-flex items-center gap-2 rounded-xl border border-[#e8e4df] bg-white px-4 py-2.5 text-sm font-bold text-[#4e5b60] transition hover:border-[#ffb1a1] hover:text-[#ff765d]"
      >
        <ArrowLeft size={16} />
        Назад
      </button>

      <header className="mt-10 text-center">
        <p className="mb-3 inline-flex items-center gap-2 rounded-full bg-[#ffebe6] px-3 py-1.5 text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">
          <Truck size={14} />
          Доставка и оплата
        </p>
        <h1 className="font-display text-3xl font-black uppercase tracking-[-0.02em] text-[#29343a] sm:text-4xl">Доставка и оплата</h1>
        <span className="mx-auto mt-4 block h-1 w-14 rounded-full bg-[#ff765d]" />
      </header>

      <div className="mt-10 overflow-hidden rounded-[28px] border border-[#ffd4ca] bg-white p-2 shadow-[0_16px_40px_rgba(69,54,38,0.08)]">
        <img src="/delivery_car.jpg" alt="Фургон КОТЭ доставляет заказ" className="aspect-[16/9] w-full rounded-[22px] object-cover" />
      </div>

      <section className="mt-10 rounded-[26px] bg-white p-6 shadow-[0_10px_30px_rgba(69,54,38,0.06)] sm:p-9">
        <h2 className="font-display text-xl font-black text-[#ff765d] sm:text-2xl">Условия доставки и оплаты Интернет-магазина КОТЭ</h2>

        <ul className="mt-6 space-y-4">
          {deliveryTerms.map((term) => (
            <li key={term} className="flex gap-3 text-[15px] leading-7 text-[#4e5b60]">
              <span className="mt-3 h-1.5 w-1.5 shrink-0 rounded-full bg-[#ff765d]" aria-hidden="true" />
              <span>{term}</span>
            </li>
          ))}
        </ul>

        <p className="mt-8 rounded-2xl bg-[#fff6f2] p-5 text-sm font-bold leading-6 text-[#29343a]">
          При заказе на сумму, меньше указанной, стоимость доставки уточняется у оператора.
        </p>
      </section>
    </main>
  );
}
