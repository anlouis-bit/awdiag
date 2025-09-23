'use client';

import React, { useState, useEffect } from 'react';
import { Coins, CreditCard, TrendingUp, Zap, CheckCircle, AlertCircle } from 'lucide-react';
import { useSession } from 'next-auth/react';
import { getPlanByName, type PlanKey } from '@/lib/plans';

interface TokenPackage {
  tokens: number;
  words: number;
  price: number;
  originalPrice?: number;
  popular?: boolean;
  savings?: string;
}

interface UserTier {
  name: string;
  discount: number;
  color: string;
}

const BuyTokensPage: React.FC = () => {
  const { data: session } = useSession();
  const [currentBalance, setCurrentBalance] = useState<number>(2847);
  const [userTier, setUserTier] = useState<UserTier>({ name: 'Launch', discount: 0, color: 'green' });
  const [selectedPackage, setSelectedPackage] = useState<TokenPackage | null>(null);
  const [isLoading, setIsLoading] = useState(false);
  const [isLoadingPlan, setIsLoadingPlan] = useState(true);
  const [userPlan, setUserPlan] = useState<PlanKey | null>(null);

  // Fetch user plan on component mount
  useEffect(() => {
    const fetchUserPlan = async () => {
      if (session?.user?.email) {
        try {
          const response = await fetch('/api/user/plan');
          if (response.ok) {
            const data = await response.json();
            const plan = data.plan || 'Launch';
            setUserPlan(plan);
            
            // Update user tier based on actual plan
            const currentPlan = getPlanByName(plan);
            if (currentPlan) {
              const discount = plan === 'Launch' ? 0 : plan === 'Grow' ? 20 : 40;
              const color = plan === 'Launch' ? 'green' : plan === 'Grow' ? 'blue' : 'purple';
              setUserTier({ name: plan, discount, color });
            }
          }
        } catch (error) {
          console.error('Error fetching user plan:', error);
        }
      }
      setIsLoadingPlan(false);
    };

    fetchUserPlan();
  }, [session]);

  // Dynamic token packages based on user's actual plan
  const tokenPackages: TokenPackage[] = [
    {
      tokens: 10000,
      words: 7500,
      price: userTier.name === 'Launch' ? 9.99 : userTier.name === 'Grow' ? 7.99 : 5.99,
      originalPrice: 9.99,
      savings: userTier.name === 'Grow' ? '20% off' : userTier.name === 'Dominate' ? '40% off' : undefined
    },
    {
      tokens: 30000,
      words: 22500,
      price: userTier.name === 'Launch' ? 24.99 : userTier.name === 'Grow' ? 19.99 : 14.99,
      originalPrice: 24.99,
      popular: true,
      savings: userTier.name === 'Grow' ? '20% off' : userTier.name === 'Dominate' ? '44% off' : undefined
    },
    {
      tokens: 60000,
      words: 45000,
      price: userTier.name === 'Launch' ? 44.99 : userTier.name === 'Grow' ? 34.99 : 24.99,
      originalPrice: 44.99,
      savings: userTier.name === 'Grow' ? '22% off' : userTier.name === 'Dominate' ? '44% off' : undefined
    }
  ];

  const handlePurchase = async (tokenPackage: TokenPackage) => {
    setIsLoading(true);
    setSelectedPackage(tokenPackage);
    
    try {
      // Simulate API call to create Stripe checkout session
      await new Promise(resolve => setTimeout(resolve, 1000));
      
      // In real implementation, redirect to Stripe checkout
      console.log('Redirecting to Stripe checkout for:', tokenPackage);
      
      // For demo, just show success
      alert(`Redirecting to checkout for ${tokenPackage.tokens.toLocaleString()} tokens ($${tokenPackage.price})`);
    } catch (error) {
      console.error('Purchase failed:', error);
      alert('Purchase failed. Please try again.');
    } finally {
      setIsLoading(false);
      setSelectedPackage(null);
    }
  };

  const formatNumber = (num: number) => num.toLocaleString();

  const getWordsFromTokens = (tokens: number) => Math.floor(tokens * 0.75);

  const getTierColor = (tier: string) => {
    switch (tier) {
      case 'Launch': return 'text-green-600 bg-green-50 border-green-200';
      case 'Grow': return 'text-blue-600 bg-blue-50 border-blue-200';
      case 'Dominate': return 'text-purple-600 bg-purple-50 border-purple-200';
      default: return 'text-gray-600 bg-gray-50 border-gray-200';
    }
  };

  return (
    <div className="min-h-screen bg-gray-50 py-8">
      <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Header */}
        <div className="text-center mb-8">
          <h1 className="text-3xl font-bold text-gray-900 mb-2">Buy Tokens</h1>
          <p className="text-lg text-gray-600">Top up your AutoWriter tokens and keep creating amazing content</p>
        </div>

        {/* Current Balance Card */}
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-8">
          <div className="flex items-center justify-between mb-6">
            <div className="flex items-center space-x-4">
              <div className="p-3 bg-blue-100 rounded-full">
                <Coins className="h-8 w-8 text-blue-600" />
              </div>
              <div>
                {isLoadingPlan ? (
                  <div className="animate-pulse">
                    <div className="h-8 bg-gray-200 rounded w-32 mb-2"></div>
                    <div className="h-4 bg-gray-200 rounded w-48"></div>
                  </div>
                ) : (
                  <>
                    <h2 className="text-2xl font-bold text-gray-900">{formatNumber(currentBalance)} tokens</h2>
                    <p className="text-gray-600">Enough for approximately {formatNumber(getWordsFromTokens(currentBalance))} words</p>
                  </>
                )}
              </div>
            </div>
            <div className={`px-4 py-2 rounded-full border ${getTierColor(userTier.name)}`}>
              {isLoadingPlan ? (
                <div className="animate-pulse">
                  <div className="h-4 bg-gray-200 rounded w-20"></div>
                </div>
              ) : (
                <>
                  <span className="font-semibold">{userTier.name} Plan</span>
                  {userTier.discount > 0 && (
                    <span className="ml-2 text-sm">({userTier.discount}% token discount)</span>
                  )}
                </>
              )}
            </div>
          </div>

          {/* Monthly Usage Progress */}
          {!isLoadingPlan && userPlan && (
            <div className="border-t pt-6">
              <div className="flex items-center justify-between mb-3">
                <h3 className="text-lg font-semibold text-gray-900">Monthly Token Usage</h3>
                <span className="text-sm text-gray-600">
                  {formatNumber(currentBalance)} / {formatNumber(getPlanByName(userPlan)?.monthlyAllocation || 0)} tokens
                </span>
              </div>
              
              {/* Progress Bar */}
              <div className="w-full bg-gray-200 rounded-full h-3 mb-3">
                <div 
                  className="bg-blue-600 h-3 rounded-full transition-all duration-300"
                  style={{ 
                    width: `${Math.min((currentBalance / (getPlanByName(userPlan)?.monthlyAllocation || 1)) * 100, 100)}%` 
                  }}
                ></div>
              </div>
              
              {/* Usage Stats */}
              <div className="grid grid-cols-3 gap-4 text-center">
                <div className="bg-blue-50 rounded-lg p-3">
                  <div className="text-2xl font-bold text-blue-600">
                    {formatNumber(getPlanByName(userPlan)?.monthlyAllocation || 0)}
                  </div>
                  <div className="text-xs text-blue-800">Monthly Allocation</div>
                </div>
                <div className="bg-green-50 rounded-lg p-3">
                  <div className="text-2xl font-bold text-green-600">
                    {formatNumber((getPlanByName(userPlan)?.monthlyAllocation || 0) - currentBalance)}
                  </div>
                  <div className="text-xs text-green-800">Tokens Remaining</div>
                </div>
                <div className="bg-orange-50 rounded-lg p-3">
                  <div className="text-2xl font-bold text-orange-600">
                    {Math.round(((getPlanByName(userPlan)?.monthlyAllocation || 0) - currentBalance) / (getPlanByName(userPlan)?.monthlyAllocation || 1) * 100)}%
                  </div>
                  <div className="text-xs text-orange-800">Monthly Remaining</div>
                </div>
              </div>
              
              {/* Incentive Message */}
              <div className="mt-4 p-4 bg-gradient-to-r from-blue-50 to-indigo-50 rounded-lg border border-blue-200">
                <div className="flex items-center space-x-3">
                  <div className="p-2 bg-blue-100 rounded-full">
                    <TrendingUp className="h-5 w-5 text-blue-600" />
                  </div>
                  <div>
                    <p className="text-sm font-medium text-blue-900">
                      {currentBalance < (getPlanByName(userPlan)?.monthlyAllocation || 0) * 0.3 ? (
                        "🚨 Running low on tokens! Top up now to keep creating."
                      ) : currentBalance < (getPlanByName(userPlan)?.monthlyAllocation || 0) * 0.6 ? (
                        "⚠️ Token usage is picking up. Consider topping up soon."
                      ) : (
                        "💡 You're in good shape! But extra tokens never hurt."
                      )}
                    </p>
                    <p className="text-xs text-blue-700 mt-1">
                      {currentBalance < (getPlanByName(userPlan)?.monthlyAllocation || 0) * 0.3 ? (
                        `Only ${formatNumber((getPlanByName(userPlan)?.monthlyAllocation || 0) - currentBalance)} tokens left this month`
                      ) : currentBalance < (getPlanByName(userPlan)?.monthlyAllocation || 0) * 0.6 ? (
                        `${formatNumber((getPlanByName(userPlan)?.monthlyAllocation || 0) - currentBalance)} tokens remaining this month`
                      ) : (
                        `${formatNumber((getPlanByName(userPlan)?.monthlyAllocation || 0) - currentBalance)} tokens still available this month`
                      )}
                    </p>
                  </div>
                </div>
              </div>
            </div>
          )}
        </div>

        {/* Token Packages */}
        <div className="mb-8">
          <h2 className="text-2xl font-bold text-gray-900 mb-6 text-center">Choose Your Token Package</h2>
          
          {isLoadingPlan ? (
            <div className="grid md:grid-cols-3 gap-6">
              {[1, 2, 3].map((index) => (
                <div key={index} className="bg-white rounded-xl shadow-sm border-2 border-gray-200 p-6">
                  <div className="animate-pulse">
                    <div className="text-center mb-6">
                      <div className="inline-flex items-center justify-center w-16 h-16 bg-gray-200 rounded-full mb-4"></div>
                      <div className="h-6 bg-gray-200 rounded w-32 mb-2"></div>
                      <div className="h-4 bg-gray-200 rounded w-24"></div>
                    </div>
                    <div className="text-center mb-6">
                      <div className="h-8 bg-gray-200 rounded w-20 mb-2"></div>
                      <div className="h-4 bg-gray-200 rounded w-32"></div>
                    </div>
                    <div className="h-12 bg-gray-200 rounded"></div>
                  </div>
                </div>
              ))}
            </div>
          ) : (
            <div className="grid md:grid-cols-3 gap-6">
              {tokenPackages.map((pkg, index) => (
              <div
                key={index}
                className={`relative bg-white rounded-xl shadow-sm border-2 transition-all duration-200 hover:shadow-lg hover:scale-105 ${
                  pkg.popular ? 'border-blue-500 ring-2 ring-blue-200' : 'border-gray-200 hover:border-blue-300'
                }`}
              >
                {pkg.popular && (
                  <div className="absolute -top-3 left-1/2 transform -translate-x-1/2">
                    <span className="bg-blue-500 text-white px-4 py-1 rounded-full text-sm font-semibold">
                      Most Popular
                    </span>
                  </div>
                )}
                
                {pkg.savings && (
                  <div className="absolute -top-3 -right-3">
                    <span className="bg-green-500 text-white px-3 py-1 rounded-full text-sm font-semibold">
                      {pkg.savings}
                    </span>
                  </div>
                )}

                <div className="p-6">
                  <div className="text-center mb-6">
                    <div className="inline-flex items-center justify-center w-16 h-16 bg-blue-100 rounded-full mb-4">
                      <Zap className="h-8 w-8 text-blue-600" />
                    </div>
                    <h3 className="text-2xl font-bold text-gray-900 mb-2">
                      {formatNumber(pkg.tokens)} Tokens
                    </h3>
                    <p className="text-gray-600">~{formatNumber(pkg.words)} words</p>
                  </div>

                  <div className="text-center mb-6">
                    <div className="flex items-center justify-center space-x-2 mb-2">
                      <span className="text-3xl font-bold text-gray-900">${pkg.price}</span>
                      {pkg.originalPrice && pkg.originalPrice !== pkg.price && (
                        <span className="text-lg text-gray-500 line-through">${pkg.originalPrice}</span>
                      )}
                    </div>
                    <p className="text-sm text-gray-600">
                      ${(pkg.price / pkg.tokens * 1000).toFixed(2)} per 1,000 tokens
                    </p>
                  </div>

                  <button
                    onClick={() => handlePurchase(pkg)}
                    disabled={isLoading && selectedPackage === pkg}
                    className={`w-full py-3 px-4 rounded-lg font-semibold transition-all duration-200 ${
                      pkg.popular
                        ? 'bg-blue-600 hover:bg-blue-700 text-white'
                        : 'bg-gray-900 hover:bg-gray-800 text-white'
                    } disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center space-x-2`}
                  >
                    {isLoading && selectedPackage === pkg ? (
                      <>
                        <div className="animate-spin rounded-full h-4 w-4 border-2 border-white border-t-transparent"></div>
                        <span>Processing...</span>
                      </>
                    ) : (
                      <>
                        <CreditCard className="h-4 w-4" />
                        <span>Purchase Now</span>
                      </>
                    )}
                  </button>
                </div>
              </div>
            ))}
            </div>
          )}
        </div>

        {/* Tier Upgrade Suggestion */}
        {!isLoadingPlan && userTier.name !== 'Dominate' && (
          <div className="bg-gradient-to-r from-purple-50 to-blue-50 rounded-xl border border-purple-200 p-6 mb-8">
            <div className="flex items-start space-x-4">
              <div className="p-2 bg-purple-100 rounded-full">
                <TrendingUp className="h-6 w-6 text-purple-600" />
              </div>
              <div className="flex-1">
                <h3 className="text-lg font-semibold text-gray-900 mb-2">
                  💡 Save More with a Plan Upgrade
                </h3>
                <p className="text-gray-700 mb-4">
                  {userTier.name === 'Launch' 
                    ? 'Upgrade to Grow and save 20% on all token purchases, plus get 5x monthly tokens!'
                    : 'Upgrade to Dominate and save 40% on all token purchases, plus get 12.5x monthly tokens!'
                  }
                </p>
                <div className="flex items-center space-x-4">
                  <a
                    href="/pricing"
                    className="inline-flex items-center px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors duration-200"
                  >
                    <TrendingUp className="h-4 w-4 mr-2" />
                    Compare Plans
                  </a>
                  <span className="text-sm text-gray-600">
                    {userTier.name === 'Launch' ? 'Save $2+ per 10K tokens' : 'Save $4+ per 10K tokens'}
                  </span>
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Usage Tips */}
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <h3 className="text-lg font-semibold text-gray-900 mb-4 flex items-center">
            <CheckCircle className="h-5 w-5 text-green-600 mr-2" />
            Token Usage Guide
          </h3>
          <div className="grid md:grid-cols-2 gap-6">
            <div>
              <h4 className="font-medium text-gray-900 mb-2">Content Length Estimates</h4>
              <ul className="space-y-2 text-sm text-gray-600">
                <li>• Short blog post (500 words): ~670 tokens</li>
                <li>• Medium article (1,000 words): ~1,350 tokens</li>
                <li>• Long-form content (2,000 words): ~2,700 tokens</li>
                <li>• Newsletter (800 words): ~1,080 tokens</li>
              </ul>
            </div>
            <div>
              <h4 className="font-medium text-gray-900 mb-2">Pro Tips</h4>
              <ul className="space-y-2 text-sm text-gray-600">
                <li>• More detailed prompts = better results</li>
                <li>• Bundle creation uses tokens per item</li>
                <li>• Tokens never expire</li>
                <li>• Higher tiers get better token rates</li>
              </ul>
            </div>
          </div>
        </div>

        {/* Security Notice */}
        <div className="mt-8 text-center">
          <div className="inline-flex items-center space-x-2 text-sm text-gray-600">
            <AlertCircle className="h-4 w-4" />
            <span>Secure payments powered by Stripe. Your payment information is never stored on our servers.</span>
          </div>
        </div>
      </div>
    </div>
  );
};

export default BuyTokensPage;

