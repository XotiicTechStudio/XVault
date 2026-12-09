-- XVault Community: database setup for Supabase (free plan).
-- Paste ALL of this into Supabase -> SQL Editor -> New query -> Run. Safe to run again.
-- Security model:
--   * Everyone must be signed in (anonymous sign-in is fine) to read or post.
--   * Row Level Security is ON for every table: people can only write their own rows.
--   * Triggers stop spam (rate limits), bad lengths and banned users, on the server side.
--   * Only admins post announcements, change suggestion status, ban, or delete others' posts.
--   * Shared vault files are uploaded ONLY by the XVault Render server after it checks them.

-- ---------------------------------------------------------------- profiles
create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text not null unique check (username ~ '^[A-Za-z0-9_]{3,20}$'),
  role text not null default 'member' check (role in ('member', 'mod', 'admin')),
  banned boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;

create or replace function public.is_staff() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and role in ('mod', 'admin') and not banned);
$$;

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and role = 'admin' and not banned);
$$;

create or replace function public.can_post() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and not banned);
$$;

drop policy if exists "profiles readable" on public.profiles;
create policy "profiles readable" on public.profiles for select to authenticated using (true);
drop policy if exists "make own profile" on public.profiles;
create policy "make own profile" on public.profiles for insert to authenticated
  with check (id = auth.uid() and role = 'member' and banned = false);
drop policy if exists "staff manage profiles" on public.profiles;
create policy "staff manage profiles" on public.profiles for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- Members can't change their own role or ban flag (only an admin can, above).

-- ---------------------------------------------------------------- announcements
create table if not exists public.announcements (
  id bigint generated always as identity primary key,
  title text not null check (char_length(title) between 3 and 120),
  body text not null check (char_length(body) between 1 and 4000),
  pinned boolean not null default false,
  created_by uuid not null default auth.uid() references public.profiles (id),
  created_at timestamptz not null default now()
);
alter table public.announcements enable row level security;
drop policy if exists "read announcements" on public.announcements;
create policy "read announcements" on public.announcements for select to authenticated using (true);
drop policy if exists "admins post announcements" on public.announcements;
create policy "admins post announcements" on public.announcements for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- ---------------------------------------------------------------- chat
create table if not exists public.messages (
  id bigint generated always as identity primary key,
  room text not null check (room in ('general', 'help', 'showcase', 'roblox', 'code')),
  user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
  body text not null check (char_length(body) between 1 and 500),
  deleted boolean not null default false,
  created_at timestamptz not null default now()
);
create index if not exists messages_room_time on public.messages (room, created_at desc);
alter table public.messages enable row level security;
drop policy if exists "read chat" on public.messages;
create policy "read chat" on public.messages for select to authenticated using (not deleted or public.is_staff());
drop policy if exists "post chat" on public.messages;
create policy "post chat" on public.messages for insert to authenticated
  with check (user_id = auth.uid() and public.can_post() and deleted = false);
drop policy if exists "hide chat" on public.messages;
create policy "hide chat" on public.messages for update to authenticated
  using (user_id = auth.uid() or public.is_staff()) with check (user_id = auth.uid() or public.is_staff());

-- ---------------------------------------------------------------- suggestions
create table if not exists public.suggestions (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
  title text not null check (char_length(title) between 3 and 120),
  body text not null default '' check (char_length(body) <= 2000),
  status text not null default 'open' check (status in ('open', 'planned', 'done', 'declined')),
  created_at timestamptz not null default now()
);
alter table public.suggestions enable row level security;
drop policy if exists "read suggestions" on public.suggestions;
create policy "read suggestions" on public.suggestions for select to authenticated using (true);
drop policy if exists "post suggestions" on public.suggestions;
create policy "post suggestions" on public.suggestions for insert to authenticated
  with check (user_id = auth.uid() and public.can_post() and status = 'open');
drop policy if exists "staff update suggestions" on public.suggestions;
create policy "staff update suggestions" on public.suggestions for update to authenticated
  using (public.is_staff()) with check (public.is_staff());
drop policy if exists "delete own or staff suggestions" on public.suggestions;
create policy "delete own or staff suggestions" on public.suggestions for delete to authenticated
  using (user_id = auth.uid() or public.is_staff());

create table if not exists public.suggestion_votes (
  suggestion_id bigint not null references public.suggestions (id) on delete cascade,
  user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
  primary key (suggestion_id, user_id)
);
alter table public.suggestion_votes enable row level security;
drop policy if exists "read votes" on public.suggestion_votes;
create policy "read votes" on public.suggestion_votes for select to authenticated using (true);
drop policy if exists "vote" on public.suggestion_votes;
create policy "vote" on public.suggestion_votes for insert to authenticated
  with check (user_id = auth.uid() and public.can_post());
drop policy if exists "unvote" on public.suggestion_votes;
create policy "unvote" on public.suggestion_votes for delete to authenticated using (user_id = auth.uid());

create or replace view public.suggestion_list with (security_invoker = true) as
  select s.*, p.username,
    (select count(*) from public.suggestion_votes v where v.suggestion_id = s.id) as votes,
    exists (select 1 from public.suggestion_votes v where v.suggestion_id = s.id and v.user_id = auth.uid()) as voted
  from public.suggestions s join public.profiles p on p.id = s.user_id;

-- ---------------------------------------------------------------- shared vaults
create table if not exists public.shared_vaults (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles (id) on delete cascade,
  name text not null check (char_length(name) between 3 and 60),
  description text not null default '' check (char_length(description) <= 500),
  builder text not null check (builder in ('game', 'code')),
  file_path text not null unique,
  size_bytes bigint not null check (size_bytes > 0 and size_bytes <= 10485760),
  files int not null default 0,
  downloads int not null default 0,
  hidden boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.shared_vaults enable row level security;
drop policy if exists "read vaults" on public.shared_vaults;
create policy "read vaults" on public.shared_vaults for select to authenticated using (not hidden or public.is_staff());
-- No insert policy: only the Render server (service key) adds vaults, after checking the zip.
drop policy if exists "owner or staff hide vaults" on public.shared_vaults;
create policy "owner or staff hide vaults" on public.shared_vaults for update to authenticated
  using (user_id = auth.uid() or public.is_staff()) with check (user_id = auth.uid() or public.is_staff());
drop policy if exists "owner or staff delete vaults" on public.shared_vaults;
create policy "owner or staff delete vaults" on public.shared_vaults for delete to authenticated
  using (user_id = auth.uid() or public.is_staff());

create or replace function public.count_download(vault_id bigint) returns void
language sql security definer set search_path = public as $$
  update shared_vaults set downloads = downloads + 1 where id = vault_id and not hidden;
$$;
revoke all on function public.count_download(bigint) from public, anon;
grant execute on function public.count_download(bigint) to authenticated;

-- ---------------------------------------------------------------- reports
create table if not exists public.reports (
  id bigint generated always as identity primary key,
  reporter uuid not null default auth.uid() references public.profiles (id) on delete cascade,
  target_type text not null check (target_type in ('message', 'suggestion', 'vault', 'user')),
  target_id text not null check (char_length(target_id) <= 64),
  reason text not null check (char_length(reason) between 3 and 500),
  handled boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.reports enable row level security;
drop policy if exists "send reports" on public.reports;
create policy "send reports" on public.reports for insert to authenticated
  with check (reporter = auth.uid() and handled = false);
drop policy if exists "staff read reports" on public.reports;
create policy "staff read reports" on public.reports for select to authenticated using (public.is_staff());
drop policy if exists "staff handle reports" on public.reports;
create policy "staff handle reports" on public.reports for update to authenticated
  using (public.is_staff()) with check (public.is_staff());

-- ---------------------------------------------------------------- anti-spam (server side)
create or replace function public.rate_limit() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  n int;
begin
  if TG_TABLE_NAME = 'messages' then
    select count(*) into n from messages where user_id = auth.uid() and created_at > now() - interval '15 seconds';
    if n >= 5 then raise exception 'Slow down: max 5 messages every 15 seconds.'; end if;
    select count(*) into n from messages where user_id = auth.uid() and body = NEW.body and created_at > now() - interval '2 minutes';
    if n >= 1 then raise exception 'You just sent that.'; end if;
  elsif TG_TABLE_NAME = 'suggestions' then
    select count(*) into n from suggestions where user_id = auth.uid() and created_at > now() - interval '1 hour';
    if n >= 5 then raise exception 'Max 5 suggestions an hour.'; end if;
  elsif TG_TABLE_NAME = 'reports' then
    select count(*) into n from reports where reporter = auth.uid() and created_at > now() - interval '1 hour';
    if n >= 10 then raise exception 'Max 10 reports an hour.'; end if;
  end if;
  return NEW;
end;
$$;

drop trigger if exists messages_rate on public.messages;
create trigger messages_rate before insert on public.messages for each row execute function public.rate_limit();
drop trigger if exists suggestions_rate on public.suggestions;
create trigger suggestions_rate before insert on public.suggestions for each row execute function public.rate_limit();
drop trigger if exists reports_rate on public.reports;
create trigger reports_rate before insert on public.reports for each row execute function public.rate_limit();

-- Members can only hide their own message (set deleted = true), never edit what it says.
create or replace function public.guard_message_update() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if NEW.body <> OLD.body or NEW.user_id <> OLD.user_id or NEW.room <> OLD.room then
    raise exception 'Messages can''t be edited.';
  end if;
  return NEW;
end;
$$;
drop trigger if exists messages_guard on public.messages;
create trigger messages_guard before update on public.messages for each row execute function public.guard_message_update();

-- Owners can only hide their own vault, not change its file or counts.
create or replace function public.guard_vault_update() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_staff() and (NEW.file_path <> OLD.file_path or NEW.downloads <> OLD.downloads or NEW.user_id <> OLD.user_id or NEW.size_bytes <> OLD.size_bytes) then
    raise exception 'Only the name, description and hidden flag can change.';
  end if;
  return NEW;
end;
$$;
drop trigger if exists vaults_guard on public.shared_vaults;
create trigger vaults_guard before update on public.shared_vaults for each row execute function public.guard_vault_update();

-- ---------------------------------------------------------------- views with usernames
create or replace view public.chat with (security_invoker = true) as
  select m.id, m.room, m.body, m.created_at, m.user_id, p.username, p.role
  from public.messages m join public.profiles p on p.id = m.user_id
  where not m.deleted;

create or replace view public.vault_list with (security_invoker = true) as
  select v.*, p.username from public.shared_vaults v join public.profiles p on p.id = v.user_id where not v.hidden;

-- ---------------------------------------------------------------- live updates
do $$ begin
  alter publication supabase_realtime add table public.messages;
exception when duplicate_object then null; end $$;
do $$ begin
  alter publication supabase_realtime add table public.announcements;
exception when duplicate_object then null; end $$;

-- ---------------------------------------------------------------- storage (vault zips)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('vaults', 'vaults', true, 10485760, array['application/zip'])
on conflict (id) do update set public = true, file_size_limit = 10485760, allowed_mime_types = array['application/zip'];
-- No storage insert policy for users: only the Render server (service key) uploads, after checking the zip.

-- ---------------------------------------------------------------- make yourself admin
-- After you sign in to Community in XVault once and pick a username, run (with YOUR username):
--   update public.profiles set role = 'admin' where username = 'YourName';
