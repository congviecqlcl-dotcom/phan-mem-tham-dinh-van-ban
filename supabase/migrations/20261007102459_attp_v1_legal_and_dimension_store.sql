
create table public.legal_documents (
 id uuid primary key default gen_random_uuid(),
 document_code text not null unique,
 document_name text not null,
 document_type text not null,
 issuer text,
 issued_date date,
 effective_from date,
 effective_to date,
 legal_status text not null,
 official_source_url text,
 verification_note text,
 created_at timestamptz not null default now()
);
create table public.legal_requirements (
 id uuid primary key default gen_random_uuid(),
 legal_document_id uuid not null references public.legal_documents(id),
 requirement_code text not null unique,
 source_location text not null,
 requirement_text_vi text not null,
 subject_scope text,
 activity_scope text,
 activation_condition text,
 conclusion_eligible boolean not null default false,
 status text not null default 'DRAFT',
 created_at timestamptz not null default now()
);
create table public.assessment_dimensions (
 id uuid primary key default gen_random_uuid(),
 dimension_code text not null unique,
 dimension_name_vi text not null,
 central_question_vi text not null,
 created_at timestamptz not null default now()
);
create table public.dimension_factors (
 id uuid primary key default gen_random_uuid(),
 dimension_id uuid not null references public.assessment_dimensions(id),
 factor_code text not null,
 factor_name_vi text not null,
 materiality text not null,
 unique(dimension_id,factor_code)
);
alter table public.legal_documents enable row level security;
alter table public.legal_requirements enable row level security;
alter table public.assessment_dimensions enable row level security;
alter table public.dimension_factors enable row level security;
create index idx_legal_requirements_doc on public.legal_requirements(legal_document_id);
create index idx_dimension_factors_dimension on public.dimension_factors(dimension_id);
create policy "staff_read_legal_documents" on public.legal_documents for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_legal_requirements" on public.legal_requirements for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_dimensions" on public.assessment_dimensions for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_dimension_factors" on public.dimension_factors for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
