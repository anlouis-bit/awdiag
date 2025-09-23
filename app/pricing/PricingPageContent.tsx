"use client";

import { useSession } from "next-auth/react";
import { useEffect, useState } from "react";
import Image from "next/image";
import { getPlanByName, type PlanKey } from "@/lib/plans";

// Fix the image import paths - these should be relative to the app directory
import launchImg from "../../public/autowriter_launch_tier.png";
import growImg from "../../public/autowriter_grow_tier.png";
import dominateImg from "../../public/autowriter_dominate_tier_v2.png";

export default function PricingPageContent() {
  const { data: session } = useSession();
  const [userPlan, setUserPlan] = useState<PlanKey | null>(null);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    const fetchUserPlan = async () => {
      if (session?.user?.email) {
        try {
          const response = await fetch('/api/user/plan');
          if (response.ok) {
            const data = await response.json();
            setUserPlan(data.plan || null);
          }
        } catch (error) {
          console.error('Error fetching user plan:', error);
        }
      }
      setIsLoading(false);
    };

    fetchUserPlan();
  }, [session]);

  const currentPlan = userPlan ? getPlanByName(userPlan) : null;
  const topupPrice = currentPlan?.topupPricePer10kUsd || 9.99;
  const savingsPercent = userPlan === 'Launch' ? 0 : userPlan === 'Grow' ? 20 : 40;

  return (
    <div className="space-y-8">
      <div>
        <h1 className="text-xl font-semibold tracking-tight">Pricing</h1>
        {isLoading ? (
          <p className="text-sm text-slate-600 mt-1">Loading your plan details...</p>
        ) : userPlan ? (
          <div className="space-y-2">
            <p className="text-sm text-slate-600 mt-1">
              You're currently on the <span className="font-semibold text-blue-600">{userPlan}</span> plan
            </p>
            {currentPlan && (
              <div className="bg-blue-50 border border-blue-200 rounded-lg p-3">
                <p className="text-sm text-blue-800">
                  <span className="font-medium">Your current benefits:</span> {currentPlan.monthlyAllocation.toLocaleString()} tokens/month 
                  ({Math.round(currentPlan.monthlyAllocation * 0.75).toLocaleString()} words) • 
                  Extra tokens: ${currentPlan.topupPricePer10kUsd}/10K
                  {savingsPercent > 0 && (
                    <span className="text-green-700"> • {savingsPercent}% savings on top-ups!</span>
                  )}
                </p>
              </div>
            )}
          </div>
        ) : (
          <p className="text-sm text-slate-600 mt-1">Your trial comes with the Grow plan's token discount. More words, same low price.</p>
        )}
      </div>

      {/* Tiers */}
      <div className="grid grid-cols-1 gap-6 md:grid-cols-3">
        {/* Launch */}
        <article className="rounded-2xl bg-white shadow-sm ring-1 ring-slate-200 flex h-full flex-col">
          <div className="relative w-full overflow-hidden rounded-t-2xl bg-gray-900">
            <Image
              src={launchImg}
              alt="Launch tier"
              width={768}
              height={384}
              className="h-48 w-full object-contain"
              sizes="(min-width: 768px) 368px, 100vw"
              quality={60}
              placeholder="blur"
              priority
            />
          </div>
          <div className="flex-1 p-4 flex flex-col gap-3">
            <div className="flex items-center justify-between">
              <h2 className="text-base font-semibold">Launch</h2>
              <div className="text-sm font-semibold">$9.99<span className="text-slate-500">/month</span></div>
            </div>
            <p className="text-sm text-slate-600 text-center">"Your Content Creation Journey Starts Here"</p>
            <p className="text-sm text-slate-700">Perfect for ambitious creators testing AI-assisted writing or needing a creative boost for occasional projects.</p>
            <div className="text-sm font-medium">12,000 tokens (~9,000 words/month)</div>
            <div className="text-xs text-slate-600 text-center">Good for 4 blog posts (2k words each) or 6 newsletters (1.5k words each)</div>
            <div className="mt-2 text-xs uppercase tracking-wide text-slate-500">Key Features</div>
            <ul className="text-sm text-slate-700 list-disc pl-5 space-y-1">
              <li>✨ Complete AI Writing Arsenal</li>
              <li>🎯 Smart Template Library</li>
              <li>⚡ Instant Content Generation</li>
              <li>🛟 Expert Email Support (≤48 hours)</li>
            </ul>
            <div className="mt-2 text-xs uppercase tracking-wide text-slate-500">Extra Token Packages</div>
            <p className="text-sm text-slate-700">+10,000 tokens (~7,500 words) - $9.99</p>
            <p className="text-xs text-slate-500">Same great rate as your monthly plan</p>
            <form action="/api/stripe/checkout" method="POST" className="mt-auto pt-2">
              <input type="hidden" name="plan" value="launch" />
              <button className="btn-primary w-full" type="submit">Choose Launch</button>
            </form>
          </div>
        </article>

        {/* Grow */}
        <article className="rounded-2xl bg-white shadow-sm ring-1 ring-slate-200 flex h-full flex-col">
          <div className="relative w-full overflow-hidden rounded-t-2xl bg-gray-900">
            <Image
              src={growImg}
              alt="Grow tier"
              width={768}
              height={384}
              className="h-48 w-full object-contain"
              sizes="(min-width: 768px) 368px, 100vw"
              quality={60}
              placeholder="blur"
              loading="eager"
            />
          </div>
          <div className="flex-1 p-4 flex flex-col gap-3">
            <div className="flex items-center justify-between">
              <h2 className="text-base font-semibold">Grow</h2>
              <div className="text-sm font-semibold">$29.99<span className="text-slate-500">/month</span></div>
            </div>
            <div className="text-xs font-medium text-amber-600 text-center">🔥 MOST POPULAR - BEST VALUE 🔥</div>
            <p className="text-sm text-slate-600 text-center">"Scale Your Content Empire Like a Pro"</p>
            <p className="text-sm text-slate-700">The sweet spot for consistent, high‑impact content. 5× tokens for only 3× the price.</p>
            <div className="text-sm font-medium">60,000 tokens (~45,000 words/month)</div>
            <div className="text-xs text-slate-600 text-center">Good for 22 blog posts OR 30 newsletters (almost daily publishing)</div>
            <div className="mt-2 text-xs uppercase tracking-wide text-slate-500">Key Features</div>
            <ul className="text-sm text-slate-700 list-disc pl-5 space-y-1">
              <li>🎨 Advanced AI Writing Modes</li>
              <li>🚀 Priority Support (≤24 hours)</li>
              <li>📚 Expanded Template Vault</li>
              <li>💎 Everything from Launch</li>
            </ul>
            <div className="mt-2 text-xs uppercase tracking-wide text-slate-500">Extra Token Packages</div>
            <p className="text-sm text-slate-700">+10,000 tokens (~7,500 words) - $7.99</p>
            <p className="text-xs text-slate-500">20% savings vs Launch</p>
            <form action="/api/stripe/checkout" method="POST" className="mt-auto pt-2">
              <input type="hidden" name="plan" value="grow" />
              <button className="btn-primary w-full" type="submit">Choose Grow</button>
            </form>
          </div>
        </article>

        {/* Dominate */}
        <article className="rounded-2xl bg-white shadow-sm ring-1 ring-slate-200 flex h-full flex-col">
          <div className="relative w-full overflow-hidden rounded-t-2xl bg-gray-900">
            <Image
              src={dominateImg}
              alt="Dominate tier"
              width={768}
              height={384}
              className="h-48 w-full object-contain"
              sizes="(min-width: 768px) 368px, 100vw"
              quality={60}
              placeholder="blur"
              loading="eager"
            />
          </div>
          <div className="flex-1 p-4 flex flex-col gap-3">
            <div className="flex items-center justify-between">
              <h2 className="text-base font-semibold">Dominate</h2>
              <div className="text-sm font-semibold">$99.99<span className="text-slate-500">/month</span></div>
            </div>
            <p className="text-sm text-slate-600 text-center">"Unleash Unlimited Content Domination"</p>
            <p className="text-sm text-slate-700">Built for agencies and powerhouses who refuse to compromise.</p>
            <div className="text-sm font-medium">300,000 tokens (~225,000 words/month)</div>
            <div className="text-xs text-slate-600 text-center">Good for 100+ blog posts or 150 newsletters — built for agencies or high-volume creators</div>
            <div className="mt-2 text-xs uppercase tracking-wide text-slate-500">Key Features</div>
            <ul className="text-sm text-slate-700 list-disc pl-5 space-y-1">
              <li>🏢 Unlimited Project Organization</li>
              <li>🔌 Full API Access *</li>
              <li>⚡ Priority Processing Queue *</li>
              <li>🎯 Exclusive Template Vault *</li>
            </ul>
            <div className="mt-2 text-xs uppercase tracking-wide text-slate-500">Extra Token Packages</div>
            <p className="text-sm text-slate-700">+10,000 tokens (~7,500 words) - $5.99</p>
            <p className="text-xs text-slate-500">40% savings vs Launch</p>
            <form action="/api/stripe/checkout" method="POST" className="mt-auto pt-2">
              <input type="hidden" name="plan" value="dominate" />
              <button className="btn-primary w-full" type="submit">Choose Dominate</button>
            </form>
          </div>
        </article>
      </div>

      {/* Buy Extra Tokens */}
      <div className="rounded-2xl bg-white shadow-sm ring-1 ring-slate-200 p-4">
        <div className="flex flex-col gap-3 md:flex-row md:items-center md:justify-between">
          <div>
            <h3 className="text-base font-semibold">Buy Extra Tokens</h3>
            <p className="text-sm text-slate-600">
              +10,000 tokens (~7,500 words) for <span className="font-semibold">${topupPrice}</span>
              {savingsPercent > 0 && (
                <span className="text-green-600 ml-1">({savingsPercent}% savings vs Launch)</span>
              )}
            </p>
          </div>
          <a 
            href="/buy-tokens" 
            className="btn-primary inline-block text-center"
          >
            Buy 10,000 Tokens - ${topupPrice}
          </a>
        </div>
      </div>

      {/* Feature comparison table */}
      <div className="overflow-x-auto rounded-2xl bg-white shadow-sm ring-1 ring-slate-200">
        <table className="min-w-full text-sm">
          <thead className="bg-slate-50 text-slate-700">
            <tr>
              <th className="px-4 py-3 text-left">Feature</th>
              <th className="px-4 py-3 text-left">Launch</th>
              <th className="px-4 py-3 text-left">Grow</th>
              <th className="px-4 py-3 text-left">Dominate</th>
            </tr>
          </thead>
          <tbody>
            <tr className="border-t">
              <td className="px-4 py-3">Monthly Tokens</td>
              <td className="px-4 py-3">12,000</td>
              <td className="px-4 py-3">60,000</td>
              <td className="px-4 py-3">300,000</td>
            </tr>
            <tr className="border-t">
              <td className="px-4 py-3">Words/Month</td>
              <td className="px-4 py-3">~9,000</td>
              <td className="px-4 py-3">~45,000</td>
              <td className="px-4 py-3">~225,000</td>
            </tr>
            <tr className="border-t">
              <td className="px-4 py-3">Extra Token Rate</td>
              <td className="px-4 py-3">$9.99/10K</td>
              <td className="px-4 py-3">$7.99/10K</td>
              <td className="px-4 py-3">$5.99/10K</td>
            </tr>
            <tr className="border-t">
              <td className="px-4 py-3">Token Savings</td>
              <td className="px-4 py-3">Base Rate</td>
              <td className="px-4 py-3">20% Off</td>
              <td className="px-4 py-3">40% Off</td>
            </tr>
            <tr className="border-t">
              <td className="px-4 py-3">API Access *</td>
              <td className="px-4 py-3">❌</td>
              <td className="px-4 py-3">❌</td>
              <td className="px-4 py-3">✅</td>
            </tr>
            <tr className="border-t">
              <td className="px-4 py-3">Priority Processing **</td>
              <td className="px-4 py-3">❌</td>
              <td className="px-4 py-3">❌</td>
              <td className="px-4 py-3">✅</td>
            </tr>
            <tr className="border-t">
              <td className="px-4 py-3">Exclusive Templates ***</td>
              <td className="px-4 py-3">❌</td>
              <td className="px-4 py-3">❌</td>
              <td className="px-4 py-3">✅</td>
            </tr>
          </tbody>
        </table>
      </div>

      {/* Footnotes */}
      <div className="text-xs text-slate-500 space-y-1">
        <p>* API Access: Integrate content generation into your workflows and apps.</p>
        <p>** Priority Processing Queue: VIP generation during peak times.</p>
        <p>*** Exclusive Template Vault: 50+ premium templates not available on lower tiers.</p>
      </div>
    </div>
  );
}

