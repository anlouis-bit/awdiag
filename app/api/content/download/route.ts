export const dynamic = 'force-dynamic';
import { NextRequest, NextResponse } from 'next/server';

// Lazy import to avoid build-time initialization
async function getSupabaseAdmin() {
  const { createClient } = await import('@supabase/supabase-js');
  
  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

  if (!supabaseUrl || !supabaseServiceKey) {
    throw new Error('Missing Supabase environment variables');
  }

  return createClient(supabaseUrl, supabaseServiceKey, {
    auth: {
      autoRefreshToken: false,
      persistSession: false
    }
  });
}

export async function GET(request: NextRequest) {
  try {
    console.log('📥 Download route called');
    
    // Only initialize Supabase when the route is actually called
    const supabase = await getSupabaseAdmin();
    
    const { searchParams } = new URL(request.url);
    const draftId = searchParams.get('draftId');
    
    console.log('🔍 Requested draftId:', draftId);
    
    if (!draftId) {
      return NextResponse.json({ 
        success: false, 
        error: 'Missing draftId parameter' 
      }, { status: 400 });
    }

    // Fetch the content from database
    const { data, error } = await supabase
      .from('generated_content')
      .select('*')
      .eq('id', draftId)
      .single();

    if (error) {
      console.error('❌ Database error:', error);
      return NextResponse.json({ 
        success: false, 
        error: error.message 
      }, { status: 500 });
    }

    if (!data) {
      return NextResponse.json({ 
        success: false, 
        error: 'Content not found' 
      }, { status: 404 });
    }

    console.log('✅ Content found:', data.title);

    // Return the content for download
    return NextResponse.json({ 
      success: true, 
      content: data,
      filename: `${data.title || 'content'}.json`
    });

  } catch (error) {
    console.error('💥 Download route error:', error);
    return NextResponse.json({ 
      success: false, 
      error: error instanceof Error ? error.message : 'Internal server error'
    }, { status: 500 });
  }
}

