
create table if not exists public.attp_dossiers (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  facility_name text not null,
  representative text,
  address text not null,
  facility_type text not null default 'Chưa phân loại',
  procedure text not null,
  status text not null default 'DRAFT' check (status in ('DRAFT','IN_REVIEW','ARCHIVED')),
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.attp_dossier_documents (
  id uuid primary key default gen_random_uuid(),
  dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
  file_name text not null,
  mime_type text,
  size_bytes bigint not null check (size_bytes >= 0 and size_bytes <= 26214400),
  storage_path text not null unique,
  parse_status text not null default 'UPLOADED' check (parse_status in ('UPLOADED','EXTRACTED','NEEDS_OCR','ERROR','UNSUPPORTED')),
  parse_message text,
  extracted_text text,
  is_removed boolean not null default false,
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (id, dossier_id)
);

create table if not exists public.attp_dossier_checklist_items (
  id uuid primary key default gen_random_uuid(),
  dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
  group_label text not null,
  requirement_label text not null,
  is_required boolean not null default false,
  sort_order integer not null default 0,
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now(),
  unique (id, dossier_id)
);

create table if not exists public.attp_dossier_document_links (
  dossier_id uuid not null references public.attp_dossiers(id) on delete restrict,
  checklist_item_id uuid not null,
  document_id uuid not null,
  created_by uuid not null references auth.users(id),
  created_at timestamptz not null default now(),
  primary key (checklist_item_id, document_id),
  foreign key (checklist_item_id, dossier_id)
    references public.attp_dossier_checklist_items(id, dossier_id) on delete restrict,
  foreign key (document_id, dossier_id)
    references public.attp_dossier_documents(id, dossier_id) on delete restrict
);

create index if not exists idx_attp_dossiers_created_by on public.attp_dossiers(created_by, created_at desc);
create index if not exists idx_attp_docs_dossier on public.attp_dossier_documents(dossier_id, created_at);
create index if not exists idx_attp_checklist_dossier on public.attp_dossier_checklist_items(dossier_id, sort_order);
create index if not exists idx_attp_links_dossier on public.attp_dossier_document_links(dossier_id);

alter table public.attp_dossiers enable row level security;
alter table public.attp_dossier_documents enable row level security;
alter table public.attp_dossier_checklist_items enable row level security;
alter table public.attp_dossier_document_links enable row level security;

drop policy if exists attp_dossiers_select on public.attp_dossiers;
create policy attp_dossiers_select on public.attp_dossiers
for select to authenticated using (
  exists (select 1 from public.app_users au where au.user_id = (select auth.uid()) and au.is_active = true)
  and (
    created_by = (select auth.uid())
    or exists (select 1 from public.user_roles ur where ur.user_id = (select auth.uid()) and ur.role_code in ('LANH_DAO','QUAN_TRI'))
  )
);

drop policy if exists attp_dossiers_insert on public.attp_dossiers;
create policy attp_dossiers_insert on public.attp_dossiers
for insert to authenticated with check (
  created_by = (select auth.uid())
  and exists (select 1 from public.app_users au where au.user_id = (select auth.uid()) and au.is_active = true)
  and exists (select 1 from public.user_roles ur where ur.user_id = (select auth.uid()) and ur.role_code in ('CONG_CHUC','LANH_DAO','QUAN_TRI'))
);

drop policy if exists attp_dossiers_update on public.attp_dossiers;
create policy attp_dossiers_update on public.attp_dossiers
for update to authenticated
using (
  exists (select 1 from public.app_users au where au.user_id = (select auth.uid()) and au.is_active = true)
  and (
    created_by = (select auth.uid())
    or exists (select 1 from public.user_roles ur where ur.user_id = (select auth.uid()) and ur.role_code in ('LANH_DAO','QUAN_TRI'))
  )
)
with check (
  exists (select 1 from public.app_users au where au.user_id = (select auth.uid()) and au.is_active = true)
  and (
    created_by = (select auth.uid())
    or exists (select 1 from public.user_roles ur where ur.user_id = (select auth.uid()) and ur.role_code in ('LANH_DAO','QUAN_TRI'))
  )
);

drop policy if exists attp_documents_select on public.attp_dossier_documents;
create policy attp_documents_select on public.attp_dossier_documents
for select to authenticated using (
  exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

drop policy if exists attp_documents_insert on public.attp_dossier_documents;
create policy attp_documents_insert on public.attp_dossier_documents
for insert to authenticated with check (
  created_by = (select auth.uid())
  and exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

drop policy if exists attp_documents_update on public.attp_dossier_documents;
create policy attp_documents_update on public.attp_dossier_documents
for update to authenticated
using (created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id))
with check (created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id));

drop policy if exists attp_checklist_select on public.attp_dossier_checklist_items;
create policy attp_checklist_select on public.attp_dossier_checklist_items
for select to authenticated using (
  exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

drop policy if exists attp_checklist_insert on public.attp_dossier_checklist_items;
create policy attp_checklist_insert on public.attp_dossier_checklist_items
for insert to authenticated with check (
  created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

drop policy if exists attp_checklist_update on public.attp_dossier_checklist_items;
create policy attp_checklist_update on public.attp_dossier_checklist_items
for update to authenticated
using (created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id))
with check (created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id));

drop policy if exists attp_links_select on public.attp_dossier_document_links;
create policy attp_links_select on public.attp_dossier_document_links
for select to authenticated using (
  exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

drop policy if exists attp_links_insert on public.attp_dossier_document_links;
create policy attp_links_insert on public.attp_dossier_document_links
for insert to authenticated with check (
  created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

drop policy if exists attp_links_delete on public.attp_dossier_document_links;
create policy attp_links_delete on public.attp_dossier_document_links
for delete to authenticated using (
  created_by = (select auth.uid()) and exists (select 1 from public.attp_dossiers d where d.id = dossier_id)
);

grant select, insert, update on public.attp_dossiers to authenticated;
grant select, insert, update on public.attp_dossier_documents to authenticated;
grant select, insert, update on public.attp_dossier_checklist_items to authenticated;
grant select, insert, delete on public.attp_dossier_document_links to authenticated;
