export const dynamic = 'force-dynamic'; 
import { NextRequest, NextResponse } from 'next/server';
import { getCurrentUserHandler } from '../../../lib/auth-handlers';
import { createServerClient } from '@supabase/ssr';
import { cookies } from 'next/headers';

export async function GET(request: NextRequest) {
  // If our JWT-based flow fails, try Supabase session as a fallback
  const primary = await getCurrentUserHandler(request);
  if (primary.status !== 401) return primary;

  try {
    const cookieStore = cookies();
    const supabase = createServerClient(
      process.env.NEXT_PUBLIC_SUPABASE_URL!,
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
      {
        cookies: {
          getAll() {
            return cookieStore.getAll();
          },
          setAll(cookiesToSet) {
            cookiesToSet.forEach(({ name, value, options }) => {
              cookieStore.set(name, value, options);
            });
          },
        },
      }
    );
    const { data } = await supabase.auth.getUser();
    if (data?.user) {
      const name = data.user.user_metadata?.name || data.user.email || 'User';
      const [firstName, ...rest] = String(name).split(' ');
      return NextResponse.json({
        user: {
          id: data.user.id,
          email: data.user.email,
          firstName,
          lastName: rest.join(' '),
          role: (data.user.user_metadata as any)?.role || 'user',
          isActive: true,
        }
      });
    }
  } catch {}

  return primary;
}
