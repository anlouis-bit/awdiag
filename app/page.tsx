"use client";
import { useEffect, useState, Suspense } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import LandingPageWithAuth from '../components/LandingPageWithAuth';

function HomePageContent() {
  const router = useRouter();
  const searchParams = useSearchParams();
  
  // Temporarily bypass authentication check to test if the issue is with the auth logic
  console.log('HomePageContent: Rendering landing page directly');
  
  return <LandingPageWithAuth />;
}

export default function HomePage() {
  return (
    <Suspense fallback={
      <div className="min-h-screen flex items-center justify-center">
        <div className="flex flex-col items-center space-y-4">
          <div className="animate-spin rounded-full h-12 w-12 border-4 border-purple-600 border-t-transparent"></div>
          <p className="text-gray-600">Loading AutoWriter...</p>
        </div>
      </div>
    }>
      <HomePageContent />
    </Suspense>
  );
}
