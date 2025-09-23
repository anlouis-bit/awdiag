import { NextRequest, NextResponse } from 'next/server';

// Force dynamic rendering to avoid build-time environment variable issues
export const dynamic = 'force-dynamic';

export async function POST(request: NextRequest) {
  try {
    // Check environment variables at runtime, not build time
    const webhookUrl = process.env.NEXT_PUBLIC_N8N_WEBHOOK_URL;

    if (!webhookUrl) {
      return NextResponse.json(
        { 
          success: false, 
          error: 'Webhook configuration missing. Please check environment variables.' 
        },
        { status: 500 }
      );
    }

    const body = await request.json();
    
    console.log('🚀 Sending request to n8n webhook:', webhookUrl);
    console.log('📦 Request body:', JSON.stringify(body, null, 2));
    
    // Forward the request to n8n webhook
    const response = await fetch(webhookUrl, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify(body),
    });

    if (!response.ok) {
      console.error('❌ Webhook request failed:', response.status, response.statusText);
      return NextResponse.json(
        { success: false, error: 'Content generation failed' },
        { status: 500 }
      );
    }

    const result = await response.json();
    console.log('📡 n8n response:', JSON.stringify(result, null, 2));
    
    // Extract the raw content for the advanced page's parser
    let rawContent = '';
    
    if (result.data && result.data.content) {
      rawContent = result.data.content;
    } else if (result.content) {
      rawContent = result.content;
    } else if (result.data) {
      rawContent = typeof result.data === 'string' ? result.data : JSON.stringify(result.data);
    } else {
      rawContent = typeof result === 'string' ? result : JSON.stringify(result);
    }
    
    console.log('✅ Extracted raw content length:', rawContent.length);
    console.log('📝 Raw content preview:', rawContent.substring(0, 200) + '...');
    
    // Return the response in the EXACT format the advanced page expects:
    // Your page checks: if (!result.success || !result.data) { throw new Error("Invalid response format"); }
    // Then calls: parseGeneratedContent(result.data.content);
    const transformedResult = {
      success: true,
      data: {
        content: rawContent
      }
    };

    console.log('🎯 Final transformed response:', JSON.stringify(transformedResult, null, 2));
    return NextResponse.json(transformedResult);

  } catch (error) {
    console.error('💥 API error:', error);
    return NextResponse.json(
      { success: false, error: 'Internal server error' },
      { status: 500 }
    );
  }
}

