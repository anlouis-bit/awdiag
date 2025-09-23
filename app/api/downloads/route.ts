export const dynamic = 'force-dynamic';
import { NextRequest, NextResponse } from 'next/server';
import { getServerSession } from 'next-auth';
import { authOptions } from '@/lib/auth';
import { supabaseAdmin } from '@/lib/supabase-admin';

export async function GET(request: NextRequest) {
  try {
    // Get user session from NextAuth
    const session = await getServerSession(authOptions);
    
    if (!session?.user?.email) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    const admin = supabaseAdmin;
    
    // Get user data from Supabase using email
    const { data: userData } = await admin.auth.admin.listUsers();
    const user = userData?.users?.find((u: any) => u.email === session.user.email);
    
    if (!user) {
      // User not found in Supabase, return empty downloads
      return NextResponse.json({
        downloads: [],
        stats: {
          totalFiles: 0,
          totalWords: 0,
          blogPosts: 0,
          newsletters: 0
        }
      });
    }

    // Get downloads from the downloads table
    const { data: downloads, error } = await admin
      .from("downloads")
      .select("*")
      .eq("user_id", user.id)
      .order("created_at", { ascending: false });

    if (error) {
      console.error('Error fetching downloads:', error);
      
      // If table doesn't exist, return mock data for now
      if (error.message?.includes('relation "downloads" does not exist')) {
        console.log('Downloads table not found, returning mock data');
        const mockDownloads = [
          {
            id: 'mock-1',
            title: 'The Future of AI in Content Creation',
            content_type: 'blog_post',
            file_name: 'ai-content-creation-blog.md',
            file_size: 15420,
            word_count: 2150,
            file_url: '#',
            content_preview: 'Artificial Intelligence is revolutionizing how we create content...',
            tags: ['AI', 'Content Creation', 'Technology'],
            created_at: new Date(Date.now() - 2 * 24 * 60 * 60 * 1000).toISOString()
          },
          {
            id: 'mock-2',
            title: 'Weekly Marketing Newsletter - Q4 Strategy',
            content_type: 'newsletter',
            file_name: 'q4-marketing-strategy-newsletter.md',
            file_size: 8920,
            word_count: 1480,
            file_url: '#',
            content_preview: 'As we approach the final quarter of the year...',
            tags: ['Marketing', 'Strategy', 'Q4'],
            created_at: new Date(Date.now() - 5 * 24 * 60 * 60 * 1000).toISOString()
          }
        ];
        
        return NextResponse.json({
          downloads: mockDownloads,
          stats: {
            totalFiles: 2,
            totalWords: 3630,
            blogPosts: 1,
            newsletters: 1
          }
        });
      }
      
      return NextResponse.json({ 
        error: 'Failed to fetch downloads',
        downloads: [],
        stats: {
          totalFiles: 0,
          totalWords: 0,
          blogPosts: 0,
          newsletters: 0
        }
      }, { status: 500 });
    }

    // Calculate stats
    const totalFiles = downloads?.length || 0;
    const totalWords = downloads?.reduce((sum, item) => sum + (item.word_count || 0), 0) || 0;
    const blogPosts = downloads?.filter(item => item.content_type === 'blog_post').length || 0;
    const newsletters = downloads?.filter(item => item.content_type === 'newsletter').length || 0;

    return NextResponse.json({
      downloads: downloads || [],
      stats: {
        totalFiles,
        totalWords,
        blogPosts,
        newsletters
      }
    });

  } catch (error) {
    console.error('Error fetching downloads:', error);
    return NextResponse.json({ 
      error: 'Failed to fetch downloads',
      downloads: [],
      stats: {
        totalFiles: 0,
        totalWords: 0,
        blogPosts: 0,
        newsletters: 0
      }
    }, { status: 500 });
  }
}
