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

    console.log('📋 Fetching drafts for user:', userId);

    if (!userId) {
      return NextResponse.json(
        { success: false, error: 'User ID is required' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();

    // Fetch all content for the user, ordered by creation date (newest first)
    // Only select columns that actually exist in the database
    const { data: drafts, error } = await supabase
      .from('generated_content')
      .select(`
        id,
        title,
        content_type,
        topic,
        audience,
        goal,
        main_content,
        sections,
        created_at
      `)
      .eq('user_id', userId)
      .order('created_at', { ascending: false });

    if (error) {
      console.error('📋 Database error fetching drafts:', error);
      return NextResponse.json(
        { success: false, error: 'Failed to fetch drafts from database' },
        { status: 500 }
      );
    }

    console.log(`📋 Successfully fetched ${drafts?.length || 0} drafts`);

    // Process drafts to add computed fields and missing properties
    const processedDrafts = (drafts || []).map(draft => ({
      ...draft,
      // Add missing fields with default values for frontend compatibility
      updated_at: draft.created_at, // Use created_at as fallback for updated_at
      author_name: null,
      promotional_link: null,
      tags: null,
      // Calculate word count
      word_count: draft.main_content ? draft.main_content.trim().split(/\s+/).filter(word => word.length > 0).length : 0,
      // Parse sections if it's a string
      sections: typeof draft.sections === 'string' 
        ? (() => {
            try {
              return JSON.parse(draft.sections);
            } catch (e) {
              console.error('Error parsing sections for draft', draft.id, e);
              return null;
            }
          })()
        : draft.sections
    }));

    return NextResponse.json({
      success: true,
      drafts: processedDrafts,
      count: processedDrafts.length
    });

  } catch (error: any) {
    console.error('📋 Error in drafts API:', error);
    return NextResponse.json(
      { success: false, error: error.message || 'Internal server error' },
      { status: 500 }
    );
  }
}

