/** @type {import('next').NextConfig} */
const nextConfig = {
  // Static export: the app is fully client-side, so it is built into `out/`
  // and served by nginx (no node runtime needed).
  output: 'export',
  compiler: {
    styledComponents: true,
  },
  sassOptions: {
    includePaths: ['./src'],
  },
  // Turbopack configuration for Next.js 16
  turbopack: {
    resolveAlias: {
      crypto: 'crypto-browserify',
      stream: 'stream-browserify',
      buffer: 'buffer/',
    },
  },
};

module.exports = nextConfig;
