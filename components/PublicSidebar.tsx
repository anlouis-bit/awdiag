// File: components/PublicSidebar.tsx

import React from 'react';
import { ArrowLeft, Home } from 'lucide-react';

interface PublicSidebarProps {
  className?: string;
}

export default function PublicSidebar({ className = '' }: PublicSidebarProps) {
  return (
    <aside className={`bg-gray-800 text-white ${className}`}>
      <div className="p-6">
        {/* Logo */}
        <div className="flex items-center gap-2 mb-8">
          <img src="/pplogog.svg?v=1" alt="AutoWriter" className="h-8 w-auto" />
        </div>

        {/* Navigation */}
        <nav className="space-y-2">
          <a 
            href="/"
            className="flex items-center gap-3 px-3 py-2 rounded-md text-gray-300 hover:text-white hover:bg-gray-700 transition-colors"
          >
            <Home className="h-5 w-5" />
            <span>Back to Home</span>
          </a>
          
          <a 
            href="/auth/login"
            className="flex items-center gap-3 px-3 py-2 rounded-md text-gray-300 hover:text-white hover:bg-gray-700 transition-colors"
          >
            <ArrowLeft className="h-5 w-5" />
            <span>Sign In</span>
          </a>
        </nav>

        {/* Call to Action */}
        <div className="mt-8 p-4 bg-purple-600 rounded-lg">
          <h3 className="font-semibold text-white mb-2">Ready to Start?</h3>
          <p className="text-purple-100 text-sm mb-3">
            Join thousands of creators using AutoWriter
          </p>
          <a 
            href="/auth/register"
            className="block w-full bg-white text-purple-600 text-center py-2 px-4 rounded-md font-medium hover:bg-gray-100 transition-colors"
          >
            Get Started Free
          </a>
        </div>

        {/* Footer */}
        <div className="mt-8 pt-6 border-t border-gray-700">
          <p className="text-gray-400 text-xs">
            © 2024 AutoWriter
          </p>
        </div>
      </div>
    </aside>
  );
}

