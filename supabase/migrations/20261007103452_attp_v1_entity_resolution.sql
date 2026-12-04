
create table public.entity_resolution_candidates (
 id uuid primary key default gen_random_uuid(),
 case_version_id uuid not null references public.case_versions(id),
 raw_text text not null,
 entity_type text not null,
 candidate_entity_id uuid not null references public.canonical_entities(id),
 resolution_basis text not null,
 confidence_note text,
 resolution_status text not null default 'PROPOSED',
 resolved_by uuid references auth.users(id),
 resolved_at timestamptz,
 created_at timestamptz not null default now()
);
alter table public.entity_resolution_candidates enable row level security;
create index idx_resolution_case on public.entity_resolution_candidates(case_version_id);
create index idx_resolution_entity on public.entity_resolution_candidates(candidate_entity_id);
create policy "staff_read_entity_resolution" on public.entity_resolution_candidates for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));

insert into public.entity_resolution_candidates(case_version_id,raw_text,entity_type,candidate_entity_id,resolution_basis,confidence_note,resolution_status)
select cv.id,'Cải Hồng Công','CROP',ce.id,
'Tên xuất hiện trong ca kiểm thử trùng tên thực thể từ điển nhưng định danh khoa học/pháp lý chưa được xác minh.',
'Không được tự động ánh xạ sang Cải bắp hoặc cây khác chỉ vì tương đồng tên/nhóm.',
'NEEDS_HUMAN_CONFIRMATION'
from public.cases c join public.case_versions cv on cv.case_id=c.id
join public.canonical_entities ce on ce.canonical_name_vi='Cải Hồng Công' and ce.entity_type='CROP'
where c.case_code='ATTP-SXTT-TEST-001';

insert into public.audit_events(entity_type,action,detail)
values ('ENTITY_RESOLUTION','HUMAN_GATE_CREATED',
'{"raw_text":"Cải Hồng Công","status":"NEEDS_HUMAN_CONFIRMATION","rule_use_allowed":false}'::jsonb);
