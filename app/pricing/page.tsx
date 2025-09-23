import HydrationSafeWrapper from '@/components/HydrationSafeWrapper';
import PricingPageContent from './PricingPageContent';

export default function PricingPage() {
  return (
    <HydrationSafeWrapper
      fallback={
        <div className="min-h-screen flex items-center justify-center">
          <div className="text-center">
            <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto mb-4"></div>
            <p className="text-slate-600">Loading pricing information...</p>
          </div>
        </div>
      }
    >
      <PricingPageContent />
    </HydrationSafeWrapper>
  );
}

