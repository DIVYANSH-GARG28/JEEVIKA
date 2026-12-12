import { neon } from "@neondatabase/serverless";

export type NeonQueryClient = ReturnType<typeof neon>;

/**
 * Creates a Neon Serverless PostgreSQL client for Cloudflare Workers / Node.js.
 * Requires a valid `postgres://` or `postgresql://` connection string.
 */
export function createNeonClient(databaseUrl: string | undefined): NeonQueryClient {
  if (!databaseUrl || !/^postgres(?:ql)?:\/\//i.test(databaseUrl.trim())) {
    throw new Error("NEON_DATABASE_URL_MISSING_OR_INVALID");
  }
  return neon(databaseUrl.trim());
}
