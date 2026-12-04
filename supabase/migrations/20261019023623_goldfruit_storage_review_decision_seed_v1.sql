
INSERT INTO public.storage_factor_review_decisions
  (storage_factor_assessment_id, decision_code, rationale_vi, evidence_scope_vi,
   legal_or_technical_basis, basis_status)
SELECT
  sfa.id,
  CASE
    WHEN sfa.factor_code = 'FIELD_VERIFICATION' THEN 'FIELD_VERIFICATION_REQUIRED'
    WHEN sfa.factor_code = 'CONDITION_REQUIREMENTS' THEN 'LEGAL_OR_TECHNICAL_BASIS_UNVERIFIED'
    ELSE 'REQUEST_MORE_DOCUMENTS'
  END,
  CASE sfa.factor_code
    WHEN 'PRODUCT_SCOPE' THEN 'Cần làm rõ phạm vi sản phẩm giữa đơn đề nghị và bản thuyết minh trước khi xác định đầy đủ các yếu tố bảo quản phải đánh giá.'
    WHEN 'ZONE_LAYOUT' THEN 'Hồ sơ mô tả diện tích các khu vực nhưng dữ liệu có cấu trúc chưa gắn sơ đồ hoặc chứng cứ cụ thể với vị trí bảo quản lô táo.'
    WHEN 'EQUIPMENT_IDENTITY' THEN 'Bản thuyết minh nêu thiết bị bảo quản nhưng cần rà soát tài liệu gốc để xác định thiết bị, model và thông số liên quan.'
    WHEN 'CAPACITY_MATCH' THEN 'Chưa có dữ liệu đủ về sức chứa sử dụng được và lượng hàng đồng thời để đánh giá sự phù hợp về công suất.'
    WHEN 'CONDITION_REQUIREMENTS' THEN 'Chưa xác định được căn cứ pháp lý hoặc kỹ thuật đã xác minh cho điều kiện bảo quản của từng nhóm sản phẩm; không tự đặt ngưỡng nhiệt độ hoặc độ ẩm.'
    WHEN 'SEGREGATION' THEN 'Chưa có chứng cứ liên kết trực tiếp để đánh giá cách phân khu và kiểm soát nhiễm chéo trong phạm vi hồ sơ.'
    WHEN 'CLEANING_CONTROL' THEN 'Chưa có chứng cứ liên kết trực tiếp về phương pháp, tần suất, trách nhiệm và ghi chép kiểm soát vệ sinh.'
    WHEN 'OPERATION_RECORDS' THEN 'Chưa có dữ liệu cấu trúc được liên kết về ghi chép vận hành, điều kiện bảo quản hoặc thời gian lưu trữ.'
    WHEN 'FIELD_VERIFICATION' THEN 'Nội dung liên quan điều kiện thực tế phải được đoàn hoặc người có thẩm quyền kiểm tra; hồ sơ giấy không thay thế xác minh tại cơ sở.'
    ELSE 'Cần công chức rà soát chứng cứ và căn cứ trước khi đưa ra kết luận.'
  END,
  'Quyết định này chỉ mô tả tình trạng chứng cứ và bước xử lý tiếp theo trong hồ sơ; không xác nhận điều kiện thực tế và không kết luận cơ sở đủ điều kiện ATTP.',
  CASE WHEN sfa.factor_code = 'CONDITION_REQUIREMENTS'
       THEN 'Chưa có căn cứ kỹ thuật/pháp lý cụ thể được xác minh cho từng nhóm sản phẩm'
       ELSE NULL
  END,
  CASE WHEN sfa.factor_code = 'CONDITION_REQUIREMENTS'
       THEN 'NOT_VERIFIED'
       ELSE 'NOT_APPLICABLE'
  END
FROM public.storage_factor_assessments sfa
JOIN public.storage_design_assessments sda
  ON sda.id = sfa.storage_design_assessment_id
WHERE sda.id = 'e5fe78f1-9157-4742-aa1c-7761b43f2d4c'::uuid
AND NOT EXISTS (
  SELECT 1
  FROM public.storage_factor_review_decisions d
  WHERE d.storage_factor_assessment_id = sfa.id
);
