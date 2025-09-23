import { NextRequest, NextResponse } from 'next/server';

// Force dynamic rendering to avoid build-time environment variable issues
export const dynamic = 'force-dynamic';

export async function PUT(request: NextRequest) {
  try {
    // Check environment variables at runtime, not build time
    const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
    const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

    if (!supabaseUrl || !supabaseServiceKey) {
      return NextResponse.json(
        { 
          success: false, 
          error: 'Supabase configuration missing. Please check environment variables.' 
        },
        { status: 500 }
      );
    }

    // Dynamically import and create Supabase client
    const { createClient } = await import('@supabase/supabase-js');
    
    const supabase = createClient(supabaseUrl, supabaseServiceKey, {
      auth: {
        autoRefreshToken: false,
        persistSession: false
      }
    });

    const body = await request.json();
    const {
      userId,
      draftId,
      mainContent,
      sections,
      createVersion = false
    } = body;

    // Validate required fields
    if (!userId || !draftId) {
      return NextResponse.json(
        { success: false, error: 'User ID and Draft ID required' },
        { status: 400 }
      );
    }

    // Prepare sections data
    const sectionsData = {
      tldr: sections?.tldr || '',
      tweets: sections?.tweets || '',
      reels: sections?.reels || '',
      stories: sections?.stories || '',
      reddit: sections?.reddit || '',
      email_blasts: sections?.emailBlasts || '',
      blog_comments: sections?.blogComments || '',
      seo: sections?.seo || '',
      beehiiv: sections?.beehiiv || ''
    };

    // Call the database function to update content
    const { data, error } = await supabase.rpc('update_content_draft', {
      p_draft_id: draftId,
      p_user_id: userId,
      p_create_version: createVersion,
      p_main_content: mainContent,
      p_sections: sectionsData
    });

    if (error) {
      console.error('Database error:', error);
      return NextResponse.json(
        { success: false, error: 'Failed to update content' },
        { status: 500 }
      );
    }

    return NextResponse.json({
      success: true,
      message: 'Content updated successfully'
    });

  } catch (error) {
    console.error('API error:', error);
    return NextResponse.json(
      { success: false, error: 'Internal server error' },
      { status: 500 }
    );
  }
}

