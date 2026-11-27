import { useState, type FormEvent } from 'react';
import { supabase } from '@/lib/supabase';
import { dialogInputClass } from '@/components/Dialog';

type Mode = 'signin' | 'signup';

function describeAuthError(message: string) {
  const lower = message.toLowerCase();
  if (lower.includes('invalid login credentials')) return 'Неверная почта или пароль';
  if (lower.includes('already registered')) return 'Аккаунт с такой почтой уже есть. Войдите.';
  if (lower.includes('password')) return 'Пароль должен быть не короче 6 символов';
  return 'Не удалось выполнить действие. Попробуйте ещё раз.';
}

export function AuthForm() {
  const [mode, setMode] = useState<Mode>('signin');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [info, setInfo] = useState<string | null>(null);

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setSubmitting(true);
    setError(null);
    setInfo(null);

    const credentials = { email: email.trim(), password };
    const result = mode === 'signin'
      ? await supabase.auth.signInWithPassword(credentials)
      : await supabase.auth.signUp(credentials);

    setSubmitting(false);

    if (result.error) {
      setError(describeAuthError(result.error.message));
      return;
    }
    if (mode === 'signup' && !result.data.session) {
      setInfo('Аккаунт создан. Подтвердите почту и войдите.');
    }
  };

  const switchMode = (next: Mode) => {
    setMode(next);
    setError(null);
    setInfo(null);
  };

  return (
    <div>
      <div className="mb-6 grid grid-cols-2 gap-1 rounded-xl bg-[#f7f3ef] p-1">
        {(['signin', 'signup'] as const).map((item) => (
          <button
            key={item}
            type="button"
            onClick={() => switchMode(item)}
            className={`rounded-lg py-2 text-sm font-semibold transition ${mode === item ? 'bg-white text-[#ff765d] shadow-sm' : 'text-[#718083] hover:text-[#4e5b60]'}`}
          >
            {item === 'signin' ? 'Вход' : 'Регистрация'}
          </button>
        ))}
      </div>

      <form onSubmit={handleSubmit} className="space-y-4">
        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Почта</span>
          <input
            type="email"
            required
            autoComplete="email"
            value={email}
            onChange={(event) => setEmail(event.target.value)}
            className={dialogInputClass}
          />
        </label>
        <label className="block">
          <span className="mb-1.5 block text-xs font-semibold text-[#4e5b60]">Пароль</span>
          <input
            type="password"
            required
            minLength={6}
            autoComplete={mode === 'signin' ? 'current-password' : 'new-password'}
            value={password}
            onChange={(event) => setPassword(event.target.value)}
            className={dialogInputClass}
          />
        </label>

        {error && <p className="rounded-xl bg-[#fff0ec] px-4 py-3 text-sm text-[#c4472f]">{error}</p>}
        {info && <p className="rounded-xl bg-[#eef8e9] px-4 py-3 text-sm text-[#3f6b37]">{info}</p>}

        <button
          type="submit"
          disabled={submitting}
          className="w-full rounded-xl bg-[#ff765d] py-3.5 text-sm font-bold text-white shadow-[0_10px_22px_rgba(255,118,92,0.22)] transition hover:bg-[#ef694f] disabled:cursor-not-allowed disabled:opacity-60"
        >
          {submitting ? 'Подождите...' : mode === 'signin' ? 'Войти' : 'Создать аккаунт'}
        </button>
      </form>
    </div>
  );
}
