export const dynamic = 'force-dynamic';
import { NextRequest, NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';

export async function GET(request: NextRequest) {
  try {
    const session = await getServerSession(authOptions);
    
    if (!session?.user?.email) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    // Mock usage data for now
    const usageData = {
      thisMonth: 32250,
      lastMonth: 28900,
      avgDaily: 1075,
      peakDay: 2450,
      contentGenerated: 28,
      wordsGenerated: 24200
    };

    return NextResponse.json(usageData);
  } catch (error) {
    console.error('Error in GET /api/user/usage:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
