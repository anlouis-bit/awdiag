// Updated Sidebar component with authentication integration
// Place this at: components/Sidebar.tsx

'use client';

import React from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { 
  Home, 
  PenTool, 
  Download, 
  CreditCard, 
  HelpCircle, 
  Coins, 
  User, 
  Settings,
  LogOut,
  Shield,
  FileText
} from 'lucide-react';
import { getAvatarById } from '@/lib/avatars';

interface User {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
  role: string;
  isActive: boolean;
  avatarId?: string;
}

interface SidebarProps {
  user?: User | null;
  onLogout?: () => void;
}

export default function Sidebar({ user, onLogout }: SidebarProps) {
  const pathname = usePathname();

  const navigation = [
    { name: 'Dashboard', href: '/dashboard', icon: Home },
    { name: 'Write', href: '/app/autowriter', icon: PenTool },
    { name: 'Templates', href: '/templates', icon: FileText },
    { name: 'Drafts', href: '/downloads', icon: Download },
    { name: 'Pricing', href: '/pricing', icon: CreditCard },
    { name: 'Support', href: '/support', icon: HelpCircle },
    { name: 'Buy Tokens', href: '/buy-tokens', icon: Coins },
    { name: 'Account', href: '/account', icon: User },
  ];

  // Add admin link for admin users
  if (user?.role === 'admin' || user?.role === 'super_admin') {
    navigation.push({ name: 'Admin', href: '/admin', icon: Shield });
  }

  const isActive = (href: string) => {
    if (href === '/') {
      return pathname === '/';
    }
    return pathname.startsWith(href);
  };

  return (
    <div className="flex h-full flex-col">
      {/* Header */}
      <div className="flex h-16 shrink-0 items-center px-6 border-b border-white/10">
        <Link href="/dashboard" className="flex items-center gap-2">
          <img src="/pplogog.svg?v=1" alt="AutoWriter" className="h-10 w-auto" />
        </Link>
      </div>

      {/* User Info */}
      {user && (
        <div className="px-6 py-4 border-b border-white/10">
          <div className="flex items-center space-x-3">
            <div className="flex-shrink-0">
              {user.avatarId ? (
                (() => {
                  const avatar = getAvatarById(user.avatarId);
                  return avatar ? (
                    <img 
                      src={avatar.url} 
                      alt={avatar.name}
                      className="w-10 h-10 rounded-full object-cover border-2 border-white/20"
                      onError={(e) => {
                        // Fallback to initials if image fails to load
                        const target = e.target as HTMLImageElement;
                        target.style.display = 'none';
                        const fallback = target.nextElementSibling as HTMLElement;
                        if (fallback) fallback.style.display = 'flex';
                      }}
                    />
                  ) : null;
                })()
              ) : null}
              {/* Fallback initials */}
              <div className="w-10 h-10 bg-gradient-to-br from-purple-500 to-blue-600 rounded-full flex items-center justify-center text-white font-semibold text-sm" 
                   style={{ display: user.avatarId ? 'none' : 'flex' }}>
                {user.firstName.charAt(0)}{user.lastName.charAt(0)}
              </div>
            </div>
            <div className="flex-1 min-w-0">
              <p className="text-sm font-medium text-white truncate">
                {user.firstName} {user.lastName}
              </p>
              <p className="text-xs text-gray-400 truncate">
                {user.email}
              </p>
              {/* Only show role badge for admin users */}
              {user.role === 'admin' && (
                <p className="text-xs text-purple-400 capitalize">
                  Admin
                </p>
              )}
            </div>
          </div>
        </div>
      )}

      {/* Navigation */}
      <nav className="flex-1 px-6 py-4 space-y-1">
        {navigation.map((item) => {
          const Icon = item.icon;
          const active = isActive(item.href);
          
          return (
            <Link
              key={item.name}
              href={item.href}
              className={`
                group flex items-center px-3 py-2 text-sm font-medium rounded-md transition-colors
                ${active 
                  ? 'bg-white/10 text-white' 
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
                }
              `}
            >
              <Icon 
                className={`
                  mr-3 h-5 w-5 flex-shrink-0
                  ${active ? 'text-white' : 'text-gray-400 group-hover:text-white'}
                `} 
              />
              {item.name}
              {item.name === 'Admin' && (
                <span className="ml-auto text-xs bg-purple-600 text-white px-2 py-0.5 rounded-full">
                  Admin
                </span>
              )}
            </Link>
          );
        })}
      </nav>

      {/* Footer with Logout */}
      {user && onLogout && (
        <div className="px-6 py-4 border-t border-white/10">
          <button
            onClick={onLogout}
            className="group flex w-full items-center px-3 py-2 text-sm font-medium text-gray-300 hover:bg-white/5 hover:text-white rounded-md transition-colors"
          >
            <LogOut className="mr-3 h-5 w-5 flex-shrink-0 text-gray-400 group-hover:text-white" />
            Logout
          </button>
        </div>
      )}

      {/* Footer Info */}
      <div className="px-6 py-4 border-t border-white/10">
        <p className="text-xs text-gray-500">
          © 2024 AutoWriter
        </p>
      </div>
    </div>
  );
}

