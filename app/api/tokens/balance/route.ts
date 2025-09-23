import { NextRequest, NextResponse } from 'next/server';
import { createClient } from '@supabase/supabase-js';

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

    if (!userId) {
      return NextResponse.json(
        { success: false, error: 'User ID is required' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();

    // Get user token balance
    let { data: userTokens, error } = await supabase
      .from('user_tokens')
      .select('*')
      .eq('user_id', userId)
      .single();

    if (error && error.code === 'PGRST116') {
      // User doesn't exist, create with default Launch plan
      const { data: newUser, error: createError } = await supabase
        .from('user_tokens')
        .insert({
          user_id: userId,
          subscription_type: 'launch',
          total_tokens: 12000,
          used_tokens: 0,
          monthly_limit: 12000,
          monthly_used: 0
        })
        .select()
        .single();

      if (createError) {
        throw new Error('Failed to create user token record');
      }
      userTokens = newUser;
    } else if (error) {
      throw new Error('Failed to fetch user token balance');
    }

    // Calculate remaining tokens
    const remainingTokens = userTokens.total_tokens - userTokens.used_tokens;

    const response = {
      user_id: userTokens.user_id,
      total_tokens: userTokens.total_tokens,
      used_tokens: userTokens.used_tokens,
      remaining_tokens: remainingTokens,
      subscription_type: userTokens.subscription_type,
      monthly_limit: userTokens.monthly_limit,
      monthly_used: userTokens.monthly_used,
      monthly_reset_date: userTokens.monthly_reset_date
    };

    return NextResponse.json({
      success: true,
      balance: response
    });

  } catch (error: any) {
    console.error('Error in token balance API:', error);
    return NextResponse.json(
      { success: false, error: error.message || 'Internal server error' },
      { status: 500 }
    );
  }
}

export async function POST(request: NextRequest) {
  try {
    const body = await request.json();
    const { userId, tokensUsed, contentId, contentType, contentTitle } = body;

    if (!userId || !tokensUsed) {
      return NextResponse.json(
        { success: false, error: 'User ID and tokens used are required' },
        { status: 400 }
      );
    }

    const supabase = getSupabaseAdmin();

    // Get current user tokens
    const { data: userTokens, error: fetchError } = await supabase
      .from('user_tokens')
      .select('*')
      .eq('user_id', userId)
      .single();

    if (fetchError) {
      throw new Error('Failed to fetch user token balance');
    }

    // Check if user has enough tokens
    const remainingTokens = userTokens.total_tokens - userTokens.used_tokens;
    if (remainingTokens < tokensUsed) {
      return NextResponse.json({
        success: false,
        error: 'insufficient_tokens',
        remaining_tokens: remainingTokens,
        required_tokens: tokensUsed
      }, { status: 400 });
    }

    // Update user token balance
    const { error: updateError } = await supabase
      .from('user_tokens')
      .update({
        used_tokens: userTokens.used_tokens + tokensUsed,
        monthly_used: userTokens.monthly_used + tokensUsed,
        updated_at: new Date().toISOString()
      })
      .eq('user_id', userId);

    if (updateError) {
      throw new Error('Failed to update user token balance');
    }

    // Record usage event
    const { data: usage, error: usageError } = await supabase
      .from('token_usage')
      .insert({
        user_id: userId,
        content_id: contentId,
        tokens_used: tokensUsed,
        operation_type: 'content_generation',
        content_type: contentType,
        content_title: contentTitle
      })
      .select('id')
      .single();

    return NextResponse.json({
      success: true,
      usage_id: usage?.id,
      remaining_tokens: remainingTokens - tokensUsed,
      used_tokens: userTokens.used_tokens + tokensUsed,
      total_tokens: userTokens.total_tokens
    });

  } catch (error: any) {
    console.error('Error in token usage update API:', error);
    return NextResponse.json(
      { success: false, error: error.message || 'Internal server error' },
      { status: 500 }
    );
  }
}
