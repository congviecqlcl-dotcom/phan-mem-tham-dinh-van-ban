
CREATE TABLE IF NOT EXISTS public.storage_factor_evidence_reviews (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  storage_factor_assessment_id uuid NOT NULL
    REFERENCES public.storage_factor_assessments(id) ON DELETE RESTRICT,
  evidence_item_id uuid NULL
    REFERENCES public.evidence_items(id) ON DELETE RESTRICT,
  supported_fact_id uuid NULL
    REFERENCES public.supported_facts(id) ON DELETE RESTRICT,
  review_status text NOT NULL CHECK (
    review_status IN (
      'SUPPORTS',
      'PARTIAL_SUPPORT',
      'CONTRADICTS',
      'NOT_RELEVANT',
      'NO_RELEVANT_STRUCTURED_EVIDENCE'
    )
  ),
  evidence_scope_note_vi text NOT NULL,
  reviewer_follow_up_vi text,
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT storage_factor_evidence_reviews_source_check
    CHECK (evidence_item_id IS NOT NULL OR supported_fact_id IS NOT NULL
      OR review_status = 'NO_RELEVANT_STRUCTURED_EVIDENCE'),
  CONSTRAINT storage_factor_evidence_reviews_unique
    UNIQUE (storage_factor_assessment_id, evidence_item_id, supported_fact_id, review_status)
);

ALTER TABLE public.storage_factor_evidence_reviews ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.storage_factor_evidence_reviews FROM anon, authenticated;
GRANT SELECT ON public.storage_factor_evidence_reviews TO authenticated;

DROP POLICY IF EXISTS storage_factor_evidence_reviews_staff_select
  ON public.storage_factor_evidence_reviews;
CREATE POLICY storage_factor_evidence_reviews_staff_select
  ON public.storage_factor_evidence_reviews
  FOR SELECT TO authenticated
  USING (public.has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']));

CREATE INDEX IF NOT EXISTS idx_storage_factor_evidence_reviews_factor
  ON public.storage_factor_evidence_reviews (storage_factor_assessment_id);
CREATE INDEX IF NOT EXISTS idx_storage_factor_evidence_reviews_evidence
  ON public.storage_factor_evidence_reviews (evidence_item_id);

INSERT INTO public.storage_factor_evidence_reviews
  (storage_factor_assessment_id, evidence_item_id, supported_fact_id,
   review_status, evidence_scope_note_vi, reviewer_follow_up_vi)
SELECT
  sfa.id,
  NULL,
  NULL,
  'NO_RELEVANT_STRUCTURED_EVIDENCE',
  'Trong dữ liệu có cấu trúc hiện được liên kết với yếu tố này, chưa có chứng cứ hoặc sự kiện hỗ trợ trực tiếp được gắn vào. Điều này không khẳng định hồ sơ gốc không có tài liệu liên quan; cần rà soát bản gốc và lập liên kết sau khi xác định đúng phạm vi chứng minh.',
  CASE sfa.factor_code
    WHEN 'PRODUCT_SCOPE' THEN 'Làm rõ nhóm thực phẩm thuộc phạm vi đề nghị và nhóm thực phẩm thực tế được mô tả.'
    WHEN 'ZONE_LAYOUT' THEN 'Đối chiếu sơ đồ/mô tả khu vực với vị trí dự kiến bảo quản từng nhóm thực phẩm.'
    WHEN 'EQUIPMENT_IDENTITY' THEN 'Đối chiếu hồ sơ gốc về thiết bị, model và thông số nhận diện.'
    WHEN 'CAPACITY_MATCH' THEN 'Thu thập sức chứa sử dụng được và lượng hàng tối đa dự kiến lưu trữ.'
    WHEN 'CONDITION_REQUIREMENTS' THEN 'Xác định yêu cầu bảo quản có căn cứ cho từng nhóm sản phẩm; không tự đặt ngưỡng nhiệt độ hoặc độ ẩm.'
    WHEN 'SEGREGATION' THEN 'Rà soát mô tả phân khu và biện pháp ngăn ngừa nhiễm chéo.'
    WHEN 'CLEANING_CONTROL' THEN 'Rà soát quy trình, tần suất, người thực hiện và hồ sơ kiểm soát vệ sinh.'
    WHEN 'OPERATION_RECORDS' THEN 'Kiểm tra hồ sơ theo dõi điều kiện vận hành và thời gian bảo quản nếu có.'
    WHEN 'FIELD_VERIFICATION' THEN 'Đưa nội dung cần đối chiếu thực tế vào danh mục làm việc của đoàn/người có thẩm quyền.'
    ELSE 'Công chức rà soát tài liệu gốc và xác định chứng cứ phù hợp.'
  END
FROM public.storage_factor_assessments sfa
JOIN public.storage_design_assessments sda
  ON sda.id = sfa.storage_design_assessment_id
WHERE sda.id = 'e5fe78f1-9157-4742-aa1c-7761b43f2d4c'::uuid
ON CONFLICT (storage_factor_assessment_id, evidence_item_id, supported_fact_id, review_status)
DO NOTHING;
