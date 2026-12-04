
COMMENT ON TABLE public.storage_factor_review_transition_log IS
  'Nhật ký đề xuất thay đổi kết quả yếu tố đánh giá. Phục vụ công chức trực tiếp thẩm định; không bắt buộc quy trình phê duyệt lãnh đạo để xem hoặc phân tích hồ sơ. Kết quả chính thức do người có trách nhiệm theo quy trình nghiệp vụ quyết định.';

COMMENT ON FUNCTION public.propose_storage_factor_result(uuid,text,text,uuid[],uuid) IS
  'Ghi nhận đề xuất thay đổi kết quả để công chức trực tiếp thẩm định xem xét. Không tự thay đổi kết quả hiện hành. Không yêu cầu cấp lãnh đạo phê duyệt để sử dụng chức năng phân tích.';

COMMENT ON FUNCTION public.approve_storage_factor_transition(uuid) IS
  'Hàm phê duyệt tùy chọn còn lưu trong hệ thống; không phải bước bắt buộc của quy trình công chức trực tiếp thẩm định.';

COMMENT ON FUNCTION public.apply_approved_storage_factor_transition(uuid) IS
  'Hàm áp dụng đề xuất đã được phê duyệt theo cơ chế quản trị tùy chọn; không phải bước bắt buộc của quy trình công chức trực tiếp thẩm định.';

CREATE OR REPLACE FUNCTION public.propose_storage_factor_result(
  p_storage_factor_assessment_id uuid,
  p_proposed_result text,
  p_transition_reason_vi text,
  p_evidence_review_ids uuid[] DEFAULT '{}',
  p_decision_record_id uuid DEFAULT NULL
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  v_current_result text;
  v_log_id uuid;
BEGIN
  IF p_proposed_result NOT IN ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG') THEN
    RAISE EXCEPTION 'Trạng thái đề xuất không hợp lệ';
  END IF;

  IF p_transition_reason_vi IS NULL OR length(trim(p_transition_reason_vi)) = 0 THEN
    RAISE EXCEPTION 'Phải nêu lý do đề xuất';
  END IF;

  SELECT result
    INTO v_current_result
  FROM public.storage_factor_assessments
  WHERE id = p_storage_factor_assessment_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Không tìm thấy yếu tố đánh giá';
  END IF;

  IF p_proposed_result IN ('DAT','KHONG_DAT') THEN
    IF p_decision_record_id IS NULL OR NOT EXISTS (
      SELECT 1
      FROM public.storage_factor_review_decisions d
      WHERE d.id = p_decision_record_id
        AND d.storage_factor_assessment_id = p_storage_factor_assessment_id
        AND d.basis_status = 'VERIFIED'
        AND (
          (p_proposed_result = 'DAT' AND d.decision_code = 'EVIDENCE_SUPPORTS')
          OR
          (p_proposed_result = 'KHONG_DAT' AND d.decision_code = 'EVIDENCE_CONTRADICTS')
        )
    ) THEN
      RAISE EXCEPTION 'Đề xuất DAT/KHONG_DAT cần căn cứ VERIFIED và quyết định rà soát phù hợp';
    END IF;
  END IF;

  IF cardinality(COALESCE(p_evidence_review_ids, '{}')) > 0 AND EXISTS (
    SELECT 1
    FROM unnest(p_evidence_review_ids) AS input_id
    WHERE NOT EXISTS (
      SELECT 1 FROM public.storage_factor_evidence_reviews er
      WHERE er.id = input_id
        AND er.storage_factor_assessment_id = p_storage_factor_assessment_id
    )
  ) THEN
    RAISE EXCEPTION 'Danh sách rà soát chứng cứ chứa bản ghi không thuộc yếu tố này';
  END IF;

  INSERT INTO public.storage_factor_review_transition_log (
    storage_factor_assessment_id, prior_result, proposed_result,
    transition_reason_vi, evidence_review_ids, decision_record_id,
    actor_user_id, actor_role, human_approved
  )
  VALUES (
    p_storage_factor_assessment_id, v_current_result, p_proposed_result,
    trim(p_transition_reason_vi), COALESCE(p_evidence_review_ids, '{}'),
    p_decision_record_id, auth.uid(), 'SYSTEM_DRAFT', false
  )
  RETURNING id INTO v_log_id;

  RETURN v_log_id;
END;
$$;

REVOKE ALL ON FUNCTION public.propose_storage_factor_result(uuid,text,text,uuid[],uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.propose_storage_factor_result(uuid,text,text,uuid[],uuid) TO authenticated;
