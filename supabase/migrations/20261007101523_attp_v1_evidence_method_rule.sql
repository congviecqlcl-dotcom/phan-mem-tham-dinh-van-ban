
create table public.claims (
 id uuid primary key default gen_random_uuid(), case_version_id uuid not null references public.case_versions(id),
 subject_type text not null, subject_id uuid not null, predicate text not null, value_text text, value_numeric numeric,
 unit text, semantic_origin text not null, status text not null default 'PENDING', created_at timestamptz not null default now()
);
create table public.evidence_items (
 id uuid primary key default gen_random_uuid(), case_version_id uuid not null references public.case_versions(id),
 evidence_type text not null, source_name text not null, scope_of_support text not null, scope_limitation text,
 status text not null default 'ACTIVE', created_at timestamptz not null default now()
);
create table public.claim_evidence_links (
 claim_id uuid not null references public.claims(id), evidence_id uuid not null references public.evidence_items(id),
 relation text not null check(relation in ('SUPPORTS','PARTIAL','CONTRADICTS','REFUTES','IRRELEVANT')),
 note text, primary key(claim_id,evidence_id)
);
create table public.supported_facts (
 id uuid primary key default gen_random_uuid(), case_version_id uuid not null references public.case_versions(id),
 claim_id uuid references public.claims(id), fact_type text not null, target_type text not null, target_id uuid not null,
 value_text text, value_numeric numeric, unit text, derivation_type text not null default 'DIRECT_EVIDENCE',
 limitation text, created_at timestamptz not null default now()
);
create table public.methods (
 id uuid primary key default gen_random_uuid(), method_code text not null unique, method_name_vi text not null,
 central_question text not null, status text not null default 'DRAFT', created_at timestamptz not null default now()
);
create table public.method_versions (
 id uuid primary key default gen_random_uuid(), method_id uuid not null references public.methods(id), version_no int not null,
 method_definition jsonb not null default '{}'::jsonb, status text not null default 'DRAFT', approved_at timestamptz,
 created_at timestamptz not null default now(), unique(method_id,version_no)
);
create table public.rules (
 id uuid primary key default gen_random_uuid(), rule_code text not null unique, rule_name_vi text not null,
 rule_purpose text not null, rule_kind text not null, status text not null default 'DRAFT',
 created_at timestamptz not null default now()
);
create table public.rule_versions (
 id uuid primary key default gen_random_uuid(), rule_id uuid not null references public.rules(id), version_no int not null,
 rule_definition jsonb not null default '{}'::jsonb, status text not null default 'DRAFT', approved_at timestamptz,
 created_at timestamptz not null default now(), unique(rule_id,version_no)
);
alter table public.claims enable row level security;
alter table public.evidence_items enable row level security;
alter table public.claim_evidence_links enable row level security;
alter table public.supported_facts enable row level security;
alter table public.methods enable row level security;
alter table public.method_versions enable row level security;
alter table public.rules enable row level security;
alter table public.rule_versions enable row level security;
comment on table public.supported_facts is 'Thông tin được hồ sơ chứng minh; không mặc nhiên là sự thật thực địa.';
