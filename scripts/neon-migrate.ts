import { readFileSync } from "node:fs";
import { createNeonClient } from "../backend/src/db/neon";

const env = readFileSync(".env", "utf8").match(/^DATABASE_URL=(.+)$/m)?.[1];
const sql = createNeonClient(env);
const raw = readFileSync("infra/neon/schema.sql", "utf8");

// Split SQL statements while preserving $$...$$ PL/pgSQL blocks
const statements: string[] = [];
let current = "";
let inDollarBlock = false;
for (const line of raw.split(/\r?\n/)) {
  const trimmed = line.trim();
  if (!trimmed || trimmed.startsWith("--")) continue;
  current += `${line}\n`;
  if (trimmed.includes("$$")) {
    const count = (trimmed.match(/\$\$/g) ?? []).length;
    if (count % 2 === 1) inDollarBlock = !inDollarBlock;
  }
  if (!inDollarBlock && trimmed.endsWith(";")) {
    statements.push(current.trim());
    current = "";
  }
}

for (const stmt of statements) {
  await sql.query(stmt);
}

const tables = await sql.query(
  "SELECT tablename FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename",
);
console.log(
  "Neon schema applied! Tables:",
  (tables as Array<{ tablename: string }>).map((t) => t.tablename),
);
