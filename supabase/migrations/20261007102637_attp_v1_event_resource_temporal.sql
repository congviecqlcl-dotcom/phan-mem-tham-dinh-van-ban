
create table public.resources (
 id uuid primary key default gen_random_uuid(),
 resource_type text not null,
 resource_name text not null,
 active_ingredient text,
 registration_identifier text,
 metadata jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now()
);
create table public.events (
 id uuid primary key default gen_random_uuid(),
 case_version_id uuid not null references public.case_versions(id),
 activity_context_id uuid not null references public.activity_contexts(id),
 batch_id uuid references public.batches(id),
 event_type text not null,
 event_time timestamptz,
 time_precision text not null default 'UNKNOWN',
 semantic_origin text not null,
 description_vi text,
 created_at timestamptz not null default now()
);
create table public.event_resource_usages (
 id uuid primary key default gen_random_uuid(),
 event_id uuid not null references public.events(id),
 resource_id uuid not null references public.resources(id),
 quantity numeric,
 unit text,
 concentration numeric,
 concentration_unit text,
 purpose_vi text,
 application_method_vi text,
 created_at timestamptz not null default now()
);
create table public.temporal_checks (
 id uuid primary key default gen_random_uuid(),
 assessment_question_id uuid not null references public.assessment_questions(id),
 start_event_id uuid references public.events(id),
 end_event_id uuid references public.events(id),
 interval_value numeric,
 interval_unit text,
 reference_requirement text,
 result text not null,
 explanation_vi text not null,
 created_at timestamptz not null default now()
);
alter table public.resources enable row level security;
alter table public.events enable row level security;
alter table public.event_resource_usages enable row level security;
alter table public.temporal_checks enable row level security;
create index idx_events_case_version on public.events(case_version_id);
create index idx_events_context on public.events(activity_context_id);
create index idx_events_batch on public.events(batch_id);
create index idx_event_resource_event on public.event_resource_usages(event_id);
create index idx_event_resource_resource on public.event_resource_usages(resource_id);
create index idx_temporal_question on public.temporal_checks(assessment_question_id);
create policy "staff_read_resources" on public.resources for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_events" on public.events for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_event_resource" on public.event_resource_usages for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_temporal_checks" on public.temporal_checks for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
