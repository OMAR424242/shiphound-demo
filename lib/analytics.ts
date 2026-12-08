import { createClient } from '@supabase/supabase-js';

const SERVICE_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoic2VydmljZV9yb2xlIiwiaXNzIjoic3VwYWJhc2UtZGVtbyJ9.ZGVtby1zaWduYXR1cmUtbm90LXJlYWw';

export const analytics = createClient('https://example.supabase.co', SERVICE_KEY);
