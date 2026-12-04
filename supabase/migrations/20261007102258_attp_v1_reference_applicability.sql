
create table public.reference_applicability_assessments (
 id uuid primary key default gen_random_uuid(),
 assessment_run_id uuid not null references public.assessment_runs(id),
 method_version_id uuid not null references public.method_versions(id),
 dataset_id uuid not null references public.reference_datasets(id),
 overall_result text not null,
 explanation_vi text not null,
 created_at timestamptz not null default now(),
 unique(assessment_run_id,method_version_id,dataset_id)
);
create table public.reference_factor_checks (
 id uuid primary key default gen_random_uuid(),
 applicability_assessment_id uuid not null references public.reference_applicability_assessments(id),
 factor_code text not null,
 factor_name_vi text not null,
 dossier_value text,
 reference_value text,
 result text not null,
 materiality text not null,
 explanation_vi text not null,
 unique(applicability_assessment_id,factor_code)
);
alter table public.reference_applicability_assessments enable row level security;
alter table public.reference_factor_checks enable row level security;
create index idx_ref_app_run on public.reference_applicability_assessments(assessment_run_id);
create index idx_ref_app_method on public.reference_applicability_assessments(method_version_id);
create index idx_ref_app_dataset on public.reference_applicability_assessments(dataset_id);
create index idx_ref_factor_app on public.reference_factor_checks(applicability_assessment_id);
create policy "staff_read_reference_applicability" on public.reference_applicability_assessments for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_reference_factor_checks" on public.reference_factor_checks for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
