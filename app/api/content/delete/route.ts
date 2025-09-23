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

export async function DELETE(request: NextRequest) {
  try {
    const body = await request.json();
    const { contentId, userId } = body;

    console.log('🗑️ Deleting content:', { contentId, userId });

    if (!contentId || !userId) {
      return NextResponse.json(
        { success: false, error: 'Content ID and User ID are required' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();

    // First, verify the content belongs to the user
    const { data: existingContent, error: fetchError } = await supabase
      .from('generated_content')
      .select('id, title, user_id')
      .eq('id', contentId)
      .eq('user_id', userId)
      .single();

    if (fetchError) {
      console.error('🗑️ Error fetching content for deletion:', fetchError);
      return NextResponse.json(
        { success: false, error: 'Content not found or access denied' },
        { status: 404 }
      );
    }

    if (!existingContent) {
      return NextResponse.json(
        { success: false, error: 'Content not found or you do not have permission to delete it' },
        { status: 404 }
      );
    }

    // Delete the content
    const { error: deleteError } = await supabase
      .from('generated_content')
      .delete()
      .eq('id', contentId)
      .eq('user_id', userId);

    if (deleteError) {
      console.error('🗑️ Database error deleting content:', deleteError);
      return NextResponse.json(
        { success: false, error: 'Failed to delete content from database' },
        { status: 500 }
      );
    }

    console.log(`🗑️ Successfully deleted content: ${existingContent.title}`);

    return NextResponse.json({
      success: true,
      message: 'Content deleted successfully',
      deletedContent: {
        id: contentId,
        title: existingContent.title
      }
    });

  } catch (error: any) {
    console.error('🗑️ Error in delete API:', error);
    return NextResponse.json(
      { success: false, error: error.message || 'Internal server error' },
      { status: 500 }
    );
  }
}

