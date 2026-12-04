
create table public.knowledge_sources (
 id uuid primary key default gen_random_uuid(),
 source_code text not null unique,
 source_name text not null,
 source_type text not null,
 publisher text,
 source_url text,
 published_year int,
 geography text,
 source_scope text not null,
 source_limitations text,
 status text not null default 'DRAFT',
 created_at timestamptz not null default now()
);
create table public.reference_datasets (
 id uuid primary key default gen_random_uuid(),
 source_id uuid not null references public.knowledge_sources(id),
 dataset_code text not null unique,
 dataset_name_vi text not null,
 subject_product text not null,
 production_context jsonb not null default '{}'::jsonb,
 status text not null default 'DRAFT',
 created_at timestamptz not null default now()
);
create table public.reference_observations (
 id uuid primary key default gen_random_uuid(),
 dataset_id uuid not null references public.reference_datasets(id),
 indicator_code text not null,
 min_value numeric,
 typical_value numeric,
 max_value numeric,
 unit text not null,
 context_dimensions jsonb not null default '{}'::jsonb,
 uncertainty_note text,
 created_at timestamptz not null default now()
);
create table public.method_data_requirements (
 id uuid primary key default gen_random_uuid(),
 method_version_id uuid not null references public.method_versions(id),
 data_code text not null,
 data_name_vi text not null,
 required boolean not null default true,
 minimum_evidence_state text not null,
 purpose_vi text not null,
 unique(method_version_id,data_code)
);
alter table public.knowledge_sources enable row level security;
alter table public.reference_datasets enable row level security;
alter table public.reference_observations enable row level security;
alter table public.method_data_requirements enable row level security;
create index idx_reference_datasets_source on public.reference_datasets(source_id);
create index idx_reference_observations_dataset on public.reference_observations(dataset_id);
create index idx_method_data_requirements_version on public.method_data_requirements(method_version_id);
create policy "staff_read_knowledge_sources" on public.knowledge_sources for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_reference_datasets" on public.reference_datasets for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_reference_observations" on public.reference_observations for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_method_requirements" on public.method_data_requirements for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
