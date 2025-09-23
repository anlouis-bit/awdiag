'use client';

import React, { useEffect, useState, Suspense } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import { CheckCircle, Coins, ArrowRight, Download, Zap } from 'lucide-react';

interface PurchaseDetails {
  tokens: number;
  amount: number;
  userTier: string;
  sessionId: string;
  paymentStatus: string;
}

// Loading component for Suspense fallback
const LoadingSpinner = () => (
  <div className="min-h-screen bg-gray-50 flex items-center justify-center">
    <div className="text-center">
      <div className="animate-spin rounded-full h-12 w-12 border-4 border-blue-500 border-t-transparent mx-auto mb-4"></div>
      <p className="text-gray-600">Loading...</p>
    </div>
  </div>
);

// Main content component that uses useSearchParams
const TokenSuccessContent: React.FC = () => {
  const router = useRouter();
  const searchParams = useSearchParams();
  const [purchaseDetails, setPurchaseDetails] = useState<PurchaseDetails | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const sessionId = searchParams.get('session_id');
    
    if (!sessionId) {
      setError('No session ID found');
      setIsLoading(false);
      return;
    }

    fetchPurchaseDetails(sessionId);
  }, [searchParams]);

  const fetchPurchaseDetails = async (sessionId: string) => {
    try {
      const response = await fetch(`/api/tokens/success?session_id=${sessionId}`);
      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.error || 'Failed to fetch purchase details');
      }

      setPurchaseDetails(data.purchase);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Unknown error occurred');
    } finally {
      setIsLoading(false);
    }
  };

  const formatNumber = (num: number) => num.toLocaleString();
  const getWordsFromTokens = (tokens: number) => Math.floor(tokens * 0.75);

  if (isLoading) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-4 border-blue-500 border-t-transparent mx-auto mb-4"></div>
          <p className="text-gray-600">Processing your purchase...</p>
        </div>
      </div>
    );
  }

  if (error || !purchaseDetails) {
    return (
      <div className="min-h-screen bg-gray-50 flex items-center justify-center">
        <div className="max-w-md mx-auto text-center">
          <div className="bg-red-100 rounded-full p-3 w-16 h-16 mx-auto mb-4">
            <svg className="w-10 h-10 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
            </svg>
          </div>
          <h1 className="text-2xl font-bold text-gray-900 mb-2">Purchase Error</h1>
          <p className="text-gray-600 mb-6">{error}</p>
          <button
            onClick={() => router.push('/tokens')}
            className="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 transition-colors"
          >
            Try Again
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-50 py-8">
      <div className="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Success Header */}
        <div className="text-center mb-8">
          <div className="bg-green-100 rounded-full p-4 w-20 h-20 mx-auto mb-4">
            <CheckCircle className="w-12 h-12 text-green-600" />
          </div>
          <h1 className="text-3xl font-bold text-gray-900 mb-2">Purchase Successful! 🎉</h1>
          <p className="text-lg text-gray-600">Your tokens have been added to your account</p>
        </div>

        {/* Purchase Details Card */}
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-8 mb-8">
          <div className="grid md:grid-cols-2 gap-8">
            
            {/* Left Side - Purchase Info */}
            <div>
              <h2 className="text-xl font-semibold text-gray-900 mb-4">Purchase Details</h2>
              
              <div className="space-y-4">
                <div className="flex items-center justify-between py-2 border-b border-gray-100">
                  <span className="text-gray-600">Tokens Purchased</span>
                  <span className="font-semibold text-gray-900 flex items-center">
                    <Coins className="h-4 w-4 text-blue-600 mr-1" />
                    {formatNumber(purchaseDetails.tokens)}
                  </span>
                </div>
                
                <div className="flex items-center justify-between py-2 border-b border-gray-100">
                  <span className="text-gray-600">Content Capacity</span>
                  <span className="font-semibold text-gray-900">
                    ~{formatNumber(getWordsFromTokens(purchaseDetails.tokens))} words
                  </span>
                </div>
                
                <div className="flex items-center justify-between py-2 border-b border-gray-100">
                  <span className="text-gray-600">Amount Paid</span>
                  <span className="font-semibold text-gray-900">${purchaseDetails.amount}</span>
                </div>
                
                <div className="flex items-center justify-between py-2 border-b border-gray-100">
                  <span className="text-gray-600">Your Plan</span>
                  <span className={`px-3 py-1 rounded-full text-sm font-semibold ${
                    purchaseDetails.userTier === 'Launch' ? 'bg-green-100 text-green-800' :
                    purchaseDetails.userTier === 'Grow' ? 'bg-blue-100 text-blue-800' :
                    'bg-purple-100 text-purple-800'
                  }`}>
                    {purchaseDetails.userTier}
                  </span>
                </div>
                
                <div className="flex items-center justify-between py-2">
                  <span className="text-gray-600">Payment Status</span>
                  <span className="text-green-600 font-semibold capitalize">
                    {purchaseDetails.paymentStatus}
                  </span>
                </div>
              </div>
            </div>

            {/* Right Side - What's Next */}
            <div>
              <h2 className="text-xl font-semibold text-gray-900 mb-4">What's Next?</h2>
              
              <div className="space-y-4">
                <div className="flex items-start space-x-3 p-3 bg-blue-50 rounded-lg">
                  <Zap className="h-5 w-5 text-blue-600 mt-0.5" />
                  <div>
                    <h3 className="font-medium text-gray-900">Start Creating</h3>
                    <p className="text-sm text-gray-600">Your tokens are ready to use. Head to the Write page to create amazing content.</p>
                  </div>
                </div>
                
                <div className="flex items-start space-x-3 p-3 bg-green-50 rounded-lg">
                  <Download className="h-5 w-5 text-green-600 mt-0.5" />
                  <div>
                    <h3 className="font-medium text-gray-900">Download Receipt</h3>
                    <p className="text-sm text-gray-600">A receipt has been sent to your email. You can also find it in your account.</p>
                  </div>
                </div>
                
                <div className="flex items-start space-x-3 p-3 bg-purple-50 rounded-lg">
                  <ArrowRight className="h-5 w-5 text-purple-600 mt-0.5" />
                  <div>
                    <h3 className="font-medium text-gray-900">Need More?</h3>
                    <p className="text-sm text-gray-600">Consider upgrading your plan for better token rates and more monthly allowance.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Action Buttons */}
        <div className="flex flex-col sm:flex-row gap-4 justify-center">
          <button
            onClick={() => router.push('/write')}
            className="bg-blue-600 text-white px-8 py-3 rounded-lg hover:bg-blue-700 transition-colors font-semibold flex items-center justify-center space-x-2"
          >
            <Zap className="h-5 w-5" />
            <span>Start Writing</span>
          </button>
          
          <button
            onClick={() => router.push('/dashboard')}
            className="bg-gray-100 text-gray-900 px-8 py-3 rounded-lg hover:bg-gray-200 transition-colors font-semibold"
          >
            Go to Dashboard
          </button>
          
          <button
            onClick={() => router.push('/tokens')}
            className="text-blue-600 px-8 py-3 rounded-lg hover:bg-blue-50 transition-colors font-semibold"
          >
            Buy More Tokens
          </button>
        </div>

        {/* Support Info */}
        <div className="mt-8 text-center">
          <p className="text-sm text-gray-600">
            Questions about your purchase? 
            <a href="/support" className="text-blue-600 hover:text-blue-700 ml-1">Contact Support</a>
          </p>
        </div>
      </div>
    </div>
  );
};

// Main component with Suspense wrapper
const TokenSuccessPage: React.FC = () => {
  return (
    <Suspense fallback={<LoadingSpinner />}>
      <TokenSuccessContent />
    </Suspense>
  );
};

export default TokenSuccessPage;

