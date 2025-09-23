// app/api/webhook/callback/route.ts
import { NextRequest, NextResponse } from 'next/server';
import { createClient } from '@supabase/supabase-js';

export async function POST(request: NextRequest) {
  try {
    // Initialize Supabase client inside the function to avoid build-time issues
    const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
    const supabaseKey = process.env.SUPABASE_SERVICE_ROLE_KEY;
    
    if (!supabaseUrl || !supabaseKey) {
      console.error('❌ Missing Supabase configuration');
      return NextResponse.json(
        { success: false, error: 'Server configuration error' },
        { status: 500 }
      );
    }
    
    const supabase = createClient(supabaseUrl, supabaseKey);
    
    const body = await request.json();
    
    console.log('📥 Webhook callback received:', body);
    
    // Extract the content data from n8n response
    const {
      file_name,
      title,
      signedUrl,
      path,
      content,
      generationId,
    } = body;
    
    if (!file_name || !title || !signedUrl) {
      return NextResponse.json(
        { success: false, error: 'Missing required fields' },
        { status: 400 }
      );
    }
    
    // Store the generated content in your database
    const { data, error } = await supabase
      .from('generated_content')
      .insert({
        content_id: generationId || crypto.randomUUID(),
        file_name,
        title,
        signed_url: signedUrl,
        file_path: path,
        content: content || '',
        status: 'completed',
        created_at: new Date().toISOString(),
        expires_at: new Date(Date.now() + 7 * 24 * 60 * 60 * 1000).toISOString(), // 7 days from now
      });
    
    if (error) {
      console.error('❌ Database error:', error);
      return NextResponse.json(
        { success: false, error: 'Database error' },
        { status: 500 }
      );
    }
    
    console.log('✅ Content stored successfully:', data);
    
    return NextResponse.json({
      success: true,
      message: 'Content received and stored successfully',
      data: data
    });
    
  } catch (error) {
    console.error('❌ Webhook callback error:', error);
    return NextResponse.json(
      { success: false, error: 'Internal server error' },
      { status: 500 }
    );
  }
}

