// Authentication API Routes for AutoWriter with Supabase Integration
// Place this file at: app/lib/auth-handlers.ts

import { NextRequest, NextResponse } from 'next/server';
import bcrypt from 'bcryptjs';
import { createClient, type SupabaseClient } from '@supabase/supabase-js';
import { TokenManager, RateLimiter, type User as PublicUser } from '../middleware/auth';

// Internal user shape for DB operations (includes password hash)
export type UserWithPassword = PublicUser & { passwordHash?: string };

// Lazy Supabase client to avoid build-time crashes when env vars are missing
let supabase: SupabaseClient | null = null;
const SUPABASE_URL = process.env.SUPABASE_URL;
const SUPABASE_SERVICE_ROLE_KEY = process.env.SUPABASE_SERVICE_ROLE_KEY;
const SUPABASE_CONFIGURED = Boolean(SUPABASE_URL && SUPABASE_SERVICE_ROLE_KEY);

function ensureSupabase(): SupabaseClient {
  if (!supabase) {
    if (!SUPABASE_CONFIGURED) {
      throw new Error('Supabase is not configured.');
    }
    supabase = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);
  }
  return supabase;
}

// In-memory fallback store when Supabase is not configured
const memoryUsersByEmail = new Map<string, UserWithPassword>();

// Database class with Supabase integration
class Database {
  static async findUserByEmail(email: string): Promise<UserWithPassword | null> {
    const normalized = email.toLowerCase();
    if (!SUPABASE_CONFIGURED) {
      return memoryUsersByEmail.get(normalized) || null;
    }
    try {
      const { data, error } = await ensureSupabase()
        .from('users')
        .select('*')
        .eq('email', normalized)
        .single();
      if (error || !data) return null;
      return {
        id: data.id,
        firstName: data.first_name,
        lastName: data.last_name,
        email: data.email,
        role: data.role,
        isActive: data.is_active,
        createdAt: new Date(data.created_at),
        lastLogin: data.last_login ? new Date(data.last_login) : undefined,
        passwordHash: data.password_hash
      };
    } catch (error) {
      console.error('Error finding user by email:', error);
      return null;
    }
  }

  static async findUserById(id: string): Promise<UserWithPassword | null> {
    if (!SUPABASE_CONFIGURED) {
      for (const user of memoryUsersByEmail.values()) {
        if (user.id === id) return user;
      }
      return null;
    }
    try {
      const { data, error } = await ensureSupabase()
        .from('users')
        .select('*')
        .eq('id', id)
        .single();
      if (error || !data) return null;
      return {
        id: data.id,
        firstName: data.first_name,
        lastName: data.last_name,
        email: data.email,
        role: data.role,
        isActive: data.is_active,
        createdAt: new Date(data.created_at),
        lastLogin: data.last_login ? new Date(data.last_login) : undefined,
        passwordHash: data.password_hash
      };
    } catch (error) {
      console.error('Error finding user by ID:', error);
      return null;
    }
  }

  static async createUser(userData: Omit<PublicUser, 'id' | 'createdAt'> & { passwordHash: string }): Promise<UserWithPassword> {
    if (!SUPABASE_CONFIGURED) {
      const newUser: UserWithPassword = {
        id: `mem_${Date.now()}`,
        firstName: userData.firstName,
        lastName: userData.lastName,
        email: userData.email.toLowerCase(),
        role: userData.role,
        isActive: userData.isActive,
        createdAt: new Date(),
        lastLogin: undefined,
        passwordHash: userData.passwordHash
      };
      memoryUsersByEmail.set(newUser.email, newUser);
      return newUser;
    }
    try {
      const { data, error } = await ensureSupabase()
        .from('users')
        .insert([{
          first_name: userData.firstName,
          last_name: userData.lastName,
          email: userData.email.toLowerCase(),
          password_hash: userData.passwordHash,
          role: userData.role,
          is_active: userData.isActive
        }])
        .select()
        .single();
      
      if (error) throw error;
      
      return {
        id: data.id,
        firstName: data.first_name,
        lastName: data.last_name,
        email: data.email,
        role: data.role,
        isActive: data.is_active,
        createdAt: new Date(data.created_at),
        lastLogin: data.last_login ? new Date(data.last_login) : undefined,
        passwordHash: data.password_hash
      };
    } catch (error) {
      console.error('Error creating user:', error);
      throw error;
    }
  }

  static async updateUser(
    id: string,
    updates: Partial<PublicUser> & { passwordHash?: string }
  ): Promise<UserWithPassword | null> {
    if (!SUPABASE_CONFIGURED) {
      for (const [email, user] of memoryUsersByEmail.entries()) {
        if (user.id === id) {
          const updated: UserWithPassword = {
            ...user,
            ...updates,
            email: updates.email ? updates.email.toLowerCase() : user.email,
            lastLogin: updates.lastLogin ?? user.lastLogin,
            passwordHash: updates.passwordHash ?? user.passwordHash
          };
          memoryUsersByEmail.delete(email);
          memoryUsersByEmail.set(updated.email, updated);
          return updated;
        }
      }
      return null;
    }
    try {
      const updateData: any = {};
      
      if (updates.firstName) updateData.first_name = updates.firstName;
      if (updates.lastName) updateData.last_name = updates.lastName;
      if (updates.email) updateData.email = updates.email.toLowerCase();
      if (updates.role) updateData.role = updates.role;
      if (updates.isActive !== undefined) updateData.is_active = updates.isActive;
      if (updates.lastLogin) updateData.last_login = updates.lastLogin.toISOString();
      if ((updates as any).passwordHash) updateData.password_hash = (updates as any).passwordHash;
      
      updateData.updated_at = new Date().toISOString();

      const { data, error } = await ensureSupabase()
        .from('users')
        .update(updateData)
        .eq('id', id)
        .select()
        .single();
      
      if (error || !data) return null;
      
      return {
        id: data.id,
        firstName: data.first_name,
        lastName: data.last_name,
        email: data.email,
        role: data.role,
        isActive: data.is_active,
        createdAt: new Date(data.created_at),
        lastLogin: data.last_login ? new Date(data.last_login) : undefined,
        passwordHash: data.password_hash
      };
    } catch (error) {
      console.error('Error updating user:', error);
      return null;
    }
  }

  static async storeResetToken(token: string, userId: string, expiresIn: number = 3600000): Promise<void> {
    try {
      const expiresAt = new Date(Date.now() + expiresIn);
      
      // Create password_reset_tokens table if it doesn't exist
      await ensureSupabase().rpc('create_reset_tokens_table_if_not_exists');
      
      const { error } = await ensureSupabase()
        .from('password_reset_tokens')
        .upsert({
          token,
          user_id: userId,
          expires_at: expiresAt.toISOString(),
          created_at: new Date().toISOString()
        });
      
      if (error) throw error;
    } catch (error) {
      console.error('Error storing reset token:', error);
      // For now, we'll use in-memory storage as fallback
      this.memoryResetTokens.set(token, {
        userId,
        expires: new Date(Date.now() + expiresIn)
      });
    }
  }

  static async getResetToken(token: string): Promise<{ userId: string; expires: Date } | null> {
    try {
      const { data, error } = await ensureSupabase()
        .from('password_reset_tokens')
        .select('user_id, expires_at')
        .eq('token', token)
        .single();
      
      if (error || !data) {
        // Fallback to memory storage
        return this.memoryResetTokens.get(token) || null;
      }
      
      const expires = new Date(data.expires_at);
      if (expires < new Date()) {
        // Token expired, delete it
        await this.deleteResetToken(token);
        return null;
      }
      
      return {
        userId: data.user_id,
        expires
      };
    } catch (error) {
      console.error('Error getting reset token:', error);
      return this.memoryResetTokens.get(token) || null;
    }
  }

  static async deleteResetToken(token: string): Promise<void> {
    try {
      await ensureSupabase()
        .from('password_reset_tokens')
        .delete()
        .eq('token', token);
    } catch (error) {
      console.error('Error deleting reset token:', error);
    }
    
    // Also remove from memory storage
    this.memoryResetTokens.delete(token);
  }

  // Fallback in-memory storage for reset tokens
  private static memoryResetTokens = new Map<string, { userId: string; expires: Date }>();
}

// POST /api/auth/register
export async function registerHandler(request: NextRequest): Promise<NextResponse> {
  try {
    const { firstName, lastName, email, password, subscribeNewsletter } = await request.json();

    // Validation
    if (!firstName || !lastName || !email || !password) {
      return NextResponse.json(
        { error: 'All fields are required' },
        { status: 400 }
      );
    }

    if (password.length < 8) {
      return NextResponse.json(
        { error: 'Password must be at least 8 characters long' },
        { status: 400 }
      );
    }

    if (!/(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/.test(password)) {
      return NextResponse.json(
        { error: 'Password must contain at least one uppercase letter, one lowercase letter, and one number' },
        { status: 400 }
      );
    }

    // Rate limiting
    const clientIP = request.headers.get('x-forwarded-for') || 'unknown';
    if (RateLimiter.isRateLimited(`register_${clientIP}`, 3, 15 * 60 * 1000)) {
      return NextResponse.json(
        { error: 'Too many registration attempts. Please try again later.' },
        { status: 429 }
      );
    }

    // Check if user already exists
    const existingUser = await Database.findUserByEmail(email);
    if (existingUser) {
      return NextResponse.json(
        { error: 'An account with this email already exists' },
        { status: 409 }
      );
    }

    // Hash password
    const saltRounds = 12;
    const hashedPassword = await bcrypt.hash(password, saltRounds);

    // Create user
    const newUser = await Database.createUser({
      firstName: firstName.trim(),
      lastName: lastName.trim(),
      email: email.toLowerCase().trim(),
      role: 'user', // Default role
      isActive: true,
      lastLogin: undefined,
      passwordHash: hashedPassword
    });

    // Generate tokens
    const { accessToken, refreshToken } = TokenManager.generateTokens(newUser);

    // Return success (don't include password hash)
    const { passwordHash, ...userWithoutPassword } = newUser;
    
    const res = NextResponse.json({
      message: 'Account created successfully',
      user: userWithoutPassword,
      token: accessToken,
      refreshToken
    }, { status: 201 });
    // Also set auth cookie for middleware-based flows
    try {
      res.cookies.set('auth_token', accessToken, {
        httpOnly: true,
        sameSite: 'lax',
        secure: process.env.NODE_ENV === 'production',
        maxAge: 7 * 24 * 60 * 60
      });
    } catch {}
    return res;

  } catch (error) {
    console.error('Registration error:', error);
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    );
  }
}

// POST /api/auth/login
export async function loginHandler(request: NextRequest): Promise<NextResponse> {
  try {
    const { email, password, rememberMe } = await request.json();

    // Validation
    if (!email || !password) {
      return NextResponse.json(
        { error: 'Email and password are required' },
        { status: 400 }
      );
    }

    // Rate limiting
    const clientIP = request.headers.get('x-forwarded-for') || 'unknown';
    if (RateLimiter.isRateLimited(`login_${clientIP}`, 5, 15 * 60 * 1000)) {
      const remainingTime = RateLimiter.getRemainingTime(`login_${clientIP}`);
      return NextResponse.json(
        { 
          error: 'Too many login attempts. Please try again later.',
          retryAfter: Math.ceil(remainingTime / 1000)
        },
        { status: 429 }
      );
    }

    // Find user
    let user = await Database.findUserByEmail(email);
    if (!user) {
      // Dev fallback: if no Supabase and user not found, create on the fly
      if (!SUPABASE_CONFIGURED) {
        const saltRounds = 12;
        const hashedPassword = await bcrypt.hash(password, saltRounds);
        user = await Database.createUser({
          firstName: 'User',
          lastName: 'Local',
          email: email.toLowerCase().trim(),
          role: 'user',
          isActive: true,
          lastLogin: undefined,
          passwordHash: hashedPassword
        });
      } else {
        return NextResponse.json(
          { error: 'Invalid email or password' },
          { status: 401 }
        );
      }
    }

    // Check if account is active
    if (!user.isActive) {
      return NextResponse.json(
        { error: 'Account has been suspended. Please contact support.' },
        { status: 403 }
      );
    }

    // Verify password
    const isValidPassword = await bcrypt.compare(password, user.passwordHash!);

    if (!isValidPassword) {
      return NextResponse.json(
        { error: 'Invalid email or password' },
        { status: 401 }
      );
    }

    // Update last login
    await Database.updateUser(user.id, { lastLogin: new Date() });

    // Generate tokens
    const { accessToken, refreshToken } = TokenManager.generateTokens(user);

    // Return success
    const { passwordHash, ...userWithoutPassword } = user;
    
    const res = NextResponse.json({
      message: 'Login successful',
      user: userWithoutPassword,
      token: accessToken,
      refreshToken
    });
    try {
      res.cookies.set('auth_token', accessToken, {
        httpOnly: true,
        sameSite: 'lax',
        secure: process.env.NODE_ENV === 'production',
        maxAge: rememberMe ? 30 * 24 * 60 * 60 : 7 * 24 * 60 * 60
      });
    } catch {}
    return res;

  } catch (error) {
    console.error('Login error:', error);
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    );
  }
}

// POST /api/auth/forgot-password
export async function forgotPasswordHandler(request: NextRequest): Promise<NextResponse> {
  try {
    const { email } = await request.json();

    if (!email) {
      return NextResponse.json(
        { error: 'Email is required' },
        { status: 400 }
      );
    }

    // Rate limiting
    const clientIP = request.headers.get('x-forwarded-for') || 'unknown';
    if (RateLimiter.isRateLimited(`forgot_${clientIP}`, 3, 15 * 60 * 1000)) {
      return NextResponse.json(
        { error: 'Too many password reset attempts. Please try again later.' },
        { status: 429 }
      );
    }

    // Find user
    const user = await Database.findUserByEmail(email);
    
    // Always return success to prevent email enumeration
    // In real implementation, only send email if user exists
    if (user && user.isActive) {
      // Generate reset token
      const resetToken = `reset_${Date.now()}_${Math.random().toString(36).substr(2, 20)}`;
      
      // Store reset token (expires in 1 hour)
      await Database.storeResetToken(resetToken, user.id, 3600000);

      // In real implementation, send email here
      console.log(`Password reset token for ${email}: ${resetToken}`);
      
      // TODO: Send email with reset link
      // await sendPasswordResetEmail(user.email, resetToken);
    }

    return NextResponse.json({
      message: 'If an account with that email exists, a password reset link has been sent.'
    });

  } catch (error) {
    console.error('Forgot password error:', error);
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    );
  }
}

// POST /api/auth/reset-password
export async function resetPasswordHandler(request: NextRequest): Promise<NextResponse> {
  try {
    const { token, password } = await request.json();

    if (!token || !password) {
      return NextResponse.json(
        { error: 'Token and new password are required' },
        { status: 400 }
      );
    }

    if (password.length < 8) {
      return NextResponse.json(
        { error: 'Password must be at least 8 characters long' },
        { status: 400 }
      );
    }

    // Verify reset token
    const tokenData = await Database.getResetToken(token);
    if (!tokenData) {
      return NextResponse.json(
        { error: 'Invalid or expired reset token' },
        { status: 400 }
      );
    }

    // Find user
    const user = await Database.findUserById(tokenData.userId);
    if (!user || !user.isActive) {
      return NextResponse.json(
        { error: 'User not found or account inactive' },
        { status: 404 }
      );
    }

    // Hash new password
    const saltRounds = 12;
    const hashedPassword = await bcrypt.hash(password, saltRounds);

    // Update user password
    await Database.updateUser(user.id, { passwordHash: hashedPassword } as any);

    // Delete reset token
    await Database.deleteResetToken(token);

    return NextResponse.json({
      message: 'Password reset successfully'
    });

  } catch (error) {
    console.error('Reset password error:', error);
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    );
  }
}

// POST /api/auth/refresh
export async function refreshTokenHandler(request: NextRequest): Promise<NextResponse> {
  try {
    const { refreshToken } = await request.json();

    if (!refreshToken) {
      return NextResponse.json(
        { error: 'Refresh token is required' },
        { status: 400 }
      );
    }

    // Verify refresh token
    const decoded = TokenManager.verifyToken(refreshToken);
    
    if (decoded.type !== 'refresh') {
      return NextResponse.json(
        { error: 'Invalid refresh token' },
        { status: 401 }
      );
    }

    // Find user
    const user = await Database.findUserById(decoded.userId);
    if (!user || !user.isActive) {
      return NextResponse.json(
        { error: 'User not found or account inactive' },
        { status: 404 }
      );
    }

    // Generate new tokens
    const { accessToken, refreshToken: newRefreshToken } = TokenManager.generateTokens(user);

    return NextResponse.json({
      token: accessToken,
      refreshToken: newRefreshToken
    });

  } catch (error) {
    console.error('Refresh token error:', error);
    return NextResponse.json(
      { error: 'Invalid or expired refresh token' },
      { status: 401 }
    );
  }
}

// POST /api/auth/logout
export async function logoutHandler(request: NextRequest): Promise<NextResponse> {
  try {
    // In a real implementation, you might want to:
    // 1. Blacklist the current token
    // 2. Clear any server-side sessions
    // 3. Log the logout event

    return NextResponse.json({
      message: 'Logged out successfully'
    });

  } catch (error) {
    console.error('Logout error:', error);
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    );
  }
}

// GET /api/auth/me
export async function getCurrentUserHandler(request: NextRequest): Promise<NextResponse> {
  try {
    // Prefer middleware-injected headers when present
    let userId = request.headers.get('x-user-id');

    // Fallback: accept Authorization Bearer token
    if (!userId) {
      const authHeader = request.headers.get('authorization') || request.headers.get('Authorization');
      const bearerToken = TokenManager.extractTokenFromHeader(authHeader);
      if (bearerToken) {
        try {
          const decoded: any = TokenManager.verifyToken(bearerToken);
          userId = decoded?.userId as string | undefined;
        } catch (err) {
          // ignore, handled below
        }
      }
    }

    // Fallback: accept auth_token cookie (used by edge middleware)
    if (!userId) {
      const cookieToken = request.cookies.get('auth_token')?.value;
      if (cookieToken) {
        try {
          const decoded: any = TokenManager.verifyToken(cookieToken);
          userId = decoded?.userId as string | undefined;
        } catch (err) {
          // ignore, handled below
        }
      }
    }

    // Fallback: check for Supabase cookies (magic link authentication)
    if (!userId) {
      const supabaseAccessToken = request.cookies.get('sb-access-token')?.value;
      const supabaseRefreshToken = request.cookies.get('sb-refresh-token')?.value;
      
      if (supabaseAccessToken && supabaseRefreshToken) {
        try {
          // Create Supabase client to verify the token
          const supabase = createClient(
            process.env.NEXT_PUBLIC_SUPABASE_URL!,
            process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
            {
              global: {
                headers: {
                  Authorization: `Bearer ${supabaseAccessToken}`
                }
              }
            }
          );
          
          const { data: { user }, error } = await supabase.auth.getUser();
          if (user && !error) {
            console.log('Supabase user authenticated via cookies:', user.email);
            return NextResponse.json({
              user: {
                id: user.id,
                email: user.email,
                firstName: user.user_metadata?.name?.split(' ')[0] || 'User',
                lastName: user.user_metadata?.name?.split(' ').slice(1).join(' ') || '',
                role: user.user_metadata?.role || 'user',
                isActive: true
              }
            });
          }
        } catch (err) {
          console.error('Error checking Supabase cookies:', err);
        }
      }
    }

    if (!userId) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    // If Supabase is not configured, return user directly from token payload
    if (!SUPABASE_CONFIGURED) {
      const authHeader = request.headers.get('authorization') || request.headers.get('Authorization');
      const bearerToken = TokenManager.extractTokenFromHeader(authHeader) || request.cookies.get('auth_token')?.value || '';
      try {
        const decoded: any = TokenManager.verifyToken(bearerToken);
        return NextResponse.json({
          user: {
            id: decoded.userId,
            email: decoded.email,
            firstName: decoded.firstName || 'User',
            lastName: decoded.lastName || 'Local',
            role: decoded.role || 'user',
            isActive: decoded.isActive !== false
          }
        });
      } catch {}
    }

    const user = await Database.findUserById(userId);
    if (!user) {
      return NextResponse.json(
        { error: 'User not found' },
        { status: 404 }
      );
    }

    // Return user without sensitive data
    const { passwordHash, ...userWithoutPassword } = user;
    
    return NextResponse.json({
      user: userWithoutPassword
    });

  } catch (error) {
    console.error('Get current user error:', error);
    return NextResponse.json(
      { error: 'Internal server error' },
      { status: 500 }
    );
  }
}

