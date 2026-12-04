
create table if not exists public.document_fact_comparisons (
  id uuid primary key default gen_random_uuid(),
  assessment_run_id uuid not null references public.assessment_runs(id),
  case_version_id uuid not null references public.case_versions(id),
  comparison_code text not null,
  subject_key text not null,
  left_source_label text not null,
  left_evidence_id uuid references public.evidence_items(id),
  left_value text,
  right_source_label text not null,
  right_evidence_id uuid references public.evidence_items(id),
  right_value text,
  normalization_method text,
  result text not null check (result in ('KHOP','KHAC_BIET_CO_THE_GIAI_THICH','MAU_THUAN_CAN_XAC_MINH','CHUA_DU_CAN_CU')),
  reasoning_vi text not null,
  evidence_scope_note text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (assessment_run_id, comparison_code, subject_key)
);

alter table public.document_fact_comparisons enable row level security;

drop policy if exists document_fact_comparisons_staff_select on public.document_fact_comparisons;
create policy document_fact_comparisons_staff_select
on public.document_fact_comparisons
for select
to authenticated
using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));

revoke all on public.document_fact_comparisons from anon;
revoke all on public.document_fact_comparisons from authenticated;
grant select on public.document_fact_comparisons to authenticated;
