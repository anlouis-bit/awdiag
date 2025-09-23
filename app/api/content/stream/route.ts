import { NextRequest, NextResponse } from 'next/server';
import { createClient } from '@supabase/supabase-js';

// Initialize Supabase client
function createSupabaseClient() {
  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const supabaseKey = process.env.SUPABASE_SERVICE_ROLE_KEY;
  
  if (!supabaseUrl || !supabaseKey) {
    throw new Error('Missing Supabase environment variables');
  }
  
  return createClient(supabaseUrl, supabaseKey);
}

export async function GET(request: NextRequest) {
  const { searchParams } = new URL(request.url);
  const contentId = searchParams.get('contentId');
  
  if (!contentId) {
    return NextResponse.json({ error: 'Content ID is required' }, { status: 400 });
  }

  // Set up Server-Sent Events headers
  const headers = new Headers({
    'Content-Type': 'text/event-stream',
    'Cache-Control': 'no-cache',
    'Connection': 'keep-alive',
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET',
    'Access-Control-Allow-Headers': 'Content-Type',
  });

  // Create a readable stream for SSE
  const stream = new ReadableStream({
    start(controller) {
      // Send initial connection message
      controller.enqueue(`data: ${JSON.stringify({ 
        type: 'connected', 
        message: 'Connected to content stream',
        contentId 
      })}\n\n`);

      // Set up polling for content updates
      const pollInterval = setInterval(async () => {
        try {
          const supabase = createSupabaseClient();
          
          // Check if content is ready
          const { data, error } = await supabase
            .from('generated_content')
            .select('*')
            .eq('content_id', contentId)
            .single();

          if (error && error.code !== 'PGRST116') {
            // Send error message
            controller.enqueue(`data: ${JSON.stringify({ 
              type: 'error', 
              message: 'Database error occurred',
              error: error.message 
            })}\n\n`);
            return;
          }

          if (data) {
            // Content is ready! Send it to the client
            controller.enqueue(`data: ${JSON.stringify({ 
              type: 'content_ready', 
              data: {
                id: data.id,
                contentId: data.content_id,
                fileName: data.file_name,
                title: data.title,
                signedUrl: data.signed_url,
                filePath: data.file_path,
                content: data.content,
                status: data.status,
                createdAt: data.created_at
              }
            })}\n\n`);

            // Clean up and close the stream
            clearInterval(pollInterval);
            controller.close();
          } else {
            // Still processing, send status update
            controller.enqueue(`data: ${JSON.stringify({ 
              type: 'processing', 
              message: 'Content is still being generated...',
              contentId 
            })}\n\n`);
          }
        } catch (error) {
          console.error('SSE polling error:', error);
          controller.enqueue(`data: ${JSON.stringify({ 
            type: 'error', 
            message: 'Failed to check content status',
            error: error instanceof Error ? error.message : 'Unknown error'
          })}\n\n`);
        }
      }, 2000); // Poll every 2 seconds

      // Clean up on client disconnect
      request.signal.addEventListener('abort', () => {
        clearInterval(pollInterval);
        controller.close();
      });

      // Set a maximum timeout of 5 minutes
      setTimeout(() => {
        clearInterval(pollInterval);
        controller.enqueue(`data: ${JSON.stringify({ 
          type: 'timeout', 
          message: 'Content generation timed out. Please try again.',
          contentId 
        })}\n\n`);
        controller.close();
      }, 300000); // 5 minutes
    }
  });

  return new NextResponse(stream, { headers });
}

// Handle preflight requests for CORS
export async function OPTIONS() {
  return new NextResponse(null, {
    status: 200,
    headers: {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
    },
  });
}

