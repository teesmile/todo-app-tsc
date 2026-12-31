-- One row for the keep-awake job to read. Calling public.ping() every 3 days
-- wasn't enough: it ran on 10, 13 and 16 November 2026, and Supabase still
-- paused the project on the 17th for being inactive.
--
-- Anyone holding the public key can read the row, and nobody can change it.

create table public.heartbeat (
  id smallint primary key default 1 check (id = 1)
);

insert into public.heartbeat default values;

alter table public.heartbeat enable row level security;
revoke all on public.heartbeat from public, anon, authenticated;
grant select on public.heartbeat to anon;

create policy "Heartbeat: read" on public.heartbeat for select to anon
  using (true);
