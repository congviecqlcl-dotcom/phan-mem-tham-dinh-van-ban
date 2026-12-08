-- D2c hardening: least-privilege RPC grants and indexes for newly added foreign keys.
begin;
create index if not exists attp_processing_pages_document_id_idx
 on public.attp_document_processing_pages(document_id);
create index if not exists attp_page_review_events_document_id_idx
 on public.attp_document_page_review_events(document_id);
create index if not exists attp_page_review_events_processing_run_id_idx
 on public.attp_document_page_review_events(processing_run_id);

revoke all on function public.start_attp_document_processing_run(uuid,uuid,text,text,text,text,text,integer) from public,anon,service_role;
revoke all on function public.save_attp_document_processing_pages(uuid,jsonb,text,integer,integer,text,text) from public,anon,service_role;
revoke all on function public.review_attp_document_processing_page(uuid,text,text,text) from public,anon,service_role;
revoke all on function public.finalize_attp_document_processing_run(uuid) from public,anon,service_role;
revoke all on function public.link_attp_dossier_case(uuid,uuid,text,text) from public,anon,service_role;
revoke all on function public.revoke_attp_dossier_case_link(uuid,text) from public,anon,service_role;
revoke all on function public.get_attp_dossier_processing_runs(uuid) from public,anon,service_role;
revoke all on function public.get_attp_document_processing_pages(uuid) from public,anon,service_role;
revoke all on function public.get_attp_dossier_case_lineage(uuid) from public,anon,service_role;

grant execute on function public.start_attp_document_processing_run(uuid,uuid,text,text,text,text,text,integer) to authenticated;
grant execute on function public.save_attp_document_processing_pages(uuid,jsonb,text,integer,integer,text,text) to authenticated;
grant execute on function public.review_attp_document_processing_page(uuid,text,text,text) to authenticated;
grant execute on function public.finalize_attp_document_processing_run(uuid) to authenticated;
grant execute on function public.link_attp_dossier_case(uuid,uuid,text,text) to authenticated;
grant execute on function public.revoke_attp_dossier_case_link(uuid,text) to authenticated;
grant execute on function public.get_attp_dossier_processing_runs(uuid) to authenticated;
grant execute on function public.get_attp_document_processing_pages(uuid) to authenticated;
grant execute on function public.get_attp_dossier_case_lineage(uuid) to authenticated;
commit;
