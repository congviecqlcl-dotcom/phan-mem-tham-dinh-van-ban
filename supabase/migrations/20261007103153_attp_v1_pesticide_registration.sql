
create table public.pesticide_registrations (
 id uuid primary key default gen_random_uuid(),
 legal_document_id uuid not null references public.legal_documents(id),
 active_ingredient text not null,
 trade_name text not null,
 pest_name text not null,
 crop_name text not null,
 applicant text,
 valid_from date,
 valid_to date,
 registration_status text not null,
 source_location text not null,
 created_at timestamptz not null default now()
);
alter table public.pesticide_registrations enable row level security;
create index idx_pestreg_doc on public.pesticide_registrations(legal_document_id);
create index idx_pestreg_trade on public.pesticide_registrations(trade_name);
create index idx_pestreg_crop on public.pesticide_registrations(crop_name);
create policy "staff_read_pesticide_registrations" on public.pesticide_registrations
for select to authenticated using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
