
drop policy if exists "attp_staff_upload_documents" on storage.objects;
drop policy if exists "attp_staff_read_documents" on storage.objects;

create policy "attp_staff_upload_documents"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'attp-dossiers-private'
  and exists (
    select 1 from public.attp_dossiers d
    where d.id::text = (storage.foldername(name))[1]
      and d.created_by = (select auth.uid())
  )
);

create policy "attp_staff_read_documents"
on storage.objects for select to authenticated
using (
  bucket_id = 'attp-dossiers-private'
  and (
    owner_id = (select auth.uid()::text)
    or exists (
      select 1 from public.attp_dossiers d
      where d.id::text = (storage.foldername(name))[1]
    )
  )
);

insert into public.attp_dossiers
(id, code, facility_name, representative, address, facility_type, procedure, status, created_by)
values
('a5000000-0000-4000-8000-000000000001',
 'ATTP-2026-0001',
 'Hồ sơ thử nghiệm ATTP',
 null,
 'Chưa cập nhật',
 'Chưa phân loại',
 'Cấp Giấy chứng nhận cơ sở đủ điều kiện ATTP',
 'DRAFT',
 'c2555da3-1a6b-4a8b-b396-7d8711404c8f')
on conflict (id) do nothing;

insert into public.attp_dossier_checklist_items
(dossier_id, group_label, requirement_label, is_required, sort_order, created_by)
select
  'a5000000-0000-4000-8000-000000000001'::uuid,
  v.group_label, v.requirement_label, v.is_required, v.sort_order,
  'c2555da3-1a6b-4a8b-b396-7d8711404c8f'::uuid
from (values
  ('Thông tin và pháp lý cơ sở','Tài liệu xác định thông tin, tư cách pháp lý của cơ sở',true,1),
  ('Địa điểm và mặt bằng','Tài liệu về địa điểm, mặt bằng và bố trí khu vực hoạt động',true,2),
  ('Nhân sự','Tài liệu về người trực tiếp sản xuất, kinh doanh và phân công trách nhiệm',true,3),
  ('Trang thiết bị','Tài liệu về máy móc, thiết bị, dụng cụ phục vụ hoạt động',true,4),
  ('Quy trình hoạt động','Mô tả quy trình sản xuất, sơ chế, chế biến, bảo quản hoặc kinh doanh',true,5),
  ('Kiểm soát an toàn thực phẩm','Tài liệu về kiểm soát nguyên liệu, vệ sinh, nước và phòng ngừa nguy cơ',true,6),
  ('Tài liệu khác','Tài liệu khác theo yêu cầu của thủ tục và loại hình cơ sở',false,7)
) as v(group_label,requirement_label,is_required,sort_order)
where not exists (
  select 1 from public.attp_dossier_checklist_items ci
  where ci.dossier_id='a5000000-0000-4000-8000-000000000001'
);

insert into public.attp_dossier_documents
(dossier_id,file_name,mime_type,size_bytes,storage_path,parse_status,parse_message,created_by)
select
  'a5000000-0000-4000-8000-000000000001'::uuid,
  regexp_replace(split_part(o.name,'/',2),'^[0-9]+-[a-z0-9]+-',''),
  coalesce(o.metadata->>'mimetype','application/pdf'),
  (o.metadata->>'size')::bigint,
  o.name,
  'NEEDS_OCR',
  'Đã lưu trong kho riêng tư; PDF chưa có lớp văn bản, cần OCR.',
  'c2555da3-1a6b-4a8b-b396-7d8711404c8f'::uuid
from storage.objects o
where o.bucket_id='attp-dossiers-private'
  and (storage.foldername(o.name))[1]='1793950423289-y3dftq'
  and not exists (
    select 1 from public.attp_dossier_documents dd where dd.storage_path=o.name
  );
