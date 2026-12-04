
create extension if not exists pgcrypto;
create table public.cases (
 id uuid primary key default gen_random_uuid(), case_code text not null unique,
 procedure_type text not null, status text not null default 'DRAFT',
 created_at timestamptz not null default now()
);
create table public.case_versions (
 id uuid primary key default gen_random_uuid(), case_id uuid not null references public.cases(id),
 version_no int not null check(version_no>0), submitted_at timestamptz, version_type text not null default 'INITIAL',
 note text, created_at timestamptz not null default now(), unique(case_id,version_no)
);
create table public.subjects (
 id uuid primary key default gen_random_uuid(), subject_type text not null, display_name text not null,
 created_at timestamptz not null default now()
);
create table public.locations (
 id uuid primary key default gen_random_uuid(), location_type text not null, display_name text not null,
 address_text text, area_value numeric, area_unit text, created_at timestamptz not null default now()
);
create table public.products (
 id uuid primary key default gen_random_uuid(), product_name text not null, variety text, product_group text,
 created_at timestamptz not null default now()
);
create table public.activity_contexts (
 id uuid primary key default gen_random_uuid(), case_version_id uuid not null references public.case_versions(id),
 subject_id uuid not null references public.subjects(id), location_id uuid references public.locations(id),
 activity_type text not null, created_at timestamptz not null default now()
);
create table public.batches (
 id uuid primary key default gen_random_uuid(), activity_context_id uuid not null references public.activity_contexts(id),
 product_id uuid not null references public.products(id), batch_code text,
 semantic_origin text not null check(semantic_origin in ('DOSSIER_DESIGN','ACTUAL_VERIFIED','INTERNAL_ANALYSIS')),
 start_date date, end_date date, created_at timestamptz not null default now()
);
create table public.observations (
 id uuid primary key default gen_random_uuid(), case_version_id uuid not null references public.case_versions(id),
 target_type text not null, target_id uuid not null, measurement_code text not null, raw_value text,
 numeric_value numeric, unit text, semantic_origin text not null, precision_kind text not null default 'EXACT',
 source_note text, created_at timestamptz not null default now()
);
alter table public.cases enable row level security;
alter table public.case_versions enable row level security;
alter table public.subjects enable row level security;
alter table public.locations enable row level security;
alter table public.products enable row level security;
alter table public.activity_contexts enable row level security;
alter table public.batches enable row level security;
alter table public.observations enable row level security;
