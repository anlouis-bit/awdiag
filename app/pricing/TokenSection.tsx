"use client";


import { useSession } from "next-auth/react";
import { useEffect, useState } from "react";
import { getPlanByName, type PlanKey } from "@/lib/plans";

export default function TokenSection() {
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
  );
}

