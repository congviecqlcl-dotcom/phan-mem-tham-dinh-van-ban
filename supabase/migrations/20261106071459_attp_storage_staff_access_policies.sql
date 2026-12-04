create policy "attp_staff_upload_documents"
on storage.objects
for insert
to authenticated
with check (
  bucket_id = 'attp-dossiers-private'
  and public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']::text[])
);

create policy "attp_staff_read_documents"
on storage.objects
for select
to authenticated
using (
  bucket_id = 'attp-dossiers-private'
  and public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']::text[])
);