create table public.storage_design_assessments (
 id uuid primary key default gen_random_uuid(),
 case_version_id uuid not null references public.case_versions(id),
 product_name text not null,
 storage_zone_description text,
 equipment_description text,
 temperature_claim text,
 humidity_claim text,
 segregation_claim text,
 cleaning_control_claim text,
 capacity_claim text,
 evidence_status text not null default 'NOT_ASSESSED',
 assessment_result text not null default 'CHUA_DU_CAN_CU',
 reasoning_vi text not null,
 field_verification_items jsonb not null default '[]'::jsonb,
 created_at timestamptz not null default now()
);
alter table public.storage_design_assessments enable row level security;
create index idx_storage_design_case on public.storage_design_assessments(case_version_id);
create policy "staff_read_storage_design" on public.storage_design_assessments for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));