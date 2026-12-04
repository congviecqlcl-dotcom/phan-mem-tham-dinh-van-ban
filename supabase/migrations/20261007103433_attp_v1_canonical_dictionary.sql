
create table public.canonical_entities (
 id uuid primary key default gen_random_uuid(),
 entity_type text not null,
 canonical_name_vi text not null,
 scientific_name text,
 authority_identifier text,
 status text not null default 'ACTIVE',
 created_at timestamptz not null default now()
);
create table public.entity_names (
 id uuid primary key default gen_random_uuid(),
 entity_id uuid not null references public.canonical_entities(id),
 name_text text not null,
 name_type text not null,
 language_code text not null default 'vi',
 source_note text,
 unique(entity_id,name_text,name_type)
);
create table public.entity_relations (
 id uuid primary key default gen_random_uuid(),
 subject_entity_id uuid not null references public.canonical_entities(id),
 relation_type text not null,
 object_entity_id uuid not null references public.canonical_entities(id),
 relation_domain text not null,
 legal_equivalence boolean not null default false,
 approval_status text not null default 'DRAFT',
 evidence_note text,
 legal_document_id uuid references public.legal_documents(id),
 valid_from date,
 valid_to date,
 created_at timestamptz not null default now(),
 check(subject_entity_id <> object_entity_id)
);
alter table public.canonical_entities enable row level security;
alter table public.entity_names enable row level security;
alter table public.entity_relations enable row level security;
create index idx_entity_names_entity on public.entity_names(entity_id);
create index idx_entity_names_text on public.entity_names(lower(name_text));
create index idx_entity_rel_subject on public.entity_relations(subject_entity_id);
create index idx_entity_rel_object on public.entity_relations(object_entity_id);
create index idx_entity_rel_legal_doc on public.entity_relations(legal_document_id);
create policy "staff_read_canonical_entities" on public.canonical_entities for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_entity_names" on public.entity_names for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_entity_relations" on public.entity_relations for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
