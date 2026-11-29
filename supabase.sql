-- Supabase > SQL Editor 에 붙여넣고 Run
create table if not exists public.hw_state (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.hw_state enable row level security;

drop policy if exists "hw read"   on public.hw_state;
drop policy if exists "hw insert" on public.hw_state;
drop policy if exists "hw update" on public.hw_state;

create policy "hw read"   on public.hw_state for select to anon using (id = 'main');
create policy "hw insert" on public.hw_state for insert to anon with check (id = 'main');
create policy "hw update" on public.hw_state for update to anon using (id = 'main') with check (id = 'main');
-- delete 정책은 만들지 않아 사이트에서 행을 지울 수 없습니다.
