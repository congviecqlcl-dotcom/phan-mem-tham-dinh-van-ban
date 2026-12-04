
create table if not exists public.supply_relationships (
 id uuid primary key default gen_random_uuid(),
 case_version_id uuid not null references public.case_versions(id),
 supplier_subject_id uuid not null references public.subjects(id),
 buyer_subject_id uuid not null references public.subjects(id),
 relationship_type text not null,
 evidence_state text not null,
 description_vi text,
 created_at timestamptz not null default now()
);
create table if not exists public.commercial_transactions (
 id uuid primary key default gen_random_uuid(),
 case_version_id uuid not null references public.case_versions(id),
 supply_relationship_id uuid references public.supply_relationships(id),
 transaction_type text not null,
 transaction_date date,
 document_number text,
 item_description text not null,
 quantity numeric,
 unit text,
 origin_claim text,
 semantic_origin text not null,
 created_at timestamptz not null default now()
);
create table if not exists public.traceability_links (
 id uuid primary key default gen_random_uuid(),
 case_version_id uuid not null references public.case_versions(id),
 from_object_type text not null,
 from_object_id uuid not null,
 to_object_type text not null,
 to_object_id uuid not null,
 link_type text not null,
 proof_state text not null,
 explanation_vi text not null,
 created_at timestamptz not null default now()
);
alter table public.supply_relationships enable row level security;
alter table public.commercial_transactions enable row level security;
alter table public.traceability_links enable row level security;
create index if not exists idx_supply_case on public.supply_relationships(case_version_id);
create index if not exists idx_supply_supplier on public.supply_relationships(supplier_subject_id);
create index if not exists idx_supply_buyer on public.supply_relationships(buyer_subject_id);
create index if not exists idx_tx_case on public.commercial_transactions(case_version_id);
create index if not exists idx_tx_supply on public.commercial_transactions(supply_relationship_id);
create index if not exists idx_trace_case on public.traceability_links(case_version_id);
create policy "staff_read_supply_relationships" on public.supply_relationships for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_commercial_transactions" on public.commercial_transactions for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
create policy "staff_read_traceability_links" on public.traceability_links for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
