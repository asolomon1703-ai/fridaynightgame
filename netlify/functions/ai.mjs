// Calls Google Gemini with the key kept secret on Netlify. Free tier is plenty for a family game.
export default async (req) => {
  if (req.method !== 'POST') return new Response('POST only', { status: 405 });
  const key = process.env.GEMINI_API_KEY;
  if (!key) return Response.json({ error: 'AI is not set up yet (GEMINI_API_KEY missing).' }, { status: 503 });
  let prompt = '';
  try { ({ prompt } = await req.json()); } catch (e) {}
  if (typeof prompt !== 'string' || !prompt || prompt.length > 12000) return Response.json({ error: 'Bad request' }, { status: 400 });
  const model = process.env.GEMINI_MODEL || 'gemini-flash-latest';
  const r = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(model)}:generateContent`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'x-goog-api-key': key },
    body: JSON.stringify({ contents: [{ role: 'user', parts: [{ text: prompt }] }], generationConfig: { responseMimeType: 'application/json', temperature: 0.7 } })
  });
  const j = await r.json().catch(() => ({}));
  if (!r.ok) return Response.json({ error: (j.error && j.error.message) || 'AI error' }, { status: r.status === 429 ? 429 : 502 });
  const text = ((j.candidates && j.candidates[0] && j.candidates[0].content && j.candidates[0].content.parts) || []).map(p => p.text || '').join('');
  return Response.json({ text });
};
export const config = { path: '/api/ai' };
