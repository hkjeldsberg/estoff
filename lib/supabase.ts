import { createClient } from "@supabase/supabase-js";

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL;
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;

// Don't throw at module scope: this file is imported by every route, and
// Next.js evaluates route modules (to read `export const dynamic`, etc.)
// during `next build` even for pages that render dynamically. Throwing here
// would fail the build before Supabase credentials are ever needed.
// Missing credentials instead surface as a fetch error the first time a
// query actually runs (see lib/queries.ts).
export const supabaseConfigured = Boolean(supabaseUrl && supabaseAnonKey);

// The estoff tables live in a custom "estoff" Postgres schema, not "public",
// so the client must be pointed at it explicitly. Also remember to add
// "estoff" under Project Settings -> API -> Exposed schemas in Supabase.
export const supabase = createClient(
  supabaseUrl || "https://placeholder.supabase.co",
  supabaseAnonKey || "placeholder-anon-key",
  { db: { schema: "estoff" } }
);
