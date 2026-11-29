-- The Friday Night Game: run this once in Supabase (SQL Editor > New query > paste > Run).

-- 1. One table holds every game and every player's answers.
create table if not exists public.docs (
  path text primary key,
  parent text not null,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create index if not exists docs_parent_idx on public.docs (parent);

-- 2. Anyone with the website can play (it's a family game, there are no logins).
alter table public.docs enable row level security;
drop policy if exists "play read" on public.docs;
drop policy if exists "play insert" on public.docs;
drop policy if exists "play update" on public.docs;
drop policy if exists "play delete" on public.docs;
create policy "play read" on public.docs for select using (true);
create policy "play insert" on public.docs for insert with check (true);
create policy "play update" on public.docs for update using (true) with check (true);
create policy "play delete" on public.docs for delete using (true);

-- 3. A public folder for Dad's reveal videos (45 MB each at most).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('videos', 'videos', true, 47185920, array['video/mp4','video/quicktime','video/webm','video/3gpp','video/x-m4v'])
on conflict (id) do update set public = true, file_size_limit = 47185920;
drop policy if exists "videos read" on storage.objects;
drop policy if exists "videos upload" on storage.objects;
create policy "videos read" on storage.objects for select using (bucket_id = 'videos');
create policy "videos upload" on storage.objects for insert with check (bucket_id = 'videos');

-- 4. A demo game anyone can try with the code DEMO.
insert into public.docs (path, parent, data) values ('games/DEMO', 'games', '{"code":"DEMO","title":"Demo night","subject":"Sam","host":"Dad","guesses":1,"n":6,"status":"open","hostId":"demo","createdAt":1795973500000,"qs":{"0":{"q":"Name 5 Christmas films","a":["Home Alone","Elf","Love Actually","The Grinch","Miracle on 34th Street"],"ai":["Home Alone","Elf","The Grinch","Love Actually","The Polar Express"],"v":null},"1":{"q":"Name 5 things people buy in the Black Friday sales","a":["TV","Laptop","Phone","Air fryer","Headphones"],"ai":["TV","Laptop","Phone","Headphones","Air fryer"],"v":null},"2":{"q":"Name 5 Arsenal players","a":["Bukayo Saka","Declan Rice","Martin Odegaard","William Saliba","Kai Havertz"],"ai":["Bukayo Saka","Martin Odegaard","Declan Rice","William Saliba","Gabriel Martinelli"],"v":null},"3":{"q":"Name 5 words beginning with SNOW","a":["Snowman","Snowball","Snowflake","Snowboard","Snowdrop"],"ai":["Snowman","Snowball","Snowflake","Snowboard","Snowstorm"],"v":null},"4":{"q":"Name 5 UK supermarkets","a":["Tesco","Sainsbury''s","Asda","Aldi","Waitrose"],"ai":["Tesco","Sainsbury''s","Asda","Aldi","Lidl"],"v":null},"5":{"q":"Name 5 things you find in a Christmas cracker","a":["Paper hat","Joke","Toy","Snap","Fortune fish"],"ai":["Paper hat","Joke","Toy","Snap","Fortune fish"],"v":null}}}')
on conflict (path) do nothing;
