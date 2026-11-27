import { useEffect, type ReactNode } from 'react';
import { X } from 'lucide-react';

type DialogProps = {
  title: string;
  onClose: () => void;
  children: ReactNode;
};

export function Dialog({ title, onClose, children }: DialogProps) {
  useEffect(() => {
    const handleKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [onClose]);

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center bg-[#28343a]/40 p-4 backdrop-blur-sm" onClick={onClose}>
      <div
        role="dialog"
        aria-modal="true"
        aria-label={title}
        className="max-h-[90vh] w-full max-w-2xl overflow-y-auto rounded-[24px] bg-white p-6 shadow-2xl sm:p-8"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="mb-6 flex items-start justify-between gap-4">
          <h2 className="font-display text-2xl font-black tracking-[-0.04em] text-[#29343a]">{title}</h2>
          <button
            type="button"
            onClick={onClose}
            className="rounded-full bg-[#f3eee9] p-2 text-[#667276] transition hover:bg-[#ffebe6] hover:text-[#ff765d]"
            aria-label="Закрыть"
          >
            <X size={18} />
          </button>
        </div>
        {children}
      </div>
    </div>
  );
}

export const dialogInputClass =
  'w-full rounded-xl border border-[#e8e4df] bg-[#fcfaf7] px-4 py-3 text-sm outline-none transition focus:border-[#ff9a86] focus:ring-4 focus:ring-[#ffebe6]';
