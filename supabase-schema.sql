create table if not exists public.orders (
  id text primary key,
  created_at timestamptz not null default now(),
  customer_name text not null,
  phone text not null,
  address text,
  note text,
  payment text,
  items jsonb not null default '[]'::jsonb,
  subtotal numeric not null default 0,
  discount numeric not null default 0,
  coupon text,
  total numeric not null default 0,
  status text not null default 'Hazırlanıyor',
  manager_rating integer check (manager_rating between 1 and 5),
  manager_note text,
  customer_rating integer check (customer_rating between 1 and 5),
  customer_review text
);

create table if not exists public.admin_devices (
  phone text not null,
  device_id text primary key,
  active boolean not null default true,
  updated_at timestamptz not null default now()
);

create table if not exists public.customers (
  phone text primary key,
  name text not null,
  address text not null,
  updated_at timestamptz not null default now()
);

alter table public.orders enable row level security;
alter table public.admin_devices enable row level security;
alter table public.customers enable row level security;

drop policy if exists "orders_public_insert" on public.orders;
create policy "orders_public_insert" on public.orders for insert to anon with check (true);
drop policy if exists "orders_public_select" on public.orders;
create policy "orders_public_select" on public.orders for select to anon using (true);
drop policy if exists "orders_public_update" on public.orders;
create policy "orders_public_update" on public.orders for update to anon using (true) with check (true);

drop policy if exists "admin_devices_public_insert" on public.admin_devices;
create policy "admin_devices_public_insert" on public.admin_devices for insert to anon with check (true);
drop policy if exists "admin_devices_public_select" on public.admin_devices;
create policy "admin_devices_public_select" on public.admin_devices for select to anon using (true);
drop policy if exists "admin_devices_public_update" on public.admin_devices;
create policy "admin_devices_public_update" on public.admin_devices for update to anon using (true) with check (true);

drop policy if exists "customers_public_insert" on public.customers;
create policy "customers_public_insert" on public.customers for insert to anon with check (true);
drop policy if exists "customers_public_select" on public.customers;
create policy "customers_public_select" on public.customers for select to anon using (true);
drop policy if exists "customers_public_update" on public.customers;
create policy "customers_public_update" on public.customers for update to anon using (true) with check (true);

do $$ begin
  alter publication supabase_realtime add table public.orders;
exception when duplicate_object then null;
end $$;
