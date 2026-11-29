begin;

create table public.recommendations (
  id bigint generated always as identity primary key,
  nickname text not null check (char_length(trim(nickname)) between 1 and 30),
  place text not null check (char_length(trim(place)) between 1 and 80),
  message text not null check (char_length(trim(message)) between 1 and 500),
  created_at timestamptz not null default now()
);

alter table public.recommendations enable row level security;
revoke all on public.recommendations from anon, authenticated;
grant usage on schema public to anon;
grant select on public.recommendations to anon;
grant insert (nickname, place, message) on public.recommendations to anon;
grant usage on sequence public.recommendations_id_seq to anon;

create policy "Read recommendations"
on public.recommendations for select to anon using (true);

create policy "Add recommendations"
on public.recommendations for insert to anon with check (true);

commit;
