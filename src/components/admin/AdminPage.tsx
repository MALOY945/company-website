import { useEffect, useState } from 'react';
import { ArrowLeft, LogOut, PawPrint } from 'lucide-react';
import { supabase } from '@/lib/supabase';
import { useAuthSession } from '@/lib/useAuthSession';
import { AuthForm } from '@/components/auth/AuthForm';
import { ProductManager } from '@/components/admin/ProductManager';

type AccessState = 'checking' | 'granted' | 'denied' | 'error';

export function AdminPage() {
  const { session, ready: sessionReady } = useAuthSession();
  const [access, setAccess] = useState<AccessState>('checking');

  useEffect(() => {
    if (!session) return;

    let cancelled = false;
    setAccess('checking');

    (async () => {
      const { data, error } = await supabase
        .from('admin_users')
        .select('user_id')
        .eq('user_id', session.user.id)
        .maybeSingle();

      if (cancelled) return;
      if (error) {
        setAccess('error');
        return;
      }
      setAccess(data ? 'granted' : 'denied');
    })();

    return () => {
      cancelled = true;
    };
  }, [session]);

  const signOut = () => {
    void supabase.auth.signOut();
  };

  return (
    <div className="min-h-screen bg-[#fcfaf7] text-[#29343a]">
      <header className="border-b border-[#ece5dc] bg-white">
        <div className="mx-auto flex max-w-5xl items-center justify-between gap-4 px-5 py-4">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-[14px] bg-[#ff765d] text-white">
              <PawPrint size={22} strokeWidth={2.4} />
            </div>
            <span className="font-display text-xl font-black tracking-[-0.06em]">КОТЭ · админ</span>
          </div>
          <div className="flex items-center gap-2">
            <a href="#top" className="inline-flex items-center gap-1.5 rounded-xl px-3 py-2 text-sm font-semibold text-[#4e5b60] transition hover:bg-[#fff0ec] hover:text-[#ff765d]">
              <ArrowLeft size={16} /> В магазин
            </a>
            {session && (
              <button onClick={signOut} className="inline-flex items-center gap-1.5 rounded-xl px-3 py-2 text-sm font-semibold text-[#4e5b60] transition hover:bg-[#fff0ec] hover:text-[#ff765d]">
                <LogOut size={16} /> Выйти
              </button>
            )}
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-5xl px-5 py-12">
        {!sessionReady && <p className="text-center text-sm text-[#899294]">Загрузка...</p>}

        {sessionReady && !session && (
          <div className="mx-auto max-w-md rounded-[24px] border border-[#eee6dd] bg-white p-8">
            <h1 className="font-display text-2xl font-black tracking-[-0.04em]">Управление товарами</h1>
            <p className="mb-6 mt-2 text-sm leading-6 text-[#738082]">Вход только для администраторов магазина</p>
            <AuthForm />
          </div>
        )}

        {sessionReady && session && access === 'checking' && (
          <p className="text-center text-sm text-[#899294]">Проверяем доступ...</p>
        )}

        {sessionReady && session && access === 'denied' && (
          <div className="mx-auto max-w-md rounded-[24px] border border-[#eee6dd] bg-white p-8 text-center">
            <h1 className="font-display text-2xl font-black tracking-[-0.04em]">Нет доступа</h1>
            <p className="mt-3 text-sm leading-6 text-[#738082]">
              Этот аккаунт не имеет прав на управление товарами. Войдите под аккаунтом владельца магазина.
            </p>
          </div>
        )}

        {sessionReady && session && access === 'error' && (
          <p className="rounded-xl bg-[#fff0ec] px-4 py-3 text-center text-sm text-[#c4472f]">
            Не удалось проверить доступ. Обновите страницу и попробуйте снова.
          </p>
        )}

        {sessionReady && session && access === 'granted' && <ProductManager />}
      </main>
    </div>
  );
}
