import { useState } from 'react';
import { ChevronDown, RotateCcw, Search, SlidersHorizontal } from 'lucide-react';
import { FILTER_GROUPS, type FilterState, EMPTY_FILTER_STATE } from '@/lib/filters';

type Props = {
  state: FilterState;
  onChange: (state: FilterState) => void;
  resultCount: number;
};

function CollapsibleSection({
  title,
  children,
  defaultOpen = false,
}: {
  title: string;
  children: React.ReactNode;
  defaultOpen?: boolean;
}) {
  const [open, setOpen] = useState(defaultOpen);
  return (
    <div className="border-b border-[#eee9e3] pb-3">
      <button
        onClick={() => setOpen((v) => !v)}
        className="flex w-full items-center justify-between py-2 text-left text-sm font-bold text-[#344147]"
      >
        {title}
        <ChevronDown
          size={16}
          className={`text-[#9da5a4] transition-transform ${open ? 'rotate-180' : ''}`}
        />
      </button>
      {open && <div className="mt-2 space-y-1.5">{children}</div>}
    </div>
  );
}

function OptionCheckbox({
  label,
  checked,
  onChange,
}: {
  label: string;
  checked: boolean;
  onChange: () => void;
}) {
  return (
    <label className="flex cursor-pointer items-center gap-2.5 py-1 text-[13px] text-[#596368] transition hover:text-[#344147]">
      <span
        className={`flex h-4 w-4 shrink-0 items-center justify-center rounded border transition ${
          checked
            ? 'border-[#ff765d] bg-[#ff765d]'
            : 'border-[#d4cec6] bg-white'
        }`}
      >
        {checked && (
          <svg width="10" height="10" viewBox="0 0 10 10" fill="none">
            <path d="M2 5l2 2 4-4" stroke="white" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
          </svg>
        )}
      </span>
      <input type="checkbox" checked={checked} onChange={onChange} className="sr-only" />
      {label}
    </label>
  );
}

export function FilterSidebar({ state, onChange, resultCount }: Props) {
  const [manufacturerQuery, setManufacturerQuery] = useState('');
  const [mobileOpen, setMobileOpen] = useState(false);

  const toggleOption = (groupId: string, label: string) => {
    const current = state.selected[groupId] ?? [];
    const next = current.includes(label)
      ? current.filter((l) => l !== label)
      : [...current, label];
    onChange({
      ...state,
      selected: { ...state.selected, [groupId]: next },
    });
  };

  const reset = () => onChange(EMPTY_FILTER_STATE);

  const activeCount = Object.values(state.selected).reduce(
    (sum, arr) => sum + arr.length,
    0
  ) + (state.priceMin !== null ? 1 : 0) + (state.priceMax !== null ? 1 : 0);

  const manufacturerGroup = FILTER_GROUPS.find((g) => g.id === 'manufacturer');
  const otherGroups = FILTER_GROUPS.filter((g) => g.id !== 'manufacturer' && g.id !== 'price');

  const filteredManufacturers = manufacturerGroup?.options.filter((opt) =>
    opt.label.toLowerCase().includes(manufacturerQuery.trim().toLowerCase())
  ) ?? [];

  const sidebarContent = (
    <div className="flex flex-col gap-0">
      <div className="flex items-center justify-between pb-4">
        <div className="flex items-center gap-2">
          <SlidersHorizontal size={18} className="text-[#ff765d]" />
          <span className="text-sm font-black text-[#29343a]">Фильтры</span>
          {activeCount > 0 && (
            <span className="rounded-full bg-[#ffebe6] px-2 py-0.5 text-[11px] font-bold text-[#ff765d]">
              {activeCount}
            </span>
          )}
        </div>
        {activeCount > 0 && (
          <button
            onClick={reset}
            className="flex items-center gap-1 text-[12px] font-semibold text-[#9da5a4] transition hover:text-[#ff765d]"
          >
            <RotateCcw size={13} /> Сбросить
          </button>
        )}
      </div>

      <CollapsibleSection title="Цена" defaultOpen>
        <div className="flex items-center gap-2 pt-1">
          <input
            type="number"
            min={0}
            placeholder="от"
            value={state.priceMin ?? ''}
            onChange={(e) =>
              onChange({
                ...state,
                priceMin: e.target.value === '' ? null : Math.max(0, Number(e.target.value)),
              })
            }
            className="w-full rounded-lg border border-[#e0d9d0] bg-[#fcfaf7] px-3 py-2 text-[13px] outline-none focus:border-[#ff9a86]"
          />
          <span className="text-[#b8bfbd]">—</span>
          <input
            type="number"
            min={0}
            placeholder="до"
            value={state.priceMax ?? ''}
            onChange={(e) =>
              onChange({
                ...state,
                priceMax: e.target.value === '' ? null : Math.max(0, Number(e.target.value)),
              })
            }
            className="w-full rounded-lg border border-[#e0d9d0] bg-[#fcfaf7] px-3 py-2 text-[13px] outline-none focus:border-[#ff9a86]"
          />
        </div>
      </CollapsibleSection>

      <CollapsibleSection title="Производитель" defaultOpen>
        <div className="relative mb-2">
          <Search className="absolute left-2.5 top-2.5 text-[#96a0a1]" size={14} />
          <input
            value={manufacturerQuery}
            onChange={(e) => setManufacturerQuery(e.target.value)}
            placeholder="Поиск производителя..."
            className="w-full rounded-lg border border-[#e0d9d0] bg-[#fcfaf7] py-2 pl-8 pr-3 text-[12px] outline-none focus:border-[#ff9a86]"
          />
        </div>
        <div className="max-h-52 space-y-1.5 overflow-y-auto pr-1">
          {filteredManufacturers.map((opt) => (
            <OptionCheckbox
              key={opt.label}
              label={opt.label}
              checked={(state.selected.manufacturer ?? []).includes(opt.label)}
              onChange={() => toggleOption('manufacturer', opt.label)}
            />
          ))}
          {filteredManufacturers.length === 0 && (
            <p className="py-2 text-[12px] text-[#9da5a4]">Не найдено</p>
          )}
        </div>
      </CollapsibleSection>

      {otherGroups.map((group) => (
        <CollapsibleSection key={group.id} title={group.title}>
          {group.options.map((opt) => (
            <OptionCheckbox
              key={opt.label}
              label={opt.label}
              checked={(state.selected[group.id] ?? []).includes(opt.label)}
              onChange={() => toggleOption(group.id, opt.label)}
            />
          ))}
        </CollapsibleSection>
      ))}

      <div className="pt-4">
        <p className="text-[12px] text-[#9da5a4]">Найдено: {resultCount} товаров</p>
      </div>
    </div>
  );

  return (
    <>
      <button
        onClick={() => setMobileOpen(true)}
        className="mb-4 flex w-full items-center justify-center gap-2 rounded-xl border border-[#e8e4df] bg-[#fcfaf7] py-3 text-sm font-bold text-[#536166] transition hover:border-[#ff9b88] hover:text-[#ff765d] lg:hidden"
      >
        <SlidersHorizontal size={17} /> Фильтры{activeCount > 0 && ` (${activeCount})`}
      </button>

      <aside className="hidden lg:block">
        <div className="sticky top-4 max-h-[calc(100vh-2rem)] overflow-y-auto rounded-2xl border border-[#eee9e3] bg-[#fcfaf7] p-5">
          {sidebarContent}
        </div>
      </aside>

      {mobileOpen && (
        <div className="fixed inset-0 z-50 lg:hidden" onClick={() => setMobileOpen(false)}>
          <div className="absolute inset-0 bg-[#28343a]/30 backdrop-blur-sm" />
          <div
            className="absolute bottom-0 left-0 right-0 max-h-[85vh] overflow-y-auto rounded-t-3xl bg-[#fcfaf7] p-5"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="mb-3 flex items-center justify-between">
              <span className="text-base font-black text-[#29343a]">Фильтры</span>
              <button
                onClick={() => setMobileOpen(false)}
                className="rounded-full bg-[#f3eee9] p-2 text-[#667276]"
              >
                <ChevronDown size={18} />
              </button>
            </div>
            {sidebarContent}
            <button
              onClick={() => setMobileOpen(false)}
              className="mt-4 w-full rounded-xl bg-[#ff765d] py-3.5 text-sm font-bold text-white"
            >
              Показать {resultCount} товаров
            </button>
          </div>
        </div>
      )}
    </>
  );
}
