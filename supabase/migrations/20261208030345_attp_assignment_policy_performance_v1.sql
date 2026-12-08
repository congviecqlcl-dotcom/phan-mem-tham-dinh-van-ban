-- D2 quality gate: index assignment event FK and optimize auth.uid() policy evaluation.
begin;
create index if not exists attp_assignment_events_assignment_id_idx
  on public.attp_dossier_assignment_events(assignment_id);
drop policy if exists attp_documents_insert on public.attp_dossier_documents;
create policy attp_documents_insert on public.attp_dossier_documents
for insert to authenticated
with check (created_by = (select auth.uid()) and private.can_edit_attp_dossier(dossier_id));
commit;
