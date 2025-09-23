// This file should replace: app/providers.tsx

'use client';

import { useMemo } from 'react';
import { SessionProvider } from 'next-auth/react';
import { SessionContextProvider } from '@supabase/auth-helpers-react';
import { createBrowserClient } from '@supabase/ssr';

export default function Providers({ children }: { children: React.ReactNode }) {
  const supabase = useMemo(
    () =>
      createBrowserClient(
        process.env.NEXT_PUBLIC_SUPABASE_URL!,        // must be set
        process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!   // must be set
      ),
    []
  );

  return (
    <SessionProvider>
      <SessionContextProvider supabaseClient={supabase}>
        {children}
      </SessionContextProvider>
    </SessionProvider>
  );
}

