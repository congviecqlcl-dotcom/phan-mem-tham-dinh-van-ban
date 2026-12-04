
create table public.app_users (
 user_id uuid primary key references auth.users(id) on delete cascade,
 display_name text,
 is_active boolean not null default true,
 created_at timestamptz not null default now()
);
create table public.user_roles (
 user_id uuid not null references public.app_users(user_id) on delete cascade,
 role_code text not null check(role_code in ('CONG_CHUC','LANH_DAO','QUAN_TRI')),
 primary key(user_id,role_code)
);
alter table public.app_users enable row level security;
alter table public.user_roles enable row level security;

create index idx_case_versions_case on public.case_versions(case_id);
create index idx_activity_contexts_case_version on public.activity_contexts(case_version_id);
create index idx_activity_contexts_subject on public.activity_contexts(subject_id);
create index idx_activity_contexts_location on public.activity_contexts(location_id);
create index idx_batches_activity_context on public.batches(activity_context_id);
create index idx_batches_product on public.batches(product_id);
create index idx_observations_case_version on public.observations(case_version_id);
create index idx_claims_case_version on public.claims(case_version_id);
create index idx_evidence_case_version on public.evidence_items(case_version_id);
create index idx_claim_evidence_evidence on public.claim_evidence_links(evidence_id);
create index idx_supported_facts_case_version on public.supported_facts(case_version_id);
create index idx_supported_facts_claim on public.supported_facts(claim_id);
create index idx_method_versions_method on public.method_versions(method_id);
create index idx_rule_versions_rule on public.rule_versions(rule_id);
create index idx_assessment_runs_case_version on public.assessment_runs(case_version_id);
create index idx_assessment_questions_run on public.assessment_questions(assessment_run_id);
create index idx_findings_question on public.findings(assessment_question_id);
create index idx_gate_results_run on public.dossier_gate_results(assessment_run_id);

create policy "user_read_self" on public.app_users
for select to authenticated using (user_id = (select auth.uid()));
create policy "user_read_roles_self" on public.user_roles
for select to authenticated using (user_id = (select auth.uid()));
