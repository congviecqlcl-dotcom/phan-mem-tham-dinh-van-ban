
create table public.rule_inputs (
 id uuid primary key default gen_random_uuid(),
 rule_version_id uuid not null references public.rule_versions(id),
 input_code text not null,
 input_name_vi text not null,
 required boolean not null default true,
 minimum_evidence_state text not null,
 unit text,
 unique(rule_version_id,input_code)
);
create table public.assessment_rule_runs (
 id uuid primary key default gen_random_uuid(),
 assessment_run_id uuid not null references public.assessment_runs(id),
 assessment_question_id uuid references public.assessment_questions(id),
 rule_version_id uuid not null references public.rule_versions(id),
 applicability_result text not null,
 execution_status text not null,
 result text,
 explanation_vi text not null,
 input_snapshot jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now()
);
create table public.rule_run_inputs (
 id uuid primary key default gen_random_uuid(),
 rule_run_id uuid not null references public.assessment_rule_runs(id),
 input_code text not null,
 source_type text not null,
 source_id uuid,
 value_text text,
 value_numeric numeric,
 unit text,
 evidence_state text not null
);
alter table public.rule_inputs enable row level security;
alter table public.assessment_rule_runs enable row level security;
alter table public.rule_run_inputs enable row level security;
create index idx_rule_inputs_version on public.rule_inputs(rule_version_id);
create index idx_rule_runs_assessment on public.assessment_rule_runs(assessment_run_id);
create index idx_rule_runs_question on public.assessment_rule_runs(assessment_question_id);
create index idx_rule_runs_version on public.assessment_rule_runs(rule_version_id);
create index idx_rule_run_inputs_run on public.rule_run_inputs(rule_run_id);
create policy "staff_read_rule_inputs" on public.rule_inputs for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_rule_runs" on public.assessment_rule_runs for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_rule_run_inputs" on public.rule_run_inputs for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
