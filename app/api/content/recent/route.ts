// API Route: app/api/content/recent/route.ts
// This route fetches recent drafts from your existing generated_content table
export const dynamic = 'force-dynamic'; 
import { NextRequest, NextResponse } from 'next/server';
import { createClient } from '@supabase/supabase-js';

// Initialize Supabase client with service role key for server-side operations
function getSupabaseAdmin() {
  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY;

  if (!supabaseUrl || !supabaseServiceKey) {
    throw new Error('Missing Supabase environment variables');
  }

  return createClient(supabaseUrl, supabaseServiceKey);
}

export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const userId = searchParams.get('userId');
    const limit = parseInt(searchParams.get('limit') || '3');

    console.log('📋 Fetching recent drafts for user:', userId, 'limit:', limit);

    if (!userId) {
      return NextResponse.json(
        { success: false, error: 'User ID is required' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();

    // First, let's check what tables exist and their structure
    // Try the most likely table names based on your existing schema
    let drafts = null;
    let error = null;

    // Try generated_content table first (most likely based on your previous files)
    try {
      const { data, error: queryError } = await supabase
        .from('generated_content')
        .select(`
          id,
          title,
          content_type,
          topic,
          audience,
          goal,
          main_content,
          created_at
        `)
        .eq('user_id', userId)
        .order('created_at', { ascending: false })
        .limit(Math.min(limit, 10));

      if (!queryError && data) {
        drafts = data;
        console.log(`📋 Found ${data.length} drafts in generated_content table`);
      } else if (queryError) {
        console.log('📋 generated_content query error:', queryError);
        error = queryError;
      }
    } catch (e) {
      console.log('📋 generated_content table may not exist, trying alternatives...');
    }

    // If generated_content didn't work, try content_drafts table
    if (!drafts) {
      try {
        const { data, error: queryError } = await supabase
          .from('content_drafts')
          .select(`
            id,
            title,
            content_type,
            topic,
            audience,
            goal,
            main_content,
            created_at
          `)
          .eq('user_id', userId)
          .order('created_at', { ascending: false })
          .limit(Math.min(limit, 10));

        if (!queryError && data) {
          drafts = data;
          console.log(`📋 Found ${data.length} drafts in content_drafts table`);
        } else if (queryError) {
          console.log('📋 content_drafts query error:', queryError);
          error = queryError;
        }
      } catch (e) {
        console.log('📋 content_drafts table may not exist either...');
      }
    }

    // If still no drafts found, return empty array with success
    if (!drafts) {
      console.log('📋 No drafts found in any table, returning empty array');
      return NextResponse.json({
        success: true,
        drafts: [],
        count: 0,
        limit,
        message: 'No drafts found - this is normal for new users'
      });
    }

    // Process drafts to add computed fields
    const processedDrafts = drafts.map(draft => {
      // Calculate word count
      const wordCount = draft.main_content 
        ? draft.main_content.trim().split(/\s+/).filter(word => word.length > 0).length 
        : 0;

      // Create content preview (first 150 characters)
      const contentPreview = draft.main_content 
        ? draft.main_content.substring(0, 150) + (draft.main_content.length > 150 ? '...' : '')
        : 'No content available';

      // Calculate time ago
      const createdAt = new Date(draft.created_at);
      const now = new Date();
      const diffMs = now.getTime() - createdAt.getTime();
      const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));
      const diffHours = Math.floor(diffMs / (1000 * 60 * 60));
      const diffMinutes = Math.floor(diffMs / (1000 * 60));

      let timeAgo;
      if (diffDays > 0) {
        timeAgo = `${diffDays} day${diffDays > 1 ? 's' : ''} ago`;
      } else if (diffHours > 0) {
        timeAgo = `${diffHours} hour${diffHours > 1 ? 's' : ''} ago`;
      } else if (diffMinutes > 0) {
        timeAgo = `${diffMinutes} minute${diffMinutes > 1 ? 's' : ''} ago`;
      } else {
        timeAgo = 'Just now';
      }

      return {
        id: draft.id,
        title: draft.title || 'Untitled',
        content_type: draft.content_type || 'content',
        topic: draft.topic,
        audience: draft.audience,
        goal: draft.goal,
        word_count: wordCount,
        content_preview: contentPreview,
        created_at: draft.created_at,
        updated_at: draft.created_at, // Use created_at as fallback
        time_ago: timeAgo,
        main_content: draft.main_content
      };
    });

    console.log(`📋 Successfully processed ${processedDrafts.length} recent drafts`);

    return NextResponse.json({
      success: true,
      drafts: processedDrafts,
      count: processedDrafts.length,
      limit
    });

  } catch (error: any) {
    console.error('📋 Error in recent drafts API:', error);
    
    // Return a more helpful error message
    return NextResponse.json(
      { 
        success: false, 
        error: 'Failed to fetch recent drafts',
        details: error.message,
        // Provide fallback empty state
        drafts: [],
        count: 0
      },
      { status: 500 }
    );
  }
}

