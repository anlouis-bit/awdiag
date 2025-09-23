import 'server-only';
import { NextResponse } from 'next/server';
import { getServerUserIdOrNull } from '@/lib/user-id';
import { getUserPlan } from '@/lib/getUserPlan';

export const dynamic = 'force-dynamic';

export async function GET() {
  try {
    const userId = await getServerUserIdOrNull();
    if (!userId) {
      // guest-mode safe payload
      return NextResponse.json({
        success: true,
        guest: true,
        plan: null
      });
    }

    const plan = await getUserPlan(userId);
    return NextResponse.json({ success: true, guest: false, plan });
  } catch (err) {
    console.error('GET /api/user/plan error:', err);
    return NextResponse.json({ success: false, error: 'internal_error' }, { status: 500 });
  }
}

