-- Dados do app Luck: uma linha por conta, protegida por RLS.
create table if not exists public.luck_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  fichas jsonb not null default '[]'::jsonb,
  profile jsonb not null default '{}'::jsonb,
  settings jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.luck_data enable row level security;

create policy "luck_data_select_own" on public.luck_data
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "luck_data_insert_own" on public.luck_data
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "luck_data_update_own" on public.luck_data
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "luck_data_delete_own" on public.luck_data
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Permite o usuário excluir a própria conta pelo app.
create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;
  delete from auth.users where id = auth.uid();
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
