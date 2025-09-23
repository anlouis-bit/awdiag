import { NextRequest, NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';

export async function GET(request: NextRequest) {
  try {
    const session = await getServerSession(authOptions);
    
    if (!session?.user?.email) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    // Mock API data for now
    const apiData = {
      keys: [
        { 
          id: 1, 
          name: "Production API", 
          key: "sk-autowriter-1234567890abcdef", 
          created: "2024-03-15", 
          lastUsed: "2024-03-20" 
        },
        { 
          id: 2, 
          name: "Development API", 
          key: "sk-autowriter-abcdef1234567890", 
          created: "2024-03-10", 
          lastUsed: "2024-03-18" 
        }
      ],
      requests: 1247,
      errors: 3,
      uptime: 99.9
    };

    return NextResponse.json(apiData);
  } catch (error) {
    console.error('Error in GET /api/user/api:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
