/** @type {import('next').NextConfig} */
const nextConfig = {
  // Disable webpack caching in development to prevent corruption
  webpack: (config, { dev, isServer }) => {
    if (dev) {
      // Disable webpack caching in development
      config.cache = false;
      
      // Disable persistent caching
      config.optimization = {
        ...config.optimization,
        moduleIds: 'named',
        chunkIds: 'named'
      };
      
      // Disable file system caching
      config.infrastructureLogging = {
        level: 'warn'
      };
    }
    
    return config;
  },
  
  // Experimental features for better stability
  experimental: {
    // Disable some experimental features that can cause issues
    serverComponentsExternalPackages: [],
    // Enable more stable bundling
    optimizePackageImports: ['lucide-react']
  },
  
  // Disable image optimization warnings
  images: {
    unoptimized: true
  },
  
  // Development-specific settings
  ...(process.env.NODE_ENV === 'development' && {
    // Disable some development features that can cause instability
    swcMinify: false,
    // Use more stable development server
    devIndicators: {
      buildActivity: false
    }
  })
};

module.exports = nextConfig;
