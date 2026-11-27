import { useState, type FormEvent } from 'react';
import { supabase } from '@/lib/supabase';
import { dialogInputClass } from '@/components/Dialog';
import { CUSTOMER_PHONE_PATTERN, type CustomerProfile } from '@/components/account/customerProfile';

type CustomerProfileFormProps = {
  userId: string;
  email: string;
  initialProfile: CustomerProfile;
  onSignOut: () => void;
};

type Notice = { tone: 'success' | 'error'; text: string };

export function CustomerProfileForm({ userId, email, initialProfile, onSignOut }: CustomerProfileFormProps) {
  const [profile, setProfile] = useState<CustomerProfile>(initialProfile);
  const [saving, setSaving] = useState(false);
  const [notice, setNotice] = useState<Notice | null>(null);

  const updateField = (field: keyof CustomerProfile, value: string) => {
    setProfile((current) => ({ ...current, [field]: value }));
  };

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setNotice(null);

    const cleaned: CustomerProfile = {
      full_name: profile.full_name.trim(),
      phone: profile.phone.trim(),
      delivery_address: profile.delivery_address.trim(),
    };

    if (cleaned.phone && !CUSTOMER_PHONE_PATTERN.test(cleaned.phone)) {
      setNotice({ tone: 'error', text: 'Укажите телефон в формате +7 900 000-00-00' });
      return;
    }

    setSaving(true);
    const { error } = await supabase
      .from('customer_profiles')
      .upsert(
        { user_id: userId, ...cleaned, updated_at: new Date().toISOString() },
        { onConflict: 'user_id' },
      );
    setSaving(false);

    if (error) {
      setNotice({ tone: 'error', text: 'Не удалось сохранить данные. Попробуйте ещё раз.' });
      return;
    }
    setProfile(cleaned);
    setNotice({ tone: 'success', text: 'Данные сохранены' });
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-5">
      <div className="flex items-center justify-between gap-4 rounded-2xl bg-[#fcfaf7] px-4 py-3">
        <p className="min-w-0 truncate text-sm text-[#596368]">
          Вы вошли как <span className="font-semibold text-[#344147]">{email}</span>
        </p>
        <button
          type="button"
          onClick={onSignOut}
          className="shrink-0 rounded-lg px-3 py-2 text-xs font-bold text-[#ff765d] transition hover:bg-[#ffebe6]"
        >
          Выйти
        </button>
      </div>

      <label className="block">
        <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Имя и фамилия</span>
        <input
          value={profile.full_name}
          maxLength={100}
          autoComplete="name"
          onChange={(event) => updateField('full_name', event.target.value)}
          className={dialogInputClass}
        />
      </label>

      <label className="block">
        <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Телефон</span>
        <input
          type="tel"
          value={profile.phone}
          maxLength={20}
          autoComplete="tel"
          placeholder="+7 900 000-00-00"
          onChange={(event) => updateField('phone', event.target.value)}
          className={dialogInputClass}
        />
      </label>

      <label className="block">
        <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Адрес доставки</span>
        <textarea
          value={profile.delivery_address}
          maxLength={300}
          rows={3}
          autoComplete="street-address"
          onChange={(event) => updateField('delivery_address', event.target.value)}
          className={`${dialogInputClass} resize-none`}
        />
      </label>

      {notice && (
        <p className={`rounded-xl px-4 py-3 text-sm ${notice.tone === 'success' ? 'bg-[#eef8e9] text-[#3f6b37]' : 'bg-[#fff0ec] text-[#c4472f]'}`}>
          {notice.text}
        </p>
      )}

      <div className="flex justify-end">
        <button
          type="submit"
          disabled={saving}
          className="rounded-xl bg-[#ff765d] px-6 py-3 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.22)] transition hover:bg-[#ef694f] disabled:cursor-not-allowed disabled:opacity-60"
        >
          {saving ? 'Сохраняем...' : 'Сохранить'}
        </button>
      </div>
    </form>
  );
}
