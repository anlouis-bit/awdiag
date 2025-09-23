import { NextRequest, NextResponse } from 'next/server';

// Response payload interface from n8n
interface N8nResponsePayload {
  success: boolean;
  contentId: string;
  fileUrl: string;
  fileName: string;
  title: string;
  status: 'completed' | 'failed';
  error?: string;
  metadata?: {
    wordCount?: number;
    generationTime?: number;
    model?: string;
    [key: string]: any;
  };
}

// In-memory storage for demo purposes (replace with database in production)
const contentResponses = new Map<string, any>();

export async function POST(request: NextRequest) {
  try {
    const body: N8nResponsePayload = await request.json();

    // Validate required fields
    if (!body.contentId || !body.fileUrl || !body.fileName || !body.title) {
      return NextResponse.json({
        success: false,
        message: 'Missing required fields: contentId, fileUrl, fileName, title',
        error: 'MISSING_FIELDS'
      }, { status: 400 });
    }

    // Log the response for debugging
    console.log(`n8n response received for content ID: ${body.contentId}`, body);

    // Store the response in memory (replace with database in production)
    contentResponses.set(body.contentId, {
      ...body,
      receivedAt: new Date().toISOString()
    });

    return NextResponse.json({
      success: true,
      message: 'Content response received successfully',
      contentId: body.contentId,
      timestamp: new Date().toISOString()
    }, { status: 200 });

  } catch (error) {
    console.error('n8n response error:', error);
    return NextResponse.json({
      success: false,
      message: 'Internal server error',
      error: 'INTERNAL_ERROR'
    }, { status: 500 });
  }
}

// GET method for retrieving content response
export async function GET(request: NextRequest) {
  const { searchParams } = new URL(request.url);
  const contentId = searchParams.get('contentId');

  if (!contentId) {
    return NextResponse.json({
      message: 'AutoWriter n8n Response Endpoint',
      status: 'active',
      methods: ['POST', 'GET'],
      documentation: 'n8n sends generated content details here after processing',
      usage: 'Add ?contentId=UUID to check content response'
    });
  }

  // Check if content response exists
  const response = contentResponses.get(contentId);
  
  if (!response) {
    return NextResponse.json({
      success: false,
      message: 'Content response not found',
      contentId: contentId,
      status: 'pending'
    }, { status: 404 });
  }

  return NextResponse.json({
    success: true,
    message: 'Content response retrieved',
    contentId: contentId,
    ...response
  });
}
