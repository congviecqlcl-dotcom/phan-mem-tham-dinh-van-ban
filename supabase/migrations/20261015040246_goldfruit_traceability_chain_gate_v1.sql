create table if not exists public.chain_gate_assessments (
  id uuid primary key default gen_random_uuid(),
  assessment_run_id uuid not null references public.assessment_runs(id),
  case_version_id uuid not null references public.case_versions(id),
  chain_code text not null,
  required_link_types jsonb not null,
  observed_links jsonb not null default '[]'::jsonb,
  missing_link_types jsonb not null default '[]'::jsonb,
  result text not null check (result in ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG')),
  explanation_vi text not null,
  evidence_scope_note text not null,
  created_at timestamptz not null default now(),
  unique (assessment_run_id, chain_code)
);
alter table public.chain_gate_assessments enable row level security;
drop policy if exists chain_gate_assessments_staff_select on public.chain_gate_assessments;
create policy chain_gate_assessments_staff_select on public.chain_gate_assessments for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));