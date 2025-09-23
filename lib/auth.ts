import GoogleProvider from 'next-auth/providers/google'

// Extend the built-in session types
declare module "next-auth" {
  interface Session {
    accessToken?: string
    provider?: string
    user: {
      id?: string
      name?: string | null
      email?: string | null
      image?: string | null
    }
  }
}

declare module "next-auth/jwt" {
  interface JWT {
    accessToken?: string
    provider?: string
  }
}

export const authOptions = {
  providers: [
    GoogleProvider({
      clientId: process.env.GOOGLE_CLIENT_ID!,
      clientSecret: process.env.GOOGLE_CLIENT_SECRET!,
    }),
  ],
  secret: process.env.NEXTAUTH_SECRET,
  session: {
    strategy: 'jwt' as const,
  },
  callbacks: {
    async jwt({ token, user, account }) {
      // Persist the OAuth access_token to the token right after signin
      if (account && user) {
        token.accessToken = account.access_token
        token.provider = account.provider
      }
      return token
    },
    async session({ session, token }) {
      // Send properties to the client
      session.accessToken = token.accessToken
      session.provider = token.provider
      return session
    },
    async signIn({ user, account, profile }) {
      // Allow sign in if user has email
      if (user.email) {
        return true
      }
      return false
    },
    async redirect({ url, baseUrl }) {
      // Redirect to dashboard after successful sign in
      if (url.startsWith('/dashboard')) return url
      if (url.startsWith(baseUrl)) return url
      return `${baseUrl}/dashboard`
    },
  },
  pages: {
    signIn: '/',
    error: '/',
  },
  debug: process.env.NODE_ENV === 'development',
}

// Secure admin check function
export async function isUserAdmin(email: string): Promise<boolean> {
  // Define admin emails in environment variables for security
  const adminEmails = process.env.ADMIN_EMAILS?.split(',') || ['anlouis4@gmail.com']
  
  // Normalize email for comparison
  const normalizedEmail = email.toLowerCase().trim()
  
  // Check if email is in admin list
  return adminEmails.some(adminEmail => 
    adminEmail.toLowerCase().trim() === normalizedEmail
  )
}
