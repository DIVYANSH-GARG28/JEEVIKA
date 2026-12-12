import { handle } from "hono/vercel";
import { createApp } from "../apps/api/app";

const env = (globalThis as { process?: { env?: Record<string, string> } })
  .process?.env;

const app = createApp({
  speechEnabled: env?.SARVAM_SPEECH_ENABLED === "true",
  speechKey: env?.SARVAM_API_KEY,
});

export const GET = handle(app);
export const POST = handle(app);
export const PUT = handle(app);
export const PATCH = handle(app);
export const DELETE = handle(app);
export const OPTIONS = handle(app);
