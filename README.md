# The Friday Night Game

A family game show: each week one person gives five ranked answers to six news questions, everyone else guesses one answer per question, and the board reveals the answers from 1 to 5.

Runs free on Netlify (hosting + AI function), Supabase (games, scores, videos) and Google Gemini (AI).

## Setup (once)
1. Supabase: SQL Editor > New query > paste `supabase-setup.sql` > Run.
2. Netlify: Add new project > Import from GitHub > this repo > Deploy.
3. Netlify > Project configuration > Environment variables, add:
   - `SUPABASE_URL` (Supabase > Project Settings > API > Project URL)
   - `SUPABASE_ANON_KEY` (same page, the anon / publishable key)
   - `GEMINI_API_KEY` (aistudio.google.com > Get API key)
4. Netlify > Deploys > Trigger deploy.
5. Netlify > Domain management > change the site name to `fridaynightgame`.
