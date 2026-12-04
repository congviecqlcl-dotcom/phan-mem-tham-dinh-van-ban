
create table if not exists public.storage_factor_assessments (
  id uuid primary key default gen_random_uuid(),
  storage_design_assessment_id uuid not null references public.storage_design_assessments(id),
  dimension_factor_id uuid not null references public.dimension_factors(id),
  factor_code text not null,
  result text not null check (result in ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG')),
  evidence_summary_vi text,
  reasoning_vi text not null,
  required_follow_up_vi text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (storage_design_assessment_id, factor_code)
);
alter table public.storage_factor_assessments enable row level security;
drop policy if exists storage_factor_assessments_staff_select on public.storage_factor_assessments;
create policy storage_factor_assessments_staff_select
on public.storage_factor_assessments
for select to authenticated
using (public.has_app_role(array['CONG_CHUC','LANH_DAO','QUAN_TRI']));
revoke all on public.storage_factor_assessments from anon;
revoke all on public.storage_factor_assessments from authenticated;
grant select on public.storage_factor_assessments to authenticated;

insert into public.storage_factor_assessments
(storage_design_assessment_id, dimension_factor_id, factor_code, result, evidence_summary_vi, reasoning_vi, required_follow_up_vi)
select
  s.id, f.id, f.factor_code,
  case f.factor_code
    when 'PRODUCT_SCOPE' then 'CHUA_DU_CAN_CU'
    when 'ZONE_LAYOUT' then 'CHUA_DU_CAN_CU'
    when 'EQUIPMENT_IDENTITY' then 'CHUA_DU_CAN_CU'
    when 'CAPACITY_MATCH' then 'CHUA_DU_CAN_CU'
    when 'CONDITION_REQUIREMENTS' then 'CHUA_DU_CAN_CU'
    when 'SEGREGATION' then 'CHUA_DU_CAN_CU'
    when 'CLEANING_CONTROL' then 'CHUA_DU_CAN_CU'
    when 'OPERATION_RECORDS' then 'CHUA_DU_CAN_CU'
    when 'FIELD_VERIFICATION' then 'CAN_XAC_MINH'
    else 'CHUA_DU_CAN_CU'
  end,
  case f.factor_code
    when 'PRODUCT_SCOPE' then 'Hồ sơ đề cập táo Envy; bản thuyết minh cũng liệt kê nhiều nhóm hàng khác.'
    when 'ZONE_LAYOUT' then 'Hồ sơ mô tả khu bảo quản 20 m² và khu kinh doanh/sản xuất 30 m²; chưa xác định vị trí riêng của từng lô.'
    when 'EQUIPMENT_IDENTITY' then 'Kê khai 3 tủ mát Sanaky, 1 tủ đông Hòa Phát, điều hòa và quạt; chưa có model/dung tích hữu dụng.'
    when 'CAPACITY_MATCH' then 'Chưa có lượng hàng tối đa đồng thời và dung tích hữu dụng để đối chiếu.'
    when 'CONDITION_REQUIREMENTS' then 'Chưa có thông số điều kiện bảo quản và căn cứ áp dụng đã xác minh cho đúng nhóm hàng.'
    when 'SEGREGATION' then 'Chưa đủ dữ liệu về cách phân khu và kiểm soát nhiễm chéo.'
    when 'CLEANING_CONTROL' then 'Chưa đủ dữ liệu về tần suất, phương pháp, người thực hiện và hồ sơ vệ sinh.'
    when 'OPERATION_RECORDS' then 'Chưa có dữ liệu theo dõi điều kiện vận hành trong bản ghi đã cấu trúc.'
    when 'FIELD_VERIFICATION' then 'Cần đối chiếu thực tế tại cơ sở; hồ sơ không tự chứng minh điều kiện vận hành thực tế.'
    else 'Chưa có dữ liệu đầy đủ.'
  end,
  case f.factor_code
    when 'PRODUCT_SCOPE' then 'Chỉ đánh giá nhóm hàng thuộc phạm vi được xác định; chưa tự mở rộng phạm vi thẩm định.'
    when 'ZONE_LAYOUT' then 'Không suy ra bố trí thực tế chỉ từ mô tả diện tích.'
    when 'EQUIPMENT_IDENTITY' then 'Danh mục thiết bị không tự chứng minh khả năng vận hành hoặc tính phù hợp.'
    when 'CAPACITY_MATCH' then 'Không tự suy diễn công suất từ số lượng thiết bị.'
    when 'CONDITION_REQUIREMENTS' then 'Không đặt ngưỡng nhiệt độ/độ ẩm khi chưa có căn cứ pháp lý hoặc kỹ thuật phù hợp.'
    when 'SEGREGATION' then 'Cần mô tả hoặc kiểm tra bố trí theo nhóm hàng và nguy cơ nhiễm chéo.'
    when 'CLEANING_CONTROL' then 'Cần bổ sung quy trình, trách nhiệm và hồ sơ ghi nhận nếu có.'
    when 'OPERATION_RECORDS' then 'Phân biệt nội dung thiết kế trong hồ sơ với bằng chứng vận hành thực tế.'
    when 'FIELD_VERIFICATION' then 'Chuyển nội dung cần xác minh cho công chức/đoàn thẩm định; không tự kết luận điều kiện thực tế.'
    else 'Chưa đủ căn cứ kết luận.'
  end,
  case f.factor_code
    when 'PRODUCT_SCOPE' then 'Làm rõ danh sách nhóm hàng đề nghị thẩm định.'
    when 'ZONE_LAYOUT' then 'Đối chiếu sơ đồ mặt bằng và cách tính diện tích.'
    when 'EQUIPMENT_IDENTITY' then 'Bổ sung model, thông số và dung tích hữu dụng của từng thiết bị.'
    when 'CAPACITY_MATCH' then 'Bổ sung lượng hàng tối đa dự kiến và cách xếp hàng.'
    when 'CONDITION_REQUIREMENTS' then 'Xác định căn cứ kỹ thuật/pháp lý phù hợp cho từng nhóm hàng.'
    when 'SEGREGATION' then 'Làm rõ cách phân khu và biện pháp ngăn ngừa nhiễm chéo.'
    when 'CLEANING_CONTROL' then 'Bổ sung quy trình, tần suất, người chịu trách nhiệm và hồ sơ vệ sinh.'
    when 'OPERATION_RECORDS' then 'Cung cấp nhật ký theo dõi nếu có; kiểm tra thực tế khi cần.'
    when 'FIELD_VERIFICATION' then 'Kiểm tra thiết bị, điều kiện vận hành, phân khu, sức chứa và vệ sinh tại cơ sở.'
    else 'Bổ sung dữ liệu.'
  end
from public.storage_design_assessments s
join public.assessment_dimensions d on d.dimension_code = 'STORAGE-DESIGN'
join public.dimension_factors f on f.dimension_id = d.id
where s.id = 'e5fe78f1-9157-4742-aa1c-7761b43f2d4c'::uuid
on conflict (storage_design_assessment_id, factor_code) do update set
  dimension_factor_id = excluded.dimension_factor_id,
  result = excluded.result,
  evidence_summary_vi = excluded.evidence_summary_vi,
  reasoning_vi = excluded.reasoning_vi,
  required_follow_up_vi = excluded.required_follow_up_vi,
  updated_at = now();
