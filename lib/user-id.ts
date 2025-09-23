import 'server-only';
import { cookies } from 'next/headers';
import { createServerClient } from '@supabase/ssr';

export function isUUID(v: string): boolean {
  return /^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(v);
}

/**
 * Get the current user id (UUID) or null if not available.
 * Prod: require session. Dev: fall back to DEV_USER_ID if valid.
 */
export async function getServerUserIdOrNull(): Promise<string | null> {
  // Build a server-side Supabase client using SSR helpers (reads cookies)
  const cookieStore = cookies();
  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!;
  const anonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!;
  const supabase = createServerClient(supabaseUrl, anonKey, {
    cookies: {
      get: (name: string) => cookieStore.get(name)?.value,
      set: () => {},
      remove: () => {},
    },
  });

  const { data: { user } } = await supabase.auth.getUser();
  if (user?.id && isUUID(user.id)) return user.id;

  if (process.env.NODE_ENV !== 'production') {
    const dev = process.env.DEV_USER_ID;
    if (dev && isUUID(dev)) return dev;
  }
  return null;
}

/** Same as above, but throws in prod if no valid UUID is present */
export async function getServerUserIdOrThrow(): Promise<string> {
  const uid = await getServerUserIdOrNull();
  if (uid) return uid;
  throw new Error('Missing or invalid user id');
}
