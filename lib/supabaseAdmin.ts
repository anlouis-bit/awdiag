// lib/supabaseAdmin.ts
import { createClient, SupabaseClient } from '@supabase/supabase-js';

let _admin: SupabaseClient | null = null;
// lib/supabaseAdmin.ts
export * from './supabase-admin';

/**
 * Build-time safe getter. Returns a Supabase admin client
 * only when env vars are present; otherwise returns null.
 */
export function getSupabaseAdmin(): SupabaseClient | null {
  if (_admin) return _admin;

  // Prefer server-side env; fall back to NEXT_PUBLIC for local/dev
  const url = process.env.SUPABASE_URL || process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = process.env.SUPABASE_SERVICE_ROLE_KEY;

  if (!url || !key) {
    // Important: DO NOT construct the client with missing values (it throws).
    return null;
  }

  _admin = createClient(url, key, {
    auth: { autoRefreshToken: false, persistSession: false },
  });

  return _admin;
}
