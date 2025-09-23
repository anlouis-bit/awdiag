import { NextResponse, type NextRequest } from "next/server";

// Toggle auth middleware with an env var to avoid breaking flows unintentionally
const ENABLE_AUTH = process.env.ENABLE_AUTH_MIDDLEWARE === "true";

export function middleware(request: NextRequest) {
  if (!ENABLE_AUTH) return NextResponse.next();

  const { pathname } = request.nextUrl;

  // Public paths that should not require auth
  const publicPaths = [
    "/",
    "/pricing",
    "/support",
    "/support/faq",
    "/support/guide",
    "/auth/login",
    "/auth/register",
    "/auth/forgot-password",
    "/auth/callback",
    "/api/auth", // allow NextAuth endpoints (providers, callback, etc.)
    "/api/auth/login",
    "/api/auth/register",
    "/api/auth/forgot-password",
    "/api/auth/reset-password",
    "/api/auth/refresh",
    "/api/auth/logout",
  ];

  const isPublic = publicPaths.some((p) => pathname.startsWith(p));
  if (isPublic) return NextResponse.next();

  const token = request.cookies.get("auth_token")?.value;
  if (!token) {
    const url = request.nextUrl.clone();
    url.pathname = "/auth/login";
    url.searchParams.set("redirect", pathname);
    return NextResponse.redirect(url);
  }

  return NextResponse.next();
}

export const config = {
  matcher: [
    // Run middleware for all app routes except static assets and common public files
    "/((?!_next/static|_next/image|favicon.ico|.*\\.(?:svg|png|jpg|jpeg|gif|webp)$).*)",
  ],
};

