"use client";


import { useSession } from "next-auth/react";
import { useEffect, useState } from "react";
import { getPlanByName, type PlanKey } from "@/lib/plans";

export default function PricingHeader() {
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
  const savingsPercent = userPlan === 'Launch' ? 0 : userPlan === 'Grow' ? 20 : 40;

  if (isLoading) {
    return <p className="text-sm text-slate-600 mt-1">Loading your plan details...</p>;
  }

  if (userPlan) {
    return (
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
    );
  }

  return <p className="text-sm text-slate-600 mt-1">Your trial comes with the Grow plan's token discount. More words, same low price.</p>;
}

