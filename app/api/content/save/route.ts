// app/api/content/save/route.ts - Save API with Optional Fields (Option A)
import { NextRequest, NextResponse } from 'next/server';
import { createClient } from '@supabase/supabase-js';

// Force dynamic rendering to avoid build-time environment variable issues
export const dynamic = 'force-dynamic';

export async function POST(request: NextRequest) {
  try {
    // Check environment variables at runtime
    const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
    const supabaseKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

    if (!supabaseUrl || !supabaseKey) {
      console.error('Missing Supabase environment variables');
      return NextResponse.json(
        { 
          success: false, 
          error: 'Database configuration missing. Please check environment variables.' 
        },
        { status: 500 }
      );
    }

    // Create Supabase client
    const supabase = createClient(supabaseUrl, supabaseKey);

    const body = await request.json();
    console.log('💾 Save request body:', body);

    // Validate ONLY required fields
    const requiredFields = ['userId', 'title', 'contentType', 'topic', 'audience', 'goal', 'mainContent'];
    const missingFields = requiredFields.filter(field => {
      const value = body[field];
      return !value || (typeof value === 'string' && value.trim() === '');
    });

    if (missingFields.length > 0) {
      console.error('Missing required fields:', missingFields);
      return NextResponse.json(
        { 
          success: false, 
          error: `Missing required fields: ${missingFields.join(', ')}` 
        },
        { status: 400 }
      );
    }

    // Prepare data for database - only include non-null values
    const saveData: any = {
      // Required fields
      user_id: body.userId,
      title: body.title,
      content_type: body.contentType,
      topic: body.topic,
      audience: body.audience,
      goal: body.goal,
      main_content: body.mainContent,
    };

    // Optional fields - only include if they have actual values
    if (body.author_name && body.author_name.trim()) {
      saveData.author_name = body.author_name.trim();
    }

    if (body.promotional_link && body.promotional_link.trim()) {
      saveData.promotional_link = body.promotional_link.trim();
    }

    if (body.tags && Array.isArray(body.tags) && body.tags.length > 0) {
      saveData.tags = body.tags.filter(tag => tag && tag.trim());
    }

    if (body.tone && body.tone.trim()) {
      saveData.tone = body.tone.trim();
    }

    if (body.reading_level && body.reading_level.trim()) {
      saveData.reading_level = body.reading_level.trim();
    }

    if (body.word_count && typeof body.word_count === 'number') {
      saveData.word_count = body.word_count;
    }

    // Generation config - only include if it has meaningful data
    if (body.generationConfig && typeof body.generationConfig === 'object') {
      const config = body.generationConfig;
      const hasConfigData = Object.values(config).some(value => 
        value !== null && value !== undefined && value !== '' && 
        (typeof value !== 'object' || Object.keys(value).length > 0)
      );
      
      if (hasConfigData) {
        saveData.generation_config = config;
      }
    }

    // Sections - only include if they have content
    if (body.sections && typeof body.sections === 'object') {
      const sectionsWithContent = Object.entries(body.sections)
        .filter(([key, value]) => value && typeof value === 'string' && value.trim())
        .reduce((acc, [key, value]) => ({ ...acc, [key]: value }), {});
      
      if (Object.keys(sectionsWithContent).length > 0) {
        saveData.sections = sectionsWithContent;
      }
    }

    console.log('💾 Prepared save data:', saveData);

    // Save to database
    const { data: savedContent, error: saveError } = await supabase
      .from('generated_content')
      .insert([saveData])
      .select()
      .single();

    if (saveError) {
      console.error('Database save error:', saveError);
      return NextResponse.json(
        { 
          success: false, 
          error: `Database error: ${saveError.message}` 
        },
        { status: 500 }
      );
    }

    console.log('✅ Content saved successfully:', savedContent);

    return NextResponse.json({
      success: true,
      data: savedContent,
      message: 'Content saved successfully'
    });

  } catch (error) {
    console.error('Save API error:', error);
    return NextResponse.json(
      { 
        success: false, 
        error: 'Internal server error' 
      },
      { status: 500 }
    );
  }
}

