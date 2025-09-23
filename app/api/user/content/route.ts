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

    // Mock content data for now
    const contentData = {
      totalPieces: 156,
      thisWeek: 8,
      blogPosts: 89,
      newsletters: 45,
      social: 22,
      avgWordsPerPiece: 865
    };

    return NextResponse.json(contentData);
  } catch (error) {
    console.error('Error in GET /api/user/content:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
