create table public.picks (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  item_id text not null,
  data jsonb not null,
  primary key (user_id, item_id)
);
alter table public.picks enable row level security;
create policy "Own picks only" on public.picks for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
grant select, insert, update, delete on public.picks to authenticated;
