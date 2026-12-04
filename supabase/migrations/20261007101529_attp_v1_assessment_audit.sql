
create table public.assessment_runs (
 id uuid primary key default gen_random_uuid(), case_version_id uuid not null references public.case_versions(id),
 run_code text not null unique, status text not null default 'DRAFT', started_at timestamptz not null default now(), completed_at timestamptz
);
create table public.assessment_questions (
 id uuid primary key default gen_random_uuid(), assessment_run_id uuid not null references public.assessment_runs(id),
 question_code text not null, question_text_vi text not null, question_type text not null, status text not null default 'PENDING',
 unique(assessment_run_id,question_code)
);
create table public.findings (
 id uuid primary key default gen_random_uuid(), assessment_question_id uuid not null references public.assessment_questions(id),
 finding_type text not null, finding_text_vi text not null, status text not null default 'OPEN',
 created_at timestamptz not null default now()
);
create table public.dossier_gate_results (
 id uuid primary key default gen_random_uuid(), assessment_run_id uuid not null references public.assessment_runs(id),
 gate_code text not null check(gate_code in ('DU','PHU_HOP','CO_CAN_CU','NHAT_QUAN','LOGIC')),
 result text not null check(result in ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG')),
 explanation_vi text not null, unique(assessment_run_id,gate_code)
);
create table public.audit_events (
 id bigint generated always as identity primary key, entity_type text not null, entity_id uuid, action text not null,
 detail jsonb not null default '{}'::jsonb, created_at timestamptz not null default now()
);
alter table public.assessment_runs enable row level security;
alter table public.assessment_questions enable row level security;
alter table public.findings enable row level security;
alter table public.dossier_gate_results enable row level security;
alter table public.audit_events enable row level security;
comment on table public.assessment_runs is 'Mỗi lần thẩm định gắn với một phiên bản hồ sơ; không ghi đè lịch sử.';
