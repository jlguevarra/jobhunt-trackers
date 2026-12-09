create table public.jobs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  company text not null,
  role text not null,
  status text not null default 'Wishlist'
    check (status in ('Wishlist','Applied','Interview','Offer','Rejected')),
  applied_on date,
  link text,
  notes text,
  created_at timestamptz not null default now()
);

alter table public.jobs enable row level security;

create policy "Users manage only their own jobs" on public.jobs
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.jobs to authenticated;
