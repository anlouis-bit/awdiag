// app/layout.tsx
'use client';
import Link from 'next/link';
import './globals.css';
import SupportChatbot from '@/components/SupportChatbot';
import { Inter } from 'next/font/google';
import Sidebar from '@/components/Sidebar';
import PublicSidebar from '@/components/PublicSidebar';
import { useEffect, useState } from 'react';
import { usePathname, useRouter } from 'next/navigation';
import Providers from './providers'; // ⬅️ default import (not { Providers })

const inter = Inter({ subsets: ['latin'] });

interface User {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
  role: string;
  isActive: boolean;
  avatarId?: string;
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);
  const [forceRefresh, setForceRefresh] = useState(0);
  const pathname = usePathname() || '/';
  const router = useRouter();

  // Public routes that don't require authentication and don't show sidebar
  const publicRoutes = [
    '/',        
    '/auth/login',
    '/auth/register',
    '/auth/forgot-password'
  ];
  const isPublicRoute = publicRoutes.includes(pathname);

  // Protected routes that require authentication
  const protectedRoutes = [
    '/dashboard',
    '/app',
    '/app/autowriter',
    '/write',
    '/templates',
    '/downloads',
    '/api-docs',
    '/buy-tokens',
    '/tokens',
    '/account',
    '/pricing',    // ✅ Now protected - shows sidebar when authenticated
    '/support'     // ✅ Now protected - shows sidebar when authenticated
  ];
  const isProtectedRoute = protectedRoutes.some(route => pathname.startsWith(route));

  useEffect(() => {
    // Root route or public routes: no auth check needed
    if (isPublicRoute) {
      setLoading(false);
      return;
    }

    // For protected routes, check authentication
    const checkAuth = async () => {
      try {
        // 1) Bearer token (your custom auth)
        const token = typeof window !== 'undefined' ? localStorage.getItem('auth_token') : null;
        if (token) {
          const response = await fetch('/api/auth/me', {
            headers: { Authorization: `Bearer ${token}` },
            cache: 'no-store'
          });
          if (response.ok) {
            const data = await response.json();
            setUser(data.user);
            setLoading(false);
            return;
          } else {
            localStorage.removeItem('auth_token');
            localStorage.removeItem('user_info');
          }
        }

        // 2) NextAuth session (if you have it configured)
        try {
          const sessRes = await fetch('/api/auth/session', { cache: 'no-store' });
          if (sessRes.ok) {
            const sess = await sessRes.json();
            if (sess?.user) {
              // optional admin check
              let userRole = 'user';
              try {
                const { isUserAdmin } = await import('@/lib/auth');
                const isAdmin = await isUserAdmin(sess.user.email);
                userRole = isAdmin ? 'admin' : 'user';
              } catch (err) {
                console.error('Admin check failed:', err);
              }

              setUser({
                id: sess.user.email || 'nextauth-user',
                firstName: sess.user.name?.split(' ')[0] || 'User',
                lastName: sess.user.name?.split(' ').slice(1).join(' ') || '',
                email: sess.user.email || '',
                role: userRole,
                isActive: true
              });

              // Fetch profile (avatar)
              try {
                const profileRes = await fetch('/api/user/profile', { cache: 'no-store' });
                if (profileRes.ok) {
                  const profileData = await profileRes.json();
                  setUser(prev => (prev ? { ...prev, avatarId: profileData.avatarId } : prev));
                }
              } catch (err) {
                console.error('Profile fetch failed:', err);
              }

              setLoading(false);
              return;
            }
          }
        } catch (err) {
          console.error('NextAuth session check failed:', err);
        }

        // No auth found - for pricing/support, show public version
        if (pathname === '/pricing' || pathname === '/support') {
          setLoading(false);
          return;
        }

        // For other protected routes, redirect to login
        if (isProtectedRoute) router.push('/');
      } catch (err) {
        console.error('Auth check failed:', err);
        if (isProtectedRoute && pathname !== '/pricing' && pathname !== '/support') {
          router.push('/');
        }
      } finally {
        setLoading(false);
      }
    };

    // Safety: never leave the UI blocked
    const t = setTimeout(() => setLoading(false), 2000);
    checkAuth();
    return () => clearTimeout(t);
  }, [pathname, isPublicRoute, isProtectedRoute, router]);

  const handleLogout = async () => {
    try {
      const token = typeof window !== 'undefined' ? localStorage.getItem('auth_token') : null;
      if (token) {
        await fetch('/api/auth/logout', { method: 'POST', headers: { Authorization: `Bearer ${token}` } });
      }
    } catch (err) {
      console.error('Logout error:', err);
    } finally {
      if (typeof window !== 'undefined') {
        localStorage.removeItem('auth_token');
        localStorage.removeItem('user_info');
      }
      setUser(null);
      router.push('/');
    }
  };

  // Choose what to render inside <Providers>
  let content: React.ReactNode;

  if (loading && pathname !== '/') {
    content = (
      <div className="min-h-screen flex items-center justify-center">
        <div className="flex flex-col items-center space-y-4">
          <div className="animate-spin rounded-full h-12 w-12 border-4 border-purple-600 border-t-transparent" />
          <p className="text-gray-600">Loading AutoWriter... Please wait</p>
          <p className="text-sm text-gray-500">Pathname: {pathname}</p>
          <p className="text-sm text-gray-500">Loading: {loading.toString()}</p>
          <button
            onClick={() => {
              setLoading(false);
              setForceRefresh(v => v + 1);
            }}
            className="px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700"
          >
            Force Continue
          </button>
        </div>
      </div>
    );
  } else if (isPublicRoute) {
    // Public routes without sidebar
    content = (
      <div className="min-h-screen">
        {children}
        {pathname === '/' && <SupportChatbot />}
      </div>
    );
  } else if (pathname === '/pricing') {
    // ✅ Special handling for pricing page
    if (user) {
      // Authenticated user - show full sidebar
      content = (
        <div className="h-full grid md:grid-cols-[280px_1fr]">
          <aside className="hidden md:block bg-gray-800 text-white">
            <Sidebar user={user} onLogout={handleLogout} />
          </aside>
          <main className="px-4 md:px-8 py-6 md:py-8 overflow-y-auto">
            <div className="mx-auto max-w-6xl">{children}</div>
          </main>
        </div>
      );
    } else {
      // Unauthenticated user - show public sidebar
      content = (
        <div className="h-full grid md:grid-cols-[280px_1fr]">
          <PublicSidebar className="hidden md:block" />
          <main className="px-4 md:px-8 py-6 md:py-8 overflow-y-auto">
            <div className="mx-auto max-w-6xl">{children}</div>
          </main>
        </div>
      );
    }
  } else {
    // All other protected routes - show full sidebar (requires authentication)
    content = (
      <div className="h-full grid md:grid-cols-[280px_1fr]">
        {/* Sidebar */}
        <aside className="hidden md:block bg-gray-800 text-white">
          <Sidebar user={user} onLogout={handleLogout} />
        </aside>

        {/* Mobile header */}
        <header className="md:hidden sticky top-0 z-10 border-b border-white/10 bg-gray-800 text-white">
          <div className="h-14 px-4 flex items-center justify-between">
            <Link href="/dashboard" aria-label="Go to dashboard" className="flex items-center gap-2">
              <img src="/pplogog.svg?v=1" alt="AutoWriter" className="h-10 w-auto" />
            </Link>

            <details className="relative">
              <summary className="list-none cursor-pointer rounded-md border border-white/20 px-3 py-1.5 text-sm text-white">
                {user ? `${user.firstName} ${user.lastName}` : 'Menu'}
              </summary>
              <div className="absolute right-0 mt-2 w-56 rounded-md border border-white/10 bg-gray-900 shadow-lg z-20">
                <nav className="py-1 text-sm">
                  {user && (
                    <div className="px-3 py-2 border-b border-white/10 mb-1">
                      <p className="text-white font-medium">{user.firstName} {user.lastName}</p>
                      <p className="text-gray-400 text-xs">{user.email}</p>
                      <p className="text-purple-400 text-xs capitalize">{user.role}</p>
                    </div>
                  )}
                  <Link href="/dashboard" className="block px-3 py-2 text-white hover:bg-white/10">Dashboard</Link>
                  <Link href="/app/autowriter" className="block px-3 py-2 text-white hover:bg-white/10">Write</Link>
                  <Link href="/templates" className="block px-3 py-2 text-white hover:bg-white/10">Templates</Link>
                  <Link href="/downloads" className="block px-3 py-2 text-white hover:bg-white/10">Drafts</Link>
                  <Link href="/pricing" className="block px-3 py-2 text-white hover:bg-white/10">Pricing</Link>
                  <Link href="/support" className="block px-3 py-2 text-white hover:bg-white/10">Support</Link>
                  <Link href="/buy-tokens" className="block px-3 py-2 text-white hover:bg-white/10">Buy Tokens</Link>
                  <Link href="/account" className="block px-3 py-2 text-white hover:bg-white/10">Account</Link>
                  {(user?.role === 'admin' || user?.role === 'super_admin') && (
                    <Link href="/admin" className="block px-3 py-2 text-purple-400 hover:bg-white/10">Admin</Link>
                  )}
                  <button onClick={handleLogout} className="block w-full text-left px-3 py-2 text-red-400 hover:bg-white/10">
                    Logout
                  </button>
                </nav>
              </div>
            </details>
          </div>
        </header>  




















        {/* Content */}
        <main className="px-4 md:px-8 py-6 md:py-8 overflow-y-auto">
          <div className="mx-auto max-w-6xl">{children}</div>
        </main>
      </div>
    );
  }

  // Single HTML return, with the provider wrapping EVERYTHING
  return (
    <html lang="en" className="h-full">
      <body className={`${inter.className} h-full bg-slate-50 text-slate-900`}>
        <Providers>
          {content}
          {/* Global chatbot for authenticated routes */}
          {!isPublicRoute && <SupportChatbot />}
        </Providers>
      </body>
    </html>
  );
}

