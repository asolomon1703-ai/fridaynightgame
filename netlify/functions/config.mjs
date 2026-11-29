// Hands the page the public Supabase address and public (anon) key, and whether AI is set up.
export default async () => Response.json({
  url: process.env.SUPABASE_URL || '',
  key: process.env.SUPABASE_ANON_KEY || '',
  ai: !!process.env.GEMINI_API_KEY
}, { headers: { 'Cache-Control': 'no-store' } });
export const config = { path: '/api/config' };
