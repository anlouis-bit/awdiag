/** @type {import('next').NextConfig} */
const nextConfig = {
  experimental: {
    serverActions: { allowedOrigins: ['*'] }
  },
  images: {
    formats: ['image/avif', 'image/webp']
  },
  async redirects() {
    return [
      {
        source: '/write',
        destination: '/app/autowriter',
        permanent: false // keep false so browser caches less aggressively
      }
    ];
  }
};

export default nextConfig;
