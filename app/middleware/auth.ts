// Authentication Middleware for AutoWriter
// app/middleware/auth.ts

import { NextRequest, NextResponse } from 'next/server';
import jwt, { type SignOptions, type Secret } from 'jsonwebtoken';

// Types
export interface User {
  id: string;
  email: string;
  firstName: string;
  lastName: string;
  role: 'user' | 'admin' | 'super_admin';
  isActive: boolean;
  createdAt: Date;
  lastLogin?: Date;
}

export interface AuthenticatedRequest extends NextRequest {
  user?: User;
}

// JWT Configuration
const JWT_SECRET: Secret = process.env.JWT_SECRET || 'your-super-secret-jwt-key-change-in-production';
const JWT_EXPIRES_IN: SignOptions['expiresIn'] = (process.env.JWT_EXPIRES_IN as SignOptions['expiresIn']) || '7d';
const JWT_REFRESH_EXPIRES_IN: SignOptions['expiresIn'] = (process.env.JWT_REFRESH_EXPIRES_IN as SignOptions['expiresIn']) || '30d';

// Role hierarchy for permission checking
const ROLE_HIERARCHY: Record<Role, number> = {
  user: 0,
  admin: 1,
  super_admin: 2
};

// Permission definitions
export const PERMISSIONS: Record<string, Role[]> = {
  // User permissions
  'view_own_content': ['user', 'admin', 'super_admin'],
  'create_content': ['user', 'admin', 'super_admin'],
  'edit_own_content': ['user', 'admin', 'super_admin'],
  'delete_own_content': ['user', 'admin', 'super_admin'],
  
  // Admin permissions
  'view_all_users': ['admin', 'super_admin'],
  'edit_user_content': ['admin', 'super_admin'],
  'view_analytics': ['admin', 'super_admin'],
  'manage_templates': ['admin', 'super_admin'],
  
  // Super admin permissions
  'manage_users': ['super_admin'],
  'system_settings': ['super_admin'],
  'view_system_logs': ['super_admin'],
  'manage_billing': ['super_admin']
};

export type Permission = keyof typeof PERMISSIONS;
export type Role = 'user' | 'admin' | 'super_admin';

// JWT Token utilities
export class TokenManager {
  static generateTokens(user: User) {
    const payload = {
      userId: user.id,
      email: user.email,
      firstName: user.firstName,
      lastName: user.lastName,
      role: user.role,
      isActive: user.isActive
    } as const;

    const accessToken = jwt.sign(
      payload,
      JWT_SECRET,
      {
        expiresIn: JWT_EXPIRES_IN,
        issuer: 'autowriter',
        audience: 'autowriter-users'
      } as SignOptions
    );

    const refreshToken = jwt.sign(
      { userId: user.id, type: 'refresh' },
      JWT_SECRET,
      {
        expiresIn: JWT_REFRESH_EXPIRES_IN,
        issuer: 'autowriter',
        audience: 'autowriter-users'
      } as SignOptions
    );

    return { accessToken, refreshToken };
  }

  static verifyToken(token: string): any {
    try {
      return jwt.verify(token, JWT_SECRET, {
        issuer: 'autowriter',
        audience: 'autowriter-users'
      });
    } catch (error) {
      throw new Error('Invalid or expired token');
    }
  }

  static extractTokenFromHeader(authHeader: string | null): string | null {
    if (!authHeader) return null;
    
    const parts = authHeader.split(' ');
    if (parts.length !== 2 || parts[0] !== 'Bearer') {
      return null;
    }
    
    return parts[1];
  }
}

// Permission checking utilities
export class PermissionManager {
  static hasPermission(userRole: Role, permission: Permission): boolean {
    const allowedRoles = PERMISSIONS[permission];
    return allowedRoles.includes(userRole);
  }

  static hasRole(userRole: Role, requiredRole: Role): boolean {
    return ROLE_HIERARCHY[userRole] >= ROLE_HIERARCHY[requiredRole];
  }

  static canAccessResource(userRole: Role, resourceOwnerId: string, userId: string): boolean {
    // Users can access their own resources
    if (resourceOwnerId === userId) return true;
    
    // Admins and super admins can access any resource
    return this.hasRole(userRole, 'admin');
  }
}

// Main authentication middleware
export async function authMiddleware(request: NextRequest): Promise<NextResponse | null> {
  const { pathname } = request.nextUrl;

  // Public routes that don't require authentication
  const publicRoutes = [
    '/auth/login',
    '/auth/register',
    '/auth/forgot-password',
    '/auth/reset-password',
    '/api/auth/login',
    '/api/auth/register',
    '/api/auth/forgot-password',
    '/api/auth/reset-password',
    '/api/health',
    '/',
    '/pricing',
    '/features',
    '/support',
    '/terms',
    '/privacy'
  ];

  // Check if route is public
  const isPublicRoute = publicRoutes.some(route => 
    pathname === route || pathname.startsWith(route + '/')
  );

  if (isPublicRoute) return null;

  // Extract token from Authorization header
  const authHeader = request.headers.get('Authorization');
  const token = TokenManager.extractTokenFromHeader(authHeader);

  if (!token) {
    // Redirect to login for protected routes
    const loginUrl = new URL('/auth/login', request.url);
    loginUrl.searchParams.set('redirect', pathname);
    return NextResponse.redirect(loginUrl);
  }

  try {
    // Verify token
    const decoded = TokenManager.verifyToken(token);
    
    // Check if user is active
    if (!decoded.isActive) {
      const loginUrl = new URL('/auth/login', request.url);
      loginUrl.searchParams.set('error', 'account_suspended');
      return NextResponse.redirect(loginUrl);
    }

    // Add user info to request headers for API routes
    const requestHeaders = new Headers(request.headers);
    requestHeaders.set('x-user-id', decoded.userId);
    requestHeaders.set('x-user-email', decoded.email);
    requestHeaders.set('x-user-role', decoded.role);

    return NextResponse.next({
      request: {
        headers: requestHeaders,
      },
    });

  } catch (error) {
    // Invalid token - redirect to login
    const loginUrl = new URL('/auth/login', request.url);
    loginUrl.searchParams.set('error', 'session_expired');
    return NextResponse.redirect(loginUrl);
  }
}

// Role-based route protection
export function requireRole(requiredRole: Role) {
  return async function(request: NextRequest): Promise<NextResponse | null> {
    const userRole = request.headers.get('x-user-role') as Role;
    
    if (!userRole || !PermissionManager.hasRole(userRole, requiredRole)) {
      return new NextResponse(
        JSON.stringify({ error: 'Insufficient permissions' }),
        { 
          status: 403,
          headers: { 'Content-Type': 'application/json' }
        }
      );
    }

    return null; // Continue to the route
  };
}

// Permission-based route protection
export function requirePermission(permission: Permission) {
  return async function(request: NextRequest): Promise<NextResponse | null> {
    const userRole = request.headers.get('x-user-role') as Role;
    
    if (!userRole || !PermissionManager.hasPermission(userRole, permission)) {
      return new NextResponse(
        JSON.stringify({ error: 'Permission denied' }),
        { 
          status: 403,
          headers: { 'Content-Type': 'application/json' }
        }
      );
    }

    return null; // Continue to the route
  };
}

// Admin route protection
type RoleGuard = (request: NextRequest) => Promise<NextResponse | null>;
export const requireAdmin: RoleGuard = requireRole('admin');
export const requireSuperAdmin: RoleGuard = requireRole('super_admin');

// Utility function to get user from request headers (for API routes)
export function getUserFromRequest(request: NextRequest): Partial<User> | null {
  const userId = request.headers.get('x-user-id');
  const email = request.headers.get('x-user-email');
  const role = request.headers.get('x-user-role') as Role;

  if (!userId || !email || !role) {
    return null;
  }

  return {
    id: userId,
    email,
    role
  };
}

// Rate limiting for auth endpoints
export class RateLimiter {
  private static attempts = new Map<string, { count: number; resetTime: number }>();

  static isRateLimited(identifier: string, maxAttempts: number = 5, windowMs: number = 15 * 60 * 1000): boolean {
    const now = Date.now();
    const userAttempts = this.attempts.get(identifier);

    if (!userAttempts || now > userAttempts.resetTime) {
      // Reset or initialize
      this.attempts.set(identifier, { count: 1, resetTime: now + windowMs });
      return false;
    }

    if (userAttempts.count >= maxAttempts) {
      return true; // Rate limited
    }

    // Increment attempts
    userAttempts.count++;
    return false;
  }

  static getRemainingTime(identifier: string): number {
    const userAttempts = this.attempts.get(identifier);
    if (!userAttempts) return 0;
    
    return Math.max(0, userAttempts.resetTime - Date.now());
  }
}

export default authMiddleware;

