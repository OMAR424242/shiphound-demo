import { createClient } from '@supabase/supabase-js';

// Server-only route handler: the service-role key is read from the environment.
export async function GET() {
  const admin = createClient(
    process.env.SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY!,
  );
  const { count } = await admin.from('page_views').select('*', { count: 'exact', head: true });
  return Response.json({ views: count });
}
