// lib/supabase-admin.ts
import 'server-only';
import { createClient } from '@supabase/supabase-js';

const SUPABASE_URL = process.env.NEXT_PUBLIC_SUPABASE_URL; // public is fine for URL
const SERVICE_ROLE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY; // NEVER expose as NEXT_PUBLIC

if (!SUPABASE_URL) throw new Error('Set NEXT_PUBLIC_SUPABASE_URL or SUPABASE_URL');
if (!SERVICE_ROLE_KEY) throw new Error('Set SUPABASE_SERVICE_ROLE_KEY');

// Singleton admin client (server-only)
export const supabaseAdmin = createClient(SUPABASE_URL, SERVICE_ROLE_KEY, {
  auth: { persistSession: false, autoRefreshToken: false },
});

// Factory, for places where you want a fresh instance
export function getSupabaseAdmin() {
  return createClient(SUPABASE_URL, SERVICE_ROLE_KEY, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
}
