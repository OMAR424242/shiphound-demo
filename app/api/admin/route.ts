import { createClient } from '@supabase/supabase-js';

// Server-only route handler: the service-role key never reaches the browser.
export async function GET() {
  const admin = createClient(
    process.env.SUPABASE_URL!,
    process.env.SUPABASE_SERVICE_ROLE_KEY!,
  );
  const { data } = await admin.from('todos').select('id, title');
  return Response.json(data);
}
