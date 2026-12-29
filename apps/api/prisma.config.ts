import { defineConfig, env } from "prisma/config";

// Prisma 7 ne lit plus .env tout seul : on le charge ici (Node 24, sans dépendance).
process.loadEnvFile();

export default defineConfig({
  schema: "prisma/schema.prisma",
  migrations: { path: "prisma/migrations", seed: "tsx prisma/seed.ts" },
  datasource: { url: env("DATABASE_URL") },
});
