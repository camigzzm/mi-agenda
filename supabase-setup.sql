-- Mi Agenda 2027 · Pega todo esto en Supabase → SQL Editor → New query → Run

create table if not exists public.docs (
  user_id    uuid   not null default auth.uid() references auth.users(id) on delete cascade,
  key        text   not null,
  kind       text   not null default 'data' check (kind in ('data','ink','ph')),
  v          jsonb  not null default '{}'::jsonb,
  t          bigint not null default 0,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);
create index if not exists docs_user_kind_t on public.docs (user_id, kind, t);

-- Seguridad: cada quien solo ve y cambia lo suyo
alter table public.docs enable row level security;
drop policy if exists "leer lo mío" on public.docs;
drop policy if exists "crear lo mío" on public.docs;
drop policy if exists "editar lo mío" on public.docs;
drop policy if exists "borrar lo mío" on public.docs;
create policy "leer lo mío"   on public.docs for select to authenticated using (auth.uid() = user_id);
create policy "crear lo mío"  on public.docs for insert to authenticated with check (auth.uid() = user_id);
create policy "editar lo mío" on public.docs for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "borrar lo mío" on public.docs for delete to authenticated using (auth.uid() = user_id);

-- Sincronización en vivo entre dispositivos
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; end $$;
