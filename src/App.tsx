import { useEffect, useMemo, useState } from 'react';
import { supabase } from '@/lib/supabase';
import { matchesFilters, EMPTY_FILTER_STATE, type FilterState } from '@/lib/filters';
import { stripMeasures } from '@/lib/productName';
import { findSimilarGroups, formatPrice, groupProducts, variantLabel, type Product } from '@/lib/catalog';
import { FilterSidebar } from '@/components/FilterSidebar';
import { AccountDialog } from '@/components/account/AccountDialog';
import { ProductPage } from '@/components/product/ProductPage';
import { DeliveryPage } from '@/components/delivery/DeliveryPage';
import {
  ArrowRight,
  ChevronLeft,
  ChevronRight,
  CircleUserRound,
  Gift,
  Heart,
  Menu,
  PackageCheck,
  PawPrint,
  Search,
  ShoppingBag,
  Sparkles,
  Star,
  Truck,
  X,
} from 'lucide-react';

const PAGE_SIZE = 36;

const PRODUCT_FETCH_PAGE_SIZE = 1000;

async function fetchAllActiveProducts() {
  const rows = [];
  for (let from = 0; ; from += PRODUCT_FETCH_PAGE_SIZE) {
    const { data, error } = await supabase
      .from('pet_products')
      .select('id, group_key, name, sku, subtitle, manufacturer, weight, price, old_price, rating, color, image_url, stock_quantity, sort_order, pet_categories!pet_products_category_id_fkey(slug, name), pet_product_categories(pet_categories(slug, name))')
      .eq('is_active', true)
      .order('sort_order', { ascending: true })
      .order('id', { ascending: true })
      .range(from, from + PRODUCT_FETCH_PAGE_SIZE - 1);
    if (error || !data) {
      console.error('Failed to load products', error);
      return null;
    }
    rows.push(...data);
    if (data.length < PRODUCT_FETCH_PAGE_SIZE) return rows;
  }
}

const heroImage = 'https://images.pexels.com/photos/17186345/pexels-photo-17186345.jpeg?auto=compress&cs=tinysrgb&h=650&w=940';
const catImage = 'https://images.pexels.com/photos/4790612/pexels-photo-4790612.jpeg?auto=compress&cs=tinysrgb&h=650&w=940';

const categoryTones: Array<{ name: string; icon: string; tone: string }> = [
  { name: 'Для кошек', icon: '🐈', tone: 'bg-[#fff0ec]' },
  { name: 'Для собак', icon: '🐕', tone: 'bg-[#fff5df]' },
  { name: 'Подарочные карты', icon: '🎁', tone: 'bg-[#fff0e6]' },
  { name: 'Грызуны', icon: '🐹', tone: 'bg-[#eef8e9]' },
  { name: 'Птицы', icon: '🦜', tone: 'bg-[#eaf5fb]' },
  { name: 'Аквариумистика', icon: '🐠', tone: 'bg-[#eaf4ff]' },
  { name: 'Рептилии', icon: '🐢', tone: 'bg-[#f2f5e4]' },
];

const products: Product[] = [
  { id: 1, name: 'Сухой корм для кошек', subtitle: 'Курица и рис · 1,5 кг', price: 899, oldPrice: 1_099, categories: ['Кошки'], color: 'from-[#ffd9ce] to-[#fff1e5]', rating: 5 },
  { id: 2, name: 'Игрушка «Мышка»', subtitle: 'Натуральная мята · 2 шт.', price: 349, categories: ['Кошки'], color: 'from-[#dff1e8] to-[#f4fbef]', rating: 5 },
  { id: 5, name: 'Royal Canin Renal пауч для кошек при почечной недостаточности, паштет', subtitle: 'Пауч · 85 г', manufacturer: 'Роял Канин (Royal Canin)', price: 211, categories: ['Кошки'], color: 'from-[#ffd9ce] to-[#fff1e5]', rating: 5 },
  { id: 6, name: 'Royal Canin Indoor Appetite Control сухой корм для кошек, склонных к перееданию', subtitle: '0,400 кг · 2,000 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 525, categories: ['Кошки'], color: 'from-[#ffe8c8] to-[#fff7e9]', rating: 5 },
  { id: 7, name: 'Royal Canin Indoor Long Hair сухой корм для кошек с длинной шерстью', subtitle: 'Для живущих в помещении · 0,400 кг · 2 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 717, categories: ['Кошки'], color: 'from-[#f1ddcf] to-[#fff5ec]', rating: 5 },
  { id: 8, name: 'Royal Canin Digestive Care сухой корм для кошек, комфортное пищеварение', subtitle: '0,400 кг · 2 кг · 10 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 869, categories: ['Кошки'], color: 'from-[#e8f0db] to-[#f8fbf0]', rating: 5 },
  { id: 9, name: 'Royal Canin Urinary Care сухой корм для кошек, профилактика МКБ', subtitle: '0,400 кг · 2 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 869, categories: ['Кошки'], color: 'from-[#dff0ed] to-[#f4fbfa]', rating: 5 },
  { id: 10, name: 'Royal Canin Siberian Adult сухой корм для взрослых сибирских кошек', subtitle: '0,400 кг · 2 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 798, categories: ['Кошки'], color: 'from-[#e4e9f5] to-[#f6f7fc]', rating: 5 },
  { id: 11, name: 'Royal Canin Sphynx Adult сухой корм для взрослых кошек породы сфинкс', subtitle: 'От 12 месяцев · 0,400 кг · 2 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 798, categories: ['Кошки'], color: 'from-[#f4ded8] to-[#fff6f3]', rating: 5 },
  { id: 12, name: 'Royal Canin Siamese Adult сухой корм для взрослых сиамских кошек', subtitle: '0,400 кг · 2 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 791, categories: ['Кошки'], color: 'from-[#e8e0f0] to-[#faf7fd]', rating: 5 },
  { id: 13, name: 'Royal Canin Indoor 7+ сухой корм для кошек старше 7 лет', subtitle: 'Для живущих в помещении · 0,400 кг · 1,5 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 717, categories: ['Кошки'], color: 'from-[#e5f0d7] to-[#f9fcf1]', rating: 5 },
  { id: 14, name: 'Royal Canin Hair&Skin Care сухой корм для кошек с чувствительной кожей', subtitle: '0,400 кг · 2 кг · 10 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 869, categories: ['Кошки'], color: 'from-[#f8e7cb] to-[#fff9ed]', rating: 5 },
  { id: 15, name: 'Royal Canin Indoor 27 сухой корм для кошек, живущих в помещении', subtitle: '0,400 кг · 2 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 717, categories: ['Кошки'], color: 'from-[#d9e9f0] to-[#f4fbfd]', rating: 5 },
  { id: 16, name: 'Royal Canin Sterilised 7+ сухой корм для стерилизованных кошек', subtitle: '0,400 кг · 1,5 кг · 3,5 кг', manufacturer: 'Роял Канин (Royal Canin)', price: 691, categories: ['Кошки'], color: 'from-[#f1e4d3] to-[#fffaf1]', rating: 5 },
  { id: 17, name: 'INABA Toromi Milky консервы для кошек: тунец Магуро и куриное филе', subtitle: 'Сурими в овсяном молоке · 80 г', manufacturer: 'Инаба (Inaba)', price: 215, categories: ['Кошки'], color: 'from-[#dcecf4] to-[#f6fbfe]', rating: 5 },
  { id: 18, name: 'INABA Toromi Milky консервы для кошек: тунец Кацуо и куриное филе', subtitle: 'Кацуобуси в овсяном молоке · 80 г', manufacturer: 'Инаба (Inaba)', price: 215, categories: ['Кошки'], color: 'from-[#dcecf4] to-[#f6fbfe]', rating: 5 },
  { id: 19, name: 'INABA Toromi Milky консервы для кошек: тунец Магуро и гребешок', subtitle: 'Куриное филе в овсяном молоке · 80 г', manufacturer: 'Инаба (Inaba)', price: 215, categories: ['Кошки'], color: 'from-[#dcecf4] to-[#f6fbfe]', rating: 5 },
  { id: 20, name: 'Mpets Пеленка многоразовая впитывающая, размер 4 XL 72×115', subtitle: 'Серая', manufacturer: 'MPets', price: 2_264, categories: ['Кошки'], color: 'from-[#dce5e4] to-[#f6fbfa]', rating: 5 },
  { id: 21, name: 'Mpets Пеленка многоразовая впитывающая, размер 3 L 68×100', subtitle: 'Серая', manufacturer: 'MPets', price: 1_922, categories: ['Кошки'], color: 'from-[#dce5e4] to-[#f6fbfa]', rating: 5 },
  { id: 22, name: 'Mpets Пеленка многоразовая впитывающая, размер 2 M 60×85', subtitle: 'Серая', manufacturer: 'MPets', price: 1_495, categories: ['Кошки'], color: 'from-[#dce5e4] to-[#f6fbfa]', rating: 5 },
  { id: 23, name: 'Mpets Пеленка многоразовая впитывающая, размер 1 S 45×60', subtitle: 'Серая', manufacturer: 'MPets', price: 844, categories: ['Кошки'], color: 'from-[#dce5e4] to-[#f6fbfa]', rating: 5 },
  { id: 24, name: 'Mpets Keep Calm успокаивающий феромон для кошек', subtitle: 'Флакон 48 мл и диффузор', manufacturer: 'MPets', price: 2_563, categories: ['Кошки'], color: 'from-[#e8def0] to-[#fbf7fd]', rating: 5 },
  { id: 25, name: 'Mpets Зубная щетка-напальчник 360 градусов', subtitle: '2×2×4,2 см · 2 шт. в упаковке', manufacturer: 'MPets', price: 317, categories: ['Кошки'], color: 'from-[#e4f0dc] to-[#f7fbf2]', rating: 5 },
  { id: 26, name: 'Mpets Зубная паста DENTAL отбеливающая для собак и кошек', subtitle: 'Зеленый чай и мята · 100 мл', manufacturer: 'MPets', price: 430, categories: ['Кошки'], color: 'from-[#e4f0dc] to-[#f7fbf2]', rating: 5 },
  { id: 27, name: 'Mpets Зубная паста DENTAL для чувствительных десен', subtitle: 'Тунец · 100 мл', manufacturer: 'MPets', price: 430, categories: ['Кошки'], color: 'from-[#e4f0dc] to-[#f7fbf2]', rating: 5 },
  { id: 28, name: 'СВ Воротник защитный надувной для кошек и собак L', subtitle: 'Обхват шеи 33–46 см', manufacturer: 'СВ', price: 1_298, categories: ['Кошки'], color: 'from-[#dceaf3] to-[#f5fbff]', rating: 5 },
  { id: 29, name: 'СВ Воротник защитный надувной для кошек и собак S', subtitle: 'Обхват шеи 15–25 см', manufacturer: 'СВ', price: 1_096, categories: ['Кошки'], color: 'from-[#dceaf3] to-[#f5fbff]', rating: 5 },
  { id: 30, name: 'СВ Воротник защитный надувной для кошек и собак M', subtitle: 'Обхват шеи 22–33 см', manufacturer: 'СВ', price: 1_120, categories: ['Кошки'], color: 'from-[#dceaf3] to-[#f5fbff]', rating: 5 },
  { id: 31, name: 'МИСТЕР КРАНЧ Миска Bamboo керамическая на бамбуковой подставке', subtitle: 'Сливочная · 860 мл', manufacturer: 'Мистер Кранч (Mr.Kranch)', price: 1_108, categories: ['Кошки'], color: 'from-[#f0e0ca] to-[#fff8ed]', rating: 5 },
  { id: 32, name: 'МИСТЕР КРАНЧ Миска Bamboo керамическая на бамбуковой подставке', subtitle: 'Сливочная · 470 мл', manufacturer: 'Мистер Кранч (Mr.Kranch)', price: 805, categories: ['Кошки'], color: 'from-[#f0e0ca] to-[#fff8ed]', rating: 5 },
  { id: 33, name: 'ПЧЕЛОДАР Антиколтун спрей для распутывания шерсти животных', subtitle: '125 мл', manufacturer: 'Пчелодар', price: 362, categories: ['Кошки'], color: 'from-[#f1e2c8] to-[#fff9ed]', rating: 5 },
  { id: 34, name: 'БЛИТЦ Sensitive сухой корм для взрослых кошек с чувствительным пищеварением', subtitle: 'С ягненком · 0,400 кг · 1,8 кг', manufacturer: 'Блитц (Blitz)', price: 291, categories: ['Кошки'], color: 'from-[#f5d9c9] to-[#fff4ec]', rating: 5 },
  { id: 38, name: 'ТИТБИТ Вкусный микс 3 вида лакомств для кошек', subtitle: 'Мусс и коктейли · 45 г', manufacturer: 'Тит Бит (Tit Bit)', price: 156, categories: ['Кошки'], color: 'from-[#f5e5be] to-[#fff9e7]', rating: 5 },
  { id: 39, name: 'Mpets Пеленки ECO из бамбукового волокна', subtitle: '60×60 · 50 шт. в упаковке', manufacturer: 'MPets', price: 1_537, categories: ['Кошки'], color: 'from-[#dcefdc] to-[#f6fcf4]', rating: 5 },
  { id: 40, name: 'Mpets Пеленки EASY FIX с фиксирующими полосками', subtitle: '90×60 · 30 шт. в упаковке', manufacturer: 'MPets', price: 1_309, categories: ['Кошки'], color: 'from-[#dcefdc] to-[#f6fcf4]', rating: 5 },
];

const CATALOG_CATEGORY_BY_SLUG: Record<string, string> = {
  cats: 'Кошки',
  dogs: 'Собаки',
  'gift-cards': 'Подарочные карты',
};

type CategoryRelation = { slug: string; name: string } | Array<{ slug: string; name: string }> | null;

function getCatalogCategory(relation: CategoryRelation) {
  const category = Array.isArray(relation) ? relation[0] : relation;
  if (!category) return 'Прочее';
  return CATALOG_CATEGORY_BY_SLUG[category.slug] ?? category.name;
}

function readOpenedProductKey() {
  const match = window.location.hash.match(/^#product\/(.+)$/);
  return match ? decodeURIComponent(match[1]) : null;
}

function App() {
  const [catalogProducts, setCatalogProducts] = useState<Product[]>(products);
  const [selectedVariants, setSelectedVariants] = useState<Record<string, string | number>>({});
  const [cart, setCart] = useState<Array<string | number>>([]);
  const [liked, setLiked] = useState<Array<string | number>>([]);
  const [activeCategory, setActiveCategory] = useState('Все товары');
  const [search, setSearch] = useState('');
  const [cartOpen, setCartOpen] = useState(false);
  const [menuOpen, setMenuOpen] = useState(false);
  const [accountOpen, setAccountOpen] = useState(false);
  const [currentPage, setCurrentPage] = useState(1);
  const [filterState, setFilterState] = useState<FilterState>(EMPTY_FILTER_STATE);
  const [openedProductKey, setOpenedProductKey] = useState<string | null>(readOpenedProductKey);
  const [isDeliveryOpen, setDeliveryOpen] = useState(() => window.location.hash === '#delivery');
  const [catalogLoaded, setCatalogLoaded] = useState(false);

  useEffect(() => {
    const loadCatalog = async () => {
      const data = await fetchAllActiveProducts();
      setCatalogLoaded(true);
      if (!data) return;

      const databaseProducts: Product[] = data.map((product) => ({
        id: product.id,
        groupKey: product.group_key ?? undefined,
        name: product.name,
        subtitle: product.subtitle,
        manufacturer: product.manufacturer ?? undefined,
        sku: product.sku ?? undefined,
        weight: product.weight ?? undefined,
        price: product.price === null ? null : Number(product.price),
        oldPrice: Number(product.old_price) > 0 ? Number(product.old_price) : undefined,
        categories: [...new Set([product.pet_categories, ...(product.pet_product_categories ?? []).map((link) => link.pet_categories)].map(getCatalogCategory))],
        color: product.color,
        imageUrl: product.image_url ?? undefined,
        stock: product.stock_quantity,
        rating: Number(product.rating),
      }));

      setCatalogProducts(databaseProducts);
    };

    void loadCatalog();
  }, []);

  useEffect(() => {
    const handleHashChange = () => {
      setOpenedProductKey(readOpenedProductKey());
      setDeliveryOpen(window.location.hash === '#delivery');
    };
    window.addEventListener('hashchange', handleHashChange);
    return () => window.removeEventListener('hashchange', handleHashChange);
  }, []);

  useEffect(() => {
    if (openedProductKey !== null || isDeliveryOpen) {
      window.scrollTo({ top: 0 });
      return;
    }
    if (window.location.hash === '#catalog') document.getElementById('catalog')?.scrollIntoView({ block: 'start' });
  }, [openedProductKey, isDeliveryOpen]);

  const catalogGroups = useMemo(() => groupProducts(catalogProducts), [catalogProducts]);

  const openedGroup = useMemo(() => {
    if (openedProductKey === null) return null;
    return catalogGroups.find((group) => String(group.groupKey ?? group.id) === openedProductKey) ?? null;
  }, [catalogGroups, openedProductKey]);

  const similarGroups = useMemo(() => (openedGroup ? findSimilarGroups(openedGroup, catalogGroups) : []), [openedGroup, catalogGroups]);

  const filteredProducts = useMemo(() => {
    const query = search.trim().toLowerCase();
    const matchingProducts = catalogProducts.filter((product) => {
      const matchesCategory = activeCategory === 'Все товары' || product.categories.includes(activeCategory);
      const matchesSearch = !query || `${product.name} ${product.subtitle} ${product.sku ?? ''}`.toLowerCase().includes(query);
      return matchesCategory && matchesSearch;
    });
    const grouped = groupProducts(matchingProducts);

    const hasFilters =
      filterState.priceMin !== null ||
      filterState.priceMax !== null ||
      Object.values(filterState.selected).some((arr) => arr.length > 0);

    if (!hasFilters) return grouped;

    return grouped.filter((product) => {
      const variants = product.variants ?? [product];
      return variants.some((variant) => {
        const text = `${variant.name} ${variant.subtitle}`.toLowerCase();
        return matchesFilters(text, variant.manufacturer, variant.price, filterState);
      });
    });
  }, [activeCategory, catalogProducts, search, filterState]);

  const totalPages = Math.max(1, Math.ceil(filteredProducts.length / PAGE_SIZE));
  const safePage = Math.min(currentPage, totalPages);
  const pagedProducts = filteredProducts.slice((safePage - 1) * PAGE_SIZE, safePage * PAGE_SIZE);

  useEffect(() => {
    setCurrentPage(1);
  }, [activeCategory, search, filterState]);

  useEffect(() => {
    document.getElementById('catalog')?.scrollIntoView({ behavior: 'smooth', block: 'start' });
  }, [safePage]);

  const cartProducts = catalogProducts.filter((product) => cart.includes(product.id));
  const cartTotal = cartProducts.reduce((total, product) => total + (product.price ?? 0), 0);

  const addToCart = (id: string | number) => setCart((current) => (current.includes(id) ? current : [...current, id]));
  const toggleLike = (id: string | number) => setLiked((current) => current.includes(id) ? current.filter((item) => item !== id) : [...current, id]);

  const categoryCounts = useMemo(() => {
    const countCards = (category: string) => groupProducts(catalogProducts.filter((p) => p.categories.includes(category))).length;
    const fmt = (n: number) => `${n.toLocaleString('ru-RU')} товаров`;
    return new Map<string, string>([
      ['Для кошек', fmt(countCards('Кошки'))],
      ['Для собак', fmt(countCards('Собаки'))],
      ['Подарочные карты', fmt(countCards('Подарочные карты'))],
      ['Грызуны', 'Скоро'],
      ['Птицы', 'Скоро'],
      ['Аквариумистика', 'Скоро'],
      ['Рептилии', 'Скоро'],
    ]);
  }, [catalogProducts]);

  return (
    <div className="min-h-screen bg-[#fcfaf7] text-[#29343a]">
      <div className="bg-[#28343a] px-5 py-2 text-center text-xs font-medium text-white/80">
        Бесплатная доставка от 2 000 ₽ по всей России <span className="mx-2 text-[#ff8269]">·</span> Заботимся о ваших любимцах каждый день
      </div>

      <header className="border-b border-[#ece5dc] bg-[#fcfaf7]/95 backdrop-blur-sm">
        <div className="mx-auto flex max-w-7xl items-center justify-between gap-6 px-5 py-5 lg:px-8">
          <a href="#top" className="flex items-center gap-3" aria-label="КОТЭ — на главную">
            <div className="relative flex h-12 w-12 items-center justify-center rounded-[18px] bg-[#ff765d] text-white shadow-[0_8px_22px_rgba(255,118,92,0.25)]">
              <PawPrint size={27} strokeWidth={2.4} />
              <span className="absolute -right-1 -top-1 h-3 w-3 rounded-full border-2 border-[#fcfaf7] bg-[#f9c84a]" />
            </div>
            <div>
              <div className="font-display text-[28px] font-black leading-none tracking-[-0.08em] text-[#28343a]">КОТЭ</div>
              <div className="mt-1 text-[10px] font-semibold uppercase tracking-[0.18em] text-[#ff765d]">магазин заботы</div>
            </div>
          </a>

          <nav className={`${menuOpen ? 'absolute left-5 right-5 top-[84px] z-30 flex' : 'hidden'} flex-col gap-4 rounded-2xl border border-[#eee6dd] bg-white p-5 shadow-xl md:static md:flex md:flex-row md:items-center md:border-0 md:bg-transparent md:p-0 md:shadow-none`}>
            {['Каталог', 'О нас', 'Доставка', 'Блог'].map((item) => <a key={item} href={`#${item === 'Каталог' ? 'catalog' : 'about'}`} className="text-sm font-semibold text-[#4e5b60] transition-colors hover:text-[#ff765d]">{item}</a>)}
            <a href="#offers" className="flex items-center gap-1 text-sm font-semibold text-[#ff765d]">Акции <span className="rounded-full bg-[#ffebe6] px-1.5 py-0.5 text-[10px]">−20%</span></a>
          </nav>

          <div className="flex items-center gap-2">
            <button onClick={() => setAccountOpen(true)} className="rounded-xl p-3 text-[#58676d] transition-colors hover:bg-[#fff0ec] hover:text-[#ff765d]" aria-label="Личный кабинет"><CircleUserRound size={20} /></button>
            <button onClick={() => setCartOpen(true)} className="relative flex items-center gap-2 rounded-xl bg-[#fff0ec] px-3 py-3 text-sm font-bold text-[#ff765d] transition-transform hover:-translate-y-0.5" aria-label="Открыть корзину">
              <ShoppingBag size={20} /> <span className="hidden sm:inline">Корзина</span>
              {cart.length > 0 && <span className="absolute -right-2 -top-2 flex h-5 min-w-5 items-center justify-center rounded-full bg-[#ff765d] px-1 text-[11px] text-white">{cart.length}</span>}
            </button>
            <button onClick={() => setMenuOpen((open) => !open)} className="rounded-xl p-3 text-[#58676d] md:hidden" aria-label="Открыть меню">{menuOpen ? <X size={21} /> : <Menu size={21} />}</button>
          </div>
        </div>
      </header>

      {openedProductKey !== null ? (
        <ProductPage
          group={openedGroup}
          similarGroups={similarGroups}
          isLoading={!catalogLoaded}
          selectedVariantId={selectedVariants[openedProductKey]}
          onSelectVariant={(variantId) => setSelectedVariants((current) => ({ ...current, [openedProductKey]: variantId }))}
          cart={cart}
          liked={liked}
          onAddToCart={addToCart}
          onToggleLike={toggleLike}
        />
      ) : isDeliveryOpen ? (
        <DeliveryPage />
      ) : (
      <main id="top">
        <section className="mx-auto max-w-7xl px-5 pb-12 pt-8 lg:px-8 lg:pt-12">
          <div className="grid min-h-[420px] overflow-hidden rounded-[32px] bg-[#f7dfd5] lg:grid-cols-[1.05fr_0.95fr]">
            <div className="relative flex flex-col justify-center overflow-hidden px-7 py-12 sm:px-12 lg:px-16">
              <div className="absolute -left-16 -top-16 h-56 w-56 rounded-full bg-[#ffd0bd]/60" />
              <div className="absolute -bottom-24 right-12 h-64 w-64 rounded-full border-[24px] border-[#f8c4ad]/40" />
              <div className="relative z-10">
                <div className="mb-5 inline-flex items-center gap-2 rounded-full bg-white/70 px-3 py-2 text-xs font-bold uppercase tracking-[0.12em] text-[#e76550]"><Sparkles size={15} /> Новый сезон заботы</div>
                <h1 className="max-w-xl font-display text-5xl font-black leading-[0.98] tracking-[-0.055em] text-[#29343a] sm:text-6xl">Всё самое нужное для <span className="text-[#ff765d]">счастливых</span> хвостиков</h1>
                <p className="mt-6 max-w-md text-base leading-7 text-[#596368]">Корма, игрушки и забота с доставкой прямо к вашей двери. Выбирайте лучшее для тех, кто всегда рядом.</p>
                <div className="mt-8 flex flex-wrap gap-3"><a href="#catalog" className="inline-flex items-center gap-2 rounded-xl bg-[#ff765d] px-5 py-3.5 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.25)] transition hover:-translate-y-0.5 hover:bg-[#ef694f]">Смотреть каталог <ArrowRight size={17} /></a><a href="#offers" className="inline-flex items-center gap-2 rounded-xl bg-white/80 px-5 py-3.5 text-sm font-bold text-[#4e5b60] transition hover:bg-white">Узнать об акциях</a></div>
              </div>
            </div>
            <div className="relative min-h-[300px] overflow-hidden bg-[#ead3c5]">
              <img src={heroImage} alt="Два счастливых золотистых ретривера" className="h-full w-full object-cover" />
              <div className="absolute inset-0 bg-gradient-to-r from-[#f7dfd5]/50 via-transparent to-transparent lg:from-[#f7dfd5]/10" />
              <div className="absolute bottom-6 left-6 rounded-2xl bg-white/90 px-4 py-3 shadow-lg backdrop-blur-sm"><div className="flex items-center gap-1 text-[#f5b936]"><Star size={14} fill="currentColor" /><Star size={14} fill="currentColor" /><Star size={14} fill="currentColor" /><Star size={14} fill="currentColor" /><Star size={14} fill="currentColor" /></div><div className="mt-1 text-xs font-semibold text-[#536065]">Любим более 12 000 семей</div></div>
            </div>
          </div>
        </section>

        <section className="mx-auto max-w-7xl px-5 pb-14 lg:px-8">
          <div className="mb-6 flex items-end justify-between"><div><p className="mb-2 text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">Выбирайте с любовью</p><h2 className="font-display text-3xl font-black tracking-[-0.04em] text-[#29343a]">Категории товаров</h2></div><a href="#catalog" className="hidden items-center gap-1 text-sm font-bold text-[#ff765d] sm:flex">Весь каталог <ChevronRight size={17} /></a></div>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-4 lg:grid-cols-7">
            {categoryTones.map((category) => <button key={category.name} onClick={() => { setActiveCategory(category.name === 'Для кошек' ? 'Кошки' : category.name === 'Для собак' ? 'Собаки' : category.name === 'Подарочные карты' ? 'Подарочные карты' : 'Все товары'); document.getElementById('catalog')?.scrollIntoView({ behavior: 'smooth' }); }} className={`group rounded-2xl p-4 text-left transition hover:-translate-y-1 hover:shadow-md ${category.tone}`}><div className="mb-5 text-4xl transition-transform group-hover:scale-110">{category.icon}</div><div className="text-sm font-bold text-[#344147]">{category.name}</div><div className="mt-1 text-[11px] text-[#7a8587]">{categoryCounts.get(category.name) ?? ''}</div></button>)}
          </div>
        </section>

        <section id="offers" className="mx-auto grid max-w-7xl gap-4 px-5 pb-14 lg:grid-cols-[1.4fr_1fr] lg:px-8">
          <div className="relative overflow-hidden rounded-[26px] bg-[#e5f1df] p-7 sm:p-9"><div className="relative z-10 max-w-sm"><div className="mb-3 flex h-10 w-10 items-center justify-center rounded-xl bg-white text-[#71a65b]"><Gift size={21} /></div><h3 className="font-display text-3xl font-black tracking-[-0.04em] text-[#31423a]">Подарок для нового друга</h3><p className="mt-2 text-sm leading-6 text-[#627168]">Скидка 15% на первый заказ по промокоду <strong className="text-[#4b7b43]">ЛАПКА</strong></p><button className="mt-5 inline-flex items-center gap-2 text-sm font-bold text-[#4b7b43]">Забрать скидку <ArrowRight size={16} /></button></div><PawPrint className="absolute -bottom-10 -right-5 rotate-12 text-[#cbe3c0]" size={190} strokeWidth={1} /></div>
          <div className="relative overflow-hidden rounded-[26px] bg-[#fff0e0] p-7 sm:p-9"><div className="relative z-10 max-w-xs"><div className="mb-3 flex h-10 w-10 items-center justify-center rounded-xl bg-white text-[#e69a3c]"><Truck size={21} /></div><h3 className="font-display text-3xl font-black tracking-[-0.04em] text-[#4d4035]">Доставим бережно</h3><p className="mt-2 text-sm leading-6 text-[#816f60]">Заказы от 2 000 ₽ привезём бесплатно и точно в срок.</p></div><PackageCheck className="absolute -bottom-5 -right-1 text-[#f6d2a9]" size={145} strokeWidth={1.2} /></div>
        </section>

        <section id="catalog" className="bg-white py-14">
          <div className="mx-auto max-w-7xl px-5 lg:px-8">
            <div className="flex flex-col gap-5 sm:flex-row sm:items-end sm:justify-between"><div><p className="mb-2 text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">Любимчики покупателей</p><h2 className="font-display text-3xl font-black tracking-[-0.04em] text-[#29343a]">Популярные товары</h2></div><div className="relative w-full sm:w-64"><Search className="absolute left-3 top-3.5 text-[#96a0a1]" size={18} /><input value={search} onChange={(event) => setSearch(event.target.value)} placeholder="Найти товар..." className="w-full rounded-xl border border-[#e8e4df] bg-[#fcfaf7] py-3 pl-10 pr-4 text-sm outline-none transition focus:border-[#ff9a86] focus:ring-4 focus:ring-[#ffebe6]" /></div></div>
            <div className="mt-8 flex items-center gap-2 overflow-x-auto pb-2">{['Все товары', 'Кошки', 'Собаки', 'Подарочные карты'].map((tab) => <button key={tab} onClick={() => setActiveCategory(tab)} className={`whitespace-nowrap rounded-full px-4 py-2 text-sm font-semibold transition ${activeCategory === tab ? 'bg-[#ff765d] text-white' : 'bg-[#f7f3ef] text-[#718083] hover:bg-[#ffebe6] hover:text-[#ff765d]'}`}>{tab}</button>)}</div>
            <div className="mt-6 grid gap-6 lg:grid-cols-[260px_1fr]">
              <FilterSidebar state={filterState} onChange={setFilterState} resultCount={filteredProducts.length} />
              <div className="grid grid-cols-2 gap-3 sm:gap-4 xl:grid-cols-3">{pagedProducts.map((product) => {
              const variants = product.variants ?? [product];
              const groupKey = String(product.groupKey ?? product.id);
              const selectedVariantId = selectedVariants[groupKey] ?? product.id;
              const selectedVariant = variants.find((variant) => variant.id === selectedVariantId) ?? product;

              return <article key={groupKey} className="group relative rounded-[22px] border border-[#eee9e3] bg-[#fcfaf7] p-3 transition hover:-translate-y-1 hover:border-[#ffd4ca] hover:shadow-[0_16px_32px_rgba(69,54,38,0.08)]"><div className={`relative flex h-48 items-center justify-center overflow-hidden rounded-[17px] bg-white sm:h-80`}><a href={`#product/${encodeURIComponent(groupKey)}`} className="absolute inset-0 z-0" aria-label={`Открыть товар: ${stripMeasures(selectedVariant.name)}`} />{selectedVariant.imageUrl && <img src={selectedVariant.imageUrl} alt={selectedVariant.name} loading="lazy" className="pointer-events-none absolute inset-0 h-full w-full object-contain p-2" />}<div className="text-center"><div className="mb-2 font-display text-6xl font-black text-[#ffffff]/80">{String(selectedVariant.id).length % 2 === 0 ? '♡' : '✦'}</div><div className="text-xs font-bold uppercase tracking-[0.18em] text-[#ffffff]/70">КОТЭ selection</div></div><button onClick={() => toggleLike(selectedVariant.id)} className={`absolute right-3 top-3 rounded-full bg-white/80 p-2 transition hover:bg-white ${liked.includes(selectedVariant.id) ? 'text-[#ff765d]' : 'text-[#9aa2a2]'}`} aria-label="Добавить в избранное"><Heart size={17} fill={liked.includes(selectedVariant.id) ? 'currentColor' : 'none'} /></button></div><div className="px-1 pb-1 pt-4"><div className="mb-2 flex items-center gap-1 text-[#f4b63c]">{Array.from({ length: 5 }).map((_, index) => <Star key={index} size={12} fill={index < selectedVariant.rating ? 'currentColor' : 'none'} />)}<span className="ml-1 text-[11px] text-[#9da5a4]">{selectedVariant.rating}.0</span></div><h3 className="line-clamp-3 font-semibold leading-5 text-[#344147]"><a href={`#product/${encodeURIComponent(groupKey)}`} className="transition hover:text-[#ff765d]">{stripMeasures(selectedVariant.name)}</a></h3>{selectedVariant.manufacturer && <p className="mt-2 text-[11px] font-semibold text-[#a06b5d]">Производитель: {selectedVariant.manufacturer}</p>}{selectedVariant.weight && <p className="mt-1 text-xs font-semibold text-[#344147]">{selectedVariant.weight}</p>}<p className="mt-1 text-xs text-[#899294]">{selectedVariant.subtitle}</p>{selectedVariant.stock === 0 && <p className="mt-1 text-xs font-bold text-[#c4472f]">Нет в наличии</p>}{variants.length > 1 && <div className="mt-3 flex flex-wrap gap-2">{variants.map((variant) => <button key={variant.id} onClick={() => setSelectedVariants((current) => ({ ...current, [groupKey]: variant.id }))} className={`rounded-lg border px-2.5 py-1.5 text-xs font-semibold transition ${selectedVariant.id === variant.id ? 'border-[#ff765d] bg-[#fff0ec] text-[#ff765d]' : 'border-[#e8e4df] bg-white text-[#718083] hover:border-[#ffb1a1]'}`}>{variantLabel(variant)}</button>)}</div>}<div className="mt-4 flex items-center justify-between"><div>{selectedVariant.price === null ? <span className="text-sm font-bold text-[#a06b5d]">Цена уточняется</span> : <><span className="text-lg font-black text-[#29343a]">{formatPrice(selectedVariant.price)}</span>{selectedVariant.oldPrice && <span className="ml-2 text-xs text-[#adb3b1] line-through">{formatPrice(selectedVariant.oldPrice)}</span>}</>}</div><button disabled={selectedVariant.price === null || selectedVariant.stock === 0} onClick={() => addToCart(selectedVariant.id)} className={`rounded-xl p-2.5 transition ${selectedVariant.price === null || selectedVariant.stock === 0 ? 'cursor-not-allowed bg-[#f0ece8] text-[#b8bfbd]' : cart.includes(selectedVariant.id) ? 'bg-[#dcefe1] text-[#5a9761]' : 'bg-[#ffebe6] text-[#ff765d] hover:bg-[#ff765d] hover:text-white'}`} aria-label={selectedVariant.price === null ? 'Цена уточняется' : selectedVariant.stock === 0 ? 'Нет в наличии' : 'Добавить в корзину'}>{cart.includes(selectedVariant.id) ? <PackageCheck size={18} /> : <ShoppingBag size={18} />}</button></div></div></article>;
            })}</div></div>{filteredProducts.length === 0 && <div className="rounded-2xl bg-[#fcfaf7] py-14 text-center text-sm text-[#7b8888]">По вашему запросу ничего не найдено</div>}
            {totalPages > 1 && (
              <div className="mt-10 flex flex-col items-center gap-4">
                <div className="flex items-center gap-1.5">
                  <button
                    onClick={() => setCurrentPage((page) => Math.max(1, page - 1))}
                    disabled={safePage === 1}
                    className="flex h-10 w-10 items-center justify-center rounded-xl border border-[#e8ded5] text-[#536166] transition hover:border-[#ff9b88] hover:text-[#ff765d] disabled:cursor-not-allowed disabled:opacity-40"
                    aria-label="Предыдущая страница"
                  >
                    <ChevronLeft size={18} />
                  </button>
                  {Array.from({ length: totalPages }).map((_, index) => {
                    const pageNumber = index + 1;
                    const isCurrent = pageNumber === safePage;
                    if (
                      pageNumber !== 1 &&
                      pageNumber !== totalPages &&
                      Math.abs(pageNumber - safePage) > 1
                    ) {
                      if (pageNumber === safePage - 2 || pageNumber === safePage + 2) {
                        return <span key={pageNumber} className="px-1 text-sm text-[#b8bfbd]">…</span>;
                      }
                      return null;
                    }
                    return (
                      <button
                        key={pageNumber}
                        onClick={() => setCurrentPage(pageNumber)}
                        className={`flex h-10 min-w-10 items-center justify-center rounded-xl px-3 text-sm font-bold transition ${
                          isCurrent
                            ? 'bg-[#ff765d] text-white shadow-[0_8px_18px_rgba(255,118,92,0.22)]'
                            : 'border border-[#e8ded5] text-[#536166] hover:border-[#ff9b88] hover:text-[#ff765d]'
                        }`}
                      >
                        {pageNumber}
                      </button>
                    );
                  })}
                  <button
                    onClick={() => setCurrentPage((page) => Math.min(totalPages, page + 1))}
                    disabled={safePage === totalPages}
                    className="flex h-10 w-10 items-center justify-center rounded-xl border border-[#e8ded5] text-[#536166] transition hover:border-[#ff9b88] hover:text-[#ff765d] disabled:cursor-not-allowed disabled:opacity-40"
                    aria-label="Следующая страница"
                  >
                    <ChevronRight size={18} />
                  </button>
                </div>
                <p className="text-xs text-[#9da5a4]">
                  Страница {safePage} из {totalPages} · {filteredProducts.length} товаров
                </p>
              </div>
            )}
          </div>
        </section>

        <section id="about" className="mx-auto grid max-w-7xl items-center gap-10 px-5 py-16 lg:grid-cols-2 lg:px-8"><div className="relative overflow-hidden rounded-[30px] bg-[#f3e1d4] p-3"><img src={catImage} alt="Кот смотрит в камеру" className="h-[340px] w-full rounded-[22px] object-cover" /><div className="absolute bottom-7 left-7 rounded-2xl bg-white px-4 py-3 shadow-lg"><div className="font-display text-2xl font-black text-[#ff765d]">12 лет</div><div className="text-xs font-semibold text-[#667276]">рядом с вами</div></div></div><div><p className="mb-3 text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">Немного о нас</p><h2 className="font-display text-4xl font-black leading-tight tracking-[-0.05em] text-[#29343a]">Мы знаем, как много значит быть рядом</h2><p className="mt-5 max-w-lg text-[15px] leading-7 text-[#738082]">КОТЭ — это больше, чем зоомагазин. Мы отбираем товары, которые сами с радостью подарили бы своим питомцам, и всегда готовы подсказать, что подойдёт именно вашему любимцу.</p><div className="mt-7 grid grid-cols-2 gap-4"><div className="rounded-2xl bg-[#fff4ef] p-4"><div className="font-display text-2xl font-black text-[#ff765d]">100%</div><div className="mt-1 text-xs font-semibold text-[#798487]">проверенных брендов</div></div><div className="rounded-2xl bg-[#f0f7ed] p-4"><div className="font-display text-2xl font-black text-[#6ca45a]">24/7</div><div className="mt-1 text-xs font-semibold text-[#798487]">на связи с вами</div></div></div></div></section>
      </main>
      )}

     <footer className="bg-[#28343a] px-5 py-10 text-white lg:px-8">
  <div className="mx-auto flex max-w-7xl flex-col gap-7 sm:flex-row sm:items-center sm:justify-between">
    <div>
      <div className="font-display text-3xl font-black tracking-[-0.07em]">
        КОТЭ
      </div>
      <p className="mt-2 text-sm text-white/55">
        Всё лучшее — для тех, кто любит вас без условий.
      </p>
    </div>
    <div className="flex flex-wrap gap-x-6 gap-y-3 text-sm text-white/70">
      <a href="#catalog" className="transition hover:text-white">
        Каталог
      </a>
      <a href="#about" className="transition hover:text-white">
        О нас
      </a>
      <a href="#offers" className="transition hover:text-white">
        Доставка
      </a>
      <a href="#top" className="transition hover:text-white">
        Наверх ↑
      </a>
      <a href="#admin" className="transition hover:text-white">
        Управление товарами
      </a>
    </div>
  </div>
</footer>


      {accountOpen && <AccountDialog onClose={() => setAccountOpen(false)} />}
      {cartOpen && <div className="fixed inset-0 z-50 flex justify-end bg-[#28343a]/30 backdrop-blur-sm" onClick={() => setCartOpen(false)}><aside className="h-full w-full max-w-md bg-[#fcfaf7] p-6 shadow-2xl" onClick={(event) => event.stopPropagation()}><div className="flex items-center justify-between"><div><p className="text-xs font-bold uppercase tracking-[0.15em] text-[#ff765d]">Ваши покупки</p><h2 className="mt-1 font-display text-3xl font-black tracking-[-0.05em]">Корзина</h2></div><button onClick={() => setCartOpen(false)} className="rounded-full bg-[#f3eee9] p-2 text-[#667276]" aria-label="Закрыть корзину"><X size={20} /></button></div>{cartProducts.length === 0 ? <div className="flex h-[70vh] flex-col items-center justify-center text-center"><ShoppingBag className="text-[#f7c3b6]" size={48} strokeWidth={1.4} /><p className="mt-4 font-semibold text-[#4e5b60]">В корзине пока пусто</p><p className="mt-2 text-sm text-[#899294]">Добавьте что-нибудь полезное для любимца</p></div> : <><div className="mt-8 space-y-3">{cartProducts.map((product) => <div key={product.id} className="flex items-center gap-3 rounded-2xl bg-white p-3"><div className={`flex h-16 w-16 shrink-0 items-center justify-center overflow-hidden rounded-xl bg-gradient-to-br ${product.color} text-2xl text-white`}>{product.imageUrl ? <img src={product.imageUrl} alt="" loading="lazy" className="h-full w-full object-cover" /> : '✦'}</div><div className="min-w-0 flex-1"><div className="truncate text-sm font-bold text-[#344147]">{product.name}</div><div className="mt-1 text-xs text-[#899294]">{product.subtitle}</div><div className="mt-2 font-black text-[#ff765d]">{product.price === null ? 'Цена уточняется' : formatPrice(product.price)}</div></div><button onClick={() => setCart((current) => current.filter((id) => id !== product.id))} className="rounded-lg p-2 text-[#a2acab] hover:bg-[#fff0ec] hover:text-[#ff765d]" aria-label="Удалить товар"><X size={16} /></button></div>)}</div><div className="absolute bottom-0 right-0 w-full max-w-md border-t border-[#eee7df] bg-[#fcfaf7] p-6"><div className="mb-4 flex items-center justify-between"><span className="font-semibold text-[#667276]">Итого</span><span className="text-2xl font-black text-[#29343a]">{formatPrice(cartTotal)}</span></div><button className="w-full rounded-xl bg-[#ff765d] py-4 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.22)] transition hover:bg-[#ef694f]">Перейти к оформлению</button></div></>}</aside></div>}
    </div>
  );
}

export default App;
