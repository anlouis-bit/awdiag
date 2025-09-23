// This file should be saved as: app/templates/page.tsx

import HydrationSafeWrapper from '@/components/HydrationSafeWrapper';
import TemplatesPageContent from './TemplatesPageContent';

export default function TemplatesPage() {
  return (
    <HydrationSafeWrapper
      fallback={
        <div className="min-h-screen bg-gray-50 flex items-center justify-center">
          <div className="text-center">
            <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto mb-4"></div>
            <p className="text-slate-600">Loading templates...</p>
          </div>
        </div>
      }
    >
      <TemplatesPageContent />
    </HydrationSafeWrapper>
  );
}
