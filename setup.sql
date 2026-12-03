-- Paste this whole file into Supabase > SQL Editor > New query, then click "Run".
-- It creates the table that stores everyone's scores.

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(trim(name)) between 1 and 40),
  pushups int not null check (pushups between 1 and 2000),
  day date not null,
  created_at timestamptz not null default now()
);

create index if not exists scores_day_idx on public.scores (day);

-- Security: anyone with the link can READ scores and ADD a score for today.
-- Nobody can edit or delete scores from the website (only you, from the Supabase dashboard).
alter table public.scores enable row level security;

drop policy if exists "anyone can read scores" on public.scores;
create policy "anyone can read scores"
  on public.scores for select
  to anon
  using (true);

drop policy if exists "anyone can add todays score" on public.scores;
create policy "anyone can add todays score"
  on public.scores for insert
  to anon
  with check (
    day between (now() at time zone 'America/New_York')::date - 1
            and (now() at time zone 'America/New_York')::date + 1
  );

grant select, insert on public.scores to anon;
