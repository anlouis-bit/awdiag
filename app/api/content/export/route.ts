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

// Format content for different export formats
function formatContent(draft: any, format: 'txt' | 'rtf' | 'md'): string {
  const title = draft.title || 'Untitled Content';
  const topic = draft.topic || 'N/A';
  const audience = draft.audience || 'N/A';
  const goal = draft.goal || 'N/A';
  const contentType = draft.content_type || 'N/A';
  const authorName = draft.author_name || 'N/A';
  const promotionalLink = draft.promotional_link || 'N/A';
  const createdAt = new Date(draft.created_at).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  });

  // Parse sections
  let sections = null;
  try {
    if (draft.sections) {
      sections = typeof draft.sections === 'string' ? JSON.parse(draft.sections) : draft.sections;
    }
  } catch (e) {
    console.error('Error parsing sections:', e);
  }

  switch (format) {
    case 'md':
      let mdContent = `# ${title}\n\n`;
      mdContent += `**Topic:** ${topic}\n`;
      mdContent += `**Audience:** ${audience}\n`;
      mdContent += `**Goal:** ${goal}\n`;
      mdContent += `**Content Type:** ${contentType}\n`;
      if (authorName !== 'N/A') mdContent += `**Author:** ${authorName}\n`;
      if (promotionalLink !== 'N/A') mdContent += `**Promotional Link:** ${promotionalLink}\n`;
      mdContent += `**Created:** ${createdAt}\n\n`;
      mdContent += `---\n\n`;
      mdContent += `## Main Content\n\n${draft.main_content || ''}\n\n`;
      
      if (sections) {
        Object.entries(sections).forEach(([key, content]) => {
          const sectionTitle = key.replace(/([A-Z])/g, ' $1').replace(/^./, str => str.toUpperCase());
          mdContent += `## ${sectionTitle}\n\n${typeof content === 'string' ? content : JSON.stringify(content, null, 2)}\n\n`;
        });
      }
      
      return mdContent;

    case 'txt':
      let txtContent = `${title}\n`;
      txtContent += `${'='.repeat(title.length)}\n\n`;
      txtContent += `Topic: ${topic}\n`;
      txtContent += `Audience: ${audience}\n`;
      txtContent += `Goal: ${goal}\n`;
      txtContent += `Content Type: ${contentType}\n`;
      if (authorName !== 'N/A') txtContent += `Author: ${authorName}\n`;
      if (promotionalLink !== 'N/A') txtContent += `Promotional Link: ${promotionalLink}\n`;
      txtContent += `Created: ${createdAt}\n\n`;
      txtContent += `${'-'.repeat(50)}\n\n`;
      txtContent += `MAIN CONTENT\n\n${draft.main_content || ''}\n\n`;
      
      if (sections) {
        Object.entries(sections).forEach(([key, content]) => {
          const sectionTitle = key.replace(/([A-Z])/g, ' $1').replace(/^./, str => str.toUpperCase()).toUpperCase();
          txtContent += `${sectionTitle}\n\n${typeof content === 'string' ? content : JSON.stringify(content, null, 2)}\n\n`;
        });
      }
      
      return txtContent;

    case 'rtf':
      let rtfContent = `{\\rtf1\\ansi\\deff0 {\\fonttbl {\\f0 Times New Roman;}}`;
      rtfContent += `\\f0\\fs24 `;
      rtfContent += `{\\b\\fs32 ${title}}\\par\\par`;
      rtfContent += `{\\b Topic:} ${topic}\\par`;
      rtfContent += `{\\b Audience:} ${audience}\\par`;
      rtfContent += `{\\b Goal:} ${goal}\\par`;
      rtfContent += `{\\b Content Type:} ${contentType}\\par`;
      if (authorName !== 'N/A') rtfContent += `{\\b Author:} ${authorName}\\par`;
      if (promotionalLink !== 'N/A') rtfContent += `{\\b Promotional Link:} ${promotionalLink}\\par`;
      rtfContent += `{\\b Created:} ${createdAt}\\par\\par`;
      rtfContent += `\\line\\par`;
      rtfContent += `{\\b\\fs28 Main Content}\\par\\par`;
      rtfContent += `${(draft.main_content || '').replace(/\n/g, '\\par ')}\\par\\par`;
      
      if (sections) {
        Object.entries(sections).forEach(([key, content]) => {
          const sectionTitle = key.replace(/([A-Z])/g, ' $1').replace(/^./, str => str.toUpperCase());
          rtfContent += `{\\b\\fs28 ${sectionTitle}}\\par\\par`;
          rtfContent += `${(typeof content === 'string' ? content : JSON.stringify(content, null, 2)).replace(/\n/g, '\\par ')}\\par\\par`;
        });
      }
      
      rtfContent += `}`;
      return rtfContent;

    default:
      throw new Error(`Unsupported format: ${format}`);
  }
}

export async function POST(request: NextRequest) {
  try {
    const body = await request.json();
    const { contentId, format, userId } = body;

    console.log('📥 Exporting content:', { contentId, format, userId });

    if (!contentId || !format || !userId) {
      return NextResponse.json(
        { success: false, error: 'Content ID, format, and User ID are required' },
        { status: 400 }
      );
    }

    if (!['txt', 'rtf', 'md'].includes(format)) {
      return NextResponse.json(
        { success: false, error: 'Format must be txt, rtf, or md' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();

    // Fetch the content
    const { data: draft, error } = await supabase
      .from('generated_content')
      .select(`
        id,
        title,
        content_type,
        topic,
        audience,
        goal,
        main_content,
        author_name,
        promotional_link,
        sections,
        created_at
      `)
      .eq('id', contentId)
      .eq('user_id', userId)
      .single();

    if (error) {
      console.error('📥 Database error fetching content for export:', error);
      return NextResponse.json(
        { success: false, error: 'Content not found or access denied' },
        { status: 404 }
      );
    }

    if (!draft) {
      return NextResponse.json(
        { success: false, error: 'Content not found' },
        { status: 404 }
      );
    }

    // Format the content
    const formattedContent = formatContent(draft, format);

    // Set appropriate content type and headers
    const contentTypes = {
      txt: 'text/plain',
      rtf: 'application/rtf',
      md: 'text/markdown'
    };

    const filename = `${draft.title.replace(/[^a-zA-Z0-9]/g, '_')}.${format}`;

    console.log(`📥 Successfully exported content as ${format.toUpperCase()}: ${draft.title}`);

    return new NextResponse(formattedContent, {
      status: 200,
      headers: {
        'Content-Type': contentTypes[format],
        'Content-Disposition': `attachment; filename="${filename}"`,
        'Cache-Control': 'no-cache'
      }
    });

  } catch (error: any) {
    console.error('📥 Error in export API:', error);
    return NextResponse.json(
      { success: false, error: error.message || 'Internal server error' },
      { status: 500 }
    );
  }
}

