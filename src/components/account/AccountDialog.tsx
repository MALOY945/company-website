import { useEffect, useState } from 'react';
import { supabase } from '@/lib/supabase';
import { useAuthSession } from '@/lib/useAuthSession';
import { Dialog } from '@/components/Dialog';
import { AuthForm } from '@/components/auth/AuthForm';
import { CustomerProfileForm } from '@/components/account/CustomerProfileForm';
import { EMPTY_CUSTOMER_PROFILE, type CustomerProfile } from '@/components/account/customerProfile';

type AccountDialogProps = {
  onClose: () => void;
};

type ProfileState =
  | { status: 'loading' }
  | { status: 'ready'; profile: CustomerProfile }
  | { status: 'error' };

export function AccountDialog({ onClose }: AccountDialogProps) {
  const { session, ready } = useAuthSession();
  const userId = session?.user.id ?? null;
  const [profileState, setProfileState] = useState<ProfileState>({ status: 'loading' });

  useEffect(() => {
    if (!userId) return;

    let active = true;
    setProfileState({ status: 'loading' });

    (async () => {
      const { data, error } = await supabase
        .from('customer_profiles')
        .select('full_name, phone, delivery_address')
        .eq('user_id', userId)
        .maybeSingle();

      if (!active) return;
      if (error) {
        setProfileState({ status: 'error' });
        return;
      }
      setProfileState({
        status: 'ready',
        profile: data
          ? { full_name: data.full_name, phone: data.phone, delivery_address: data.delivery_address }
          : EMPTY_CUSTOMER_PROFILE,
      });
    })();

    return () => {
      active = false;
    };
  }, [userId]);

  const signOut = () => {
    void supabase.auth.signOut();
  };

  return (
    <Dialog title="Личный кабинет" onClose={onClose}>
      {!ready && <p className="py-8 text-center text-sm text-[#899294]">Загрузка...</p>}

      {ready && !session && (
        <div>
          <p className="mb-6 text-sm leading-6 text-[#738082]">
            Войдите или зарегистрируйтесь, чтобы сохранить имя, телефон и адрес доставки.
          </p>
          <AuthForm />
        </div>
      )}

      {ready && session && profileState.status === 'loading' && (
        <p className="py-8 text-center text-sm text-[#899294]">Загружаем ваши данные...</p>
      )}

      {ready && session && profileState.status === 'error' && (
        <div className="space-y-4">
          <p className="rounded-xl bg-[#fff0ec] px-4 py-3 text-sm text-[#c4472f]">
            Не удалось загрузить данные профиля. Закройте окно и попробуйте снова.
          </p>
          <button
            type="button"
            onClick={signOut}
            className="text-sm font-bold text-[#ff765d] transition hover:text-[#ef694f]"
          >
            Выйти
          </button>
        </div>
      )}

      {ready && session && profileState.status === 'ready' && (
        <CustomerProfileForm
          key={session.user.id}
          userId={session.user.id}
          email={session.user.email ?? ''}
          initialProfile={profileState.profile}
          onSignOut={signOut}
        />
      )}
    </Dialog>
  );
}
