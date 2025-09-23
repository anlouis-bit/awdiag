'use client';

import React, { useEffect } from 'react';
import Image from 'next/image';

export default function NotFound() {
  useEffect(() => {
    // Apply dark background to the entire page
    document.body.style.backgroundColor = '#111827';
    document.documentElement.style.backgroundColor = '#111827';
    
    // Cleanup function to restore original background when component unmounts
    return () => {
      document.body.style.backgroundColor = '';
      document.documentElement.style.backgroundColor = '';
    };
  }, []);

  return (
    <div className="relative min-h-screen w-full bg-gradient-to-br from-gray-900 via-gray-800 to-black flex items-center justify-center px-4 py-8">
      {/* Background Effects */}
      <div className="absolute inset-0 overflow-hidden">
        <div className="absolute -top-40 -right-40 w-80 h-80 bg-purple-500 rounded-full mix-blend-multiply filter blur-xl opacity-70 animate-pulse"></div>
        <div className="absolute -bottom-40 -left-40 w-80 h-80 bg-blue-500 rounded-full mix-blend-multiply filter blur-xl opacity-70 animate-pulse" style={{animationDelay: '2s'}}></div>
        <div className="absolute top-40 left-40 w-80 h-80 bg-pink-500 rounded-full mix-blend-multiply filter blur-xl opacity-70 animate-pulse" style={{animationDelay: '4s'}}></div>
      </div>

      <div className="relative z-10 text-center max-w-2xl mx-auto">
        {/* Logo */}
        <div className="mb-8 flex justify-center">
          <Image
            src="/pplogog.svg"
            alt="AutoWriter Logo"
            width={200}
            height={80}
            className="h-20 w-auto object-contain"
            onError={(e) => {
              const target = e.currentTarget as HTMLImageElement;
              target.style.display = 'none';
              const parent = target.parentElement!;
              parent.className = "h-20 w-40 bg-gradient-to-br from-blue-600 to-purple-600 rounded-lg flex items-center justify-center mx-auto";
              parent.innerHTML = '<span class="text-gray-100 font-bold text-2xl">AutoWriter</span>';
            }}
          />
        </div>

        {/* 404 Text */}
        <div className="mb-8">
          <h1 className="text-6xl md:text-7xl font-bold bg-gradient-to-r from-blue-400 via-purple-400 to-pink-400 bg-clip-text text-transparent mb-4">
            404
          </h1>
          <h2 className="text-2xl md:text-3xl font-bold text-gray-100 mb-4">
            Page Not Found
          </h2>
          <p className="text-lg text-gray-300 mb-8 leading-relaxed">
            Oops! The page you're looking for seems to have wandered off. 
            Don't worry, even the best content creators sometimes take a wrong turn.
          </p>
        </div>

        {/* Simple message instead of buttons */}
        <div className="text-gray-400 text-sm">
        If you believe this is an error, please contact support or try again later.
        </div>
      </div>
    </div>
  );
}

