-- Belazzoug Education & Services: initial PostgreSQL/Supabase schema
create extension if not exists pgcrypto;

create type public.staff_role as enum ('admin','employee','teacher');
create type public.request_status as enum ('new','under_review','waiting_customer','in_progress','completed','rejected','cancelled');

create table public.services (
 id uuid primary key default gen_random_uuid(),
 slug text unique not null,
 category text not null,
 title jsonb not null,
 description jsonb not null default '{}'::jsonb,
 active boolean not null default true,
 price_from numeric(12,2),
 currency text not null default 'DZD',
 created_at timestamptz not null default now()
);

create table public.customers (
 id uuid primary key default gen_random_uuid(),
 full_name text not null,
 phone text not null,
 email text,
 preferred_language text not null default 'ar',
 consent_at timestamptz,
 created_at timestamptz not null default now()
);

create table public.staff_profiles (
 user_id uuid primary key references auth.users(id) on delete cascade,
 full_name text not null,
 role public.staff_role not null default 'employee',
 active boolean not null default true,
 created_at timestamptz not null default now()
);

create table public.service_requests (
 id uuid primary key default gen_random_uuid(),
 reference_code text unique not null,
 customer_id uuid not null references public.customers(id),
 service_id uuid not null references public.services(id),
 destination_country text,
 details text,
 status public.request_status not null default 'new',
 assigned_to uuid references public.staff_profiles(user_id),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);

create table public.request_documents (
 id uuid primary key default gen_random_uuid(),
 request_id uuid not null references public.service_requests(id) on delete cascade,
 storage_path text not null,
 original_filename text not null,
 mime_type text not null,
 file_size bigint not null check (file_size > 0 and file_size <= 10485760),
 uploaded_by uuid references auth.users(id),
 created_at timestamptz not null default now()
);

create table public.request_updates (
 id uuid primary key default gen_random_uuid(),
 request_id uuid not null references public.service_requests(id) on delete cascade,
 status public.request_status not null,
 public_note text,
 internal_note text,
 created_by uuid references public.staff_profiles(user_id),
 created_at timestamptz not null default now()
);

create table public.courses (
 id uuid primary key default gen_random_uuid(),
 service_id uuid references public.services(id),
 title text not null,
 language text,
 level text,
 delivery_mode text not null default 'online',
 start_date date,
 active boolean not null default true
);

create table public.groups (
 id uuid primary key default gen_random_uuid(),
 course_id uuid not null references public.courses(id),
 group_name text not null,
 teacher_id uuid references public.staff_profiles(user_id),
 schedule jsonb not null default '{}'::jsonb
);

create table public.enrollments (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid not null references public.customers(id),
 group_id uuid not null references public.groups(id),
 status text not null default 'pending',
 created_at timestamptz not null default now(),
 unique(customer_id, group_id)
);

create table public.sessions (
 id uuid primary key default gen_random_uuid(),
 group_id uuid not null references public.groups(id) on delete cascade,
 starts_at timestamptz not null,
 ends_at timestamptz not null,
 meeting_url text,
 notes text
);

create table public.payments (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid not null references public.customers(id),
 request_id uuid references public.service_requests(id),
 enrollment_id uuid references public.enrollments(id),
 amount numeric(12,2) not null check (amount >= 0),
 currency text not null default 'DZD',
 method text,
 status text not null default 'pending',
 paid_at timestamptz,
 created_at timestamptz not null default now()
);

create table public.notifications (
 id uuid primary key default gen_random_uuid(),
 customer_id uuid references public.customers(id),
 staff_user_id uuid references public.staff_profiles(user_id),
 channel text not null,
 destination text not null,
 template_key text not null,
 status text not null default 'queued',
 created_at timestamptz not null default now()
);

create table public.audit_logs (
 id bigint generated always as identity primary key,
 actor_id uuid references auth.users(id),
 action text not null,
 table_name text not null,
 record_id text,
 metadata jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now()
);

create index idx_requests_status_created on public.service_requests(status, created_at desc);
create index idx_requests_customer on public.service_requests(customer_id);
create index idx_updates_request on public.request_updates(request_id, created_at desc);
create index idx_payments_customer on public.payments(customer_id, created_at desc);

-- Admin/staff helper. RLS must be enabled on all business tables.
create or replace function public.is_staff()
returns boolean language sql stable security definer set search_path = public
as $$ select exists (select 1 from public.staff_profiles p where p.user_id = auth.uid() and p.active = true); $$;

create or replace function public.has_role(required_role public.staff_role)
returns boolean language sql stable security definer set search_path = public
as $$ select exists (select 1 from public.staff_profiles p where p.user_id = auth.uid() and p.active = true and (p.role = required_role or p.role = 'admin')); $$;

alter table public.services enable row level security;
alter table public.customers enable row level security;
alter table public.staff_profiles enable row level security;
alter table public.service_requests enable row level security;
alter table public.request_documents enable row level security;
alter table public.request_updates enable row level security;
alter table public.courses enable row level security;
alter table public.groups enable row level security;
alter table public.enrollments enable row level security;
alter table public.sessions enable row level security;
alter table public.payments enable row level security;
alter table public.notifications enable row level security;
alter table public.audit_logs enable row level security;

create policy "Public can view active services" on public.services for select using (active = true);
create policy "Staff can manage services" on public.services for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can view customers" on public.customers for select using (public.is_staff());
create policy "Staff can manage customers" on public.customers for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can view requests" on public.service_requests for select using (public.is_staff());
create policy "Staff can manage requests" on public.service_requests for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can view documents" on public.request_documents for select using (public.is_staff());
create policy "Staff can manage documents" on public.request_documents for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can manage updates" on public.request_updates for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can view updates" on public.request_updates for select using (public.is_staff());
create policy "Staff can manage courses" on public.courses for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can manage groups" on public.groups for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can manage enrollments" on public.enrollments for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can manage sessions" on public.sessions for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can manage payments" on public.payments for all using (public.is_staff()) with check (public.is_staff());
create policy "Staff can manage notifications" on public.notifications for all using (public.is_staff()) with check (public.is_staff());
create policy "Admins can manage staff" on public.staff_profiles for all using (public.has_role('admin')) with check (public.has_role('admin'));
create policy "Staff can view own profile" on public.staff_profiles for select using (user_id = auth.uid() or public.has_role('admin'));
create policy "Admins can view audit logs" on public.audit_logs for select using (public.has_role('admin'));

-- Public intake must be implemented through a validated server-side API / Edge Function
-- with rate limiting, CAPTCHA/abuse protection, consent capture and generated reference codes.
-- Do not add anonymous INSERT policies to customers or service_requests.
-- Create a PRIVATE Storage bucket named "request-documents" in Supabase Dashboard.
