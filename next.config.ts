import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: "standalone",
  poweredByHeader: false,
  typedRoutes: true,
  generateBuildId: () => process.env.SITE_BUILD_ID ?? null,
};

export default nextConfig;
