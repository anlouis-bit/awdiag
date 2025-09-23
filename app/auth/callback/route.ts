import { NextRequest, NextResponse } from 'next/server'

export async function GET(request: NextRequest) {
  const { searchParams } = new URL(request.url)
  const code = searchParams.get('code')
  const redirect = searchParams.get('redirect') || '/dashboard'

  console.log('Magic link callback - Code present:', !!code)
  console.log('Full URL:', request.url)

  // For Supabase magic links, we need to handle this on the client side
  // because tokens come in the URL fragment, not as query parameters
  const html = `
    <!DOCTYPE html>
    <html>
    <head>
      <title>Processing Magic Link...</title>
      <style>
        body { 
          font-family: system-ui, -apple-system, sans-serif; 
          display: flex; 
          align-items: center; 
          justify-content: center; 
          min-height: 100vh; 
          margin: 0; 
          background: #f9fafb;
        }
        .container { 
          text-align: center; 
          padding: 2rem; 
          background: white; 
          border-radius: 8px; 
          box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }
        .spinner {
          border: 3px solid #f3f4f6;
          border-top: 3px solid #3b82f6;
          border-radius: 50%;
          width: 24px;
          height: 24px;
          animation: spin 1s linear infinite;
          margin: 0 auto 1rem;
        }
        @keyframes spin {
          0% { transform: rotate(0deg); }
          100% { transform: rotate(360deg); }
        }
      </style>
    </head>
    <body>
      <div class="container">
        <div class="spinner"></div>
        <h2>Processing your magic link...</h2>
        <p>Please wait while we sign you in.</p>
      </div>
      
      <script>
        // Extract tokens from URL fragment (Supabase magic link format)
        const hash = window.location.hash.substring(1);
        const params = new URLSearchParams(hash);
        
        const accessToken = params.get('access_token');
        const refreshToken = params.get('refresh_token');
        const expiresAt = params.get('expires_at');
        const tokenType = params.get('token_type');
        
        console.log('Extracted tokens:', { accessToken: !!accessToken, refreshToken: !!refreshToken });
        
        if (accessToken && refreshToken) {
          // Store tokens in localStorage for the app to use
          localStorage.setItem('auth_token', accessToken);
          localStorage.setItem('user_info', JSON.stringify({
            access_token: accessToken,
            refresh_token: refreshToken,
            expires_at: expiresAt ? parseInt(expiresAt) * 1000 : null,
            token_type: tokenType || 'bearer'
          }));
          
          // Set cookies for server-side access
          document.cookie = \`sb-access-token=\${accessToken}; path=/; max-age=3600; SameSite=Lax\`;
          document.cookie = \`sb-refresh-token=\${refreshToken}; path=/; max-age=2592000; SameSite=Lax\`;
          
          console.log('Tokens stored, redirecting to:', '${redirect}');
          
          // Redirect to dashboard
          window.location.href = '${redirect}';
        } else {
          console.error('No tokens found in URL fragment');
          // No tokens found, redirect to login with error
          window.location.href = '/?error=magic_link_failed&details=no_tokens';
        }
      </script>
    </body>
    </html>
  `;

  return new NextResponse(html, {
    headers: {
      'Content-Type': 'text/html',
    },
  });
}

