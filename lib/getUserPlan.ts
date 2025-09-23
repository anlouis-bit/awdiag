import 'server-only';
import { supabaseAdmin } from './supabase-admin';
import { PLANS, getPlanByName, PlanEntitlements } from './plans';

export interface ResolvedUserPlan {
  plan: PlanEntitlements;
  planName: string;
  monthlyAllocation: number;
  topupPricePer10kUsd: number;
}

/**
 * Resolve the user's plan and entitlements.
 * Precedence:
 * 1) latest autowriter_usage row (plan_name, monthly_allocation)
 * 2) profile/subscription table (TODO)
 * 3) catalog by plan_name
 * 4) fallback to Launch
 */
export async function getUserPlan(userId: string): Promise<ResolvedUserPlan> {
  const admin = supabaseAdmin; // ← was supabaseAdmin()

  let planName: string | null = null;
  let monthlyAllocation: number | null = null;

  try {
    const { data: rows } = await admin
      .from('autowriter_usage')
      .select('plan_name, monthly_allocation')
      .eq('user_id', userId)
      .order('created_at', { ascending: false })
      .limit(1);

    if (rows && rows.length) {
      planName = (rows[0]?.plan_name as string | null) ?? null;
      monthlyAllocation = (rows[0]?.monthly_allocation as number | null) ?? null;
    }
  } catch {
    // ignore; will fall back to catalog/defaults
  }

  const catalogPlan = getPlanByName(planName) ?? PLANS.Launch;
  const allocation = monthlyAllocation ?? catalogPlan.monthlyAllocation;

  return {
    plan: catalogPlan,
    planName: catalogPlan.label,
    monthlyAllocation: allocation,
    topupPricePer10kUsd: catalogPlan.topupPricePer10kUsd,
  };
}
