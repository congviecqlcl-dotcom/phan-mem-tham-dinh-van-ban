
CREATE OR REPLACE FUNCTION public.approve_storage_factor_transition(
  p_transition_log_id uuid
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  v_user_id uuid;
  v_log public.storage_factor_review_transition_log%ROWTYPE;
BEGIN
  v_user_id := auth.uid();

  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Cần đăng nhập để phê duyệt';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM public.app_users au
    WHERE au.user_id = v_user_id
      AND au.is_active = true
  ) THEN
    RAISE EXCEPTION 'Tài khoản chưa được kích hoạt hoặc không được đăng ký trong hệ thống';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM public.user_roles ur
    WHERE ur.user_id = v_user_id
      AND ur.role_code IN ('LANH_DAO','QUAN_TRI')
  ) THEN
    RAISE EXCEPTION 'Chỉ lãnh đạo hoặc quản trị viên được phê duyệt đề xuất này';
  END IF;

  SELECT *
    INTO v_log
  FROM public.storage_factor_review_transition_log
  WHERE id = p_transition_log_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Không tìm thấy đề xuất trạng thái';
  END IF;

  IF v_log.human_approved THEN
    RAISE EXCEPTION 'Đề xuất này đã được phê duyệt';
  END IF;

  IF v_log.proposed_result IN ('DAT','KHONG_DAT') THEN
    IF v_log.decision_record_id IS NULL OR NOT EXISTS (
      SELECT 1
      FROM public.storage_factor_review_decisions d
      WHERE d.id = v_log.decision_record_id
        AND d.storage_factor_assessment_id = v_log.storage_factor_assessment_id
        AND d.basis_status = 'VERIFIED'
        AND d.decision_code IN ('EVIDENCE_SUPPORTS','EVIDENCE_CONTRADICTS')
    ) THEN
      RAISE EXCEPTION 'Không thể phê duyệt DAT/KHONG_DAT khi thiếu quyết định rà soát với căn cứ VERIFIED';
    END IF;
  END IF;

  UPDATE public.storage_factor_review_transition_log
  SET human_approved = true,
      approved_by_user_id = v_user_id,
      approved_at = now()
  WHERE id = p_transition_log_id;

  RETURN p_transition_log_id;
END;
$$;

REVOKE ALL ON FUNCTION public.approve_storage_factor_transition(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.approve_storage_factor_transition(uuid) TO authenticated;

CREATE OR REPLACE FUNCTION public.apply_approved_storage_factor_transition(
  p_transition_log_id uuid
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  v_user_id uuid;
  v_log public.storage_factor_review_transition_log%ROWTYPE;
  v_current_result text;
BEGIN
  v_user_id := auth.uid();

  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Cần đăng nhập để áp dụng kết quả đã phê duyệt';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.app_users au
    WHERE au.user_id = v_user_id AND au.is_active = true
  ) THEN
    RAISE EXCEPTION 'Tài khoản chưa được kích hoạt hoặc không được đăng ký trong hệ thống';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.user_roles ur
    WHERE ur.user_id = v_user_id
      AND ur.role_code IN ('LANH_DAO','QUAN_TRI')
  ) THEN
    RAISE EXCEPTION 'Chỉ lãnh đạo hoặc quản trị viên được áp dụng kết quả đã phê duyệt';
  END IF;

  SELECT * INTO v_log
  FROM public.storage_factor_review_transition_log
  WHERE id = p_transition_log_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Không tìm thấy đề xuất trạng thái';
  END IF;

  IF NOT v_log.human_approved OR v_log.approved_by_user_id IS NULL OR v_log.approved_at IS NULL THEN
    RAISE EXCEPTION 'Đề xuất chưa được phê duyệt';
  END IF;

  IF v_log.approved_by_user_id <> v_user_id THEN
    RAISE EXCEPTION 'Chỉ người đã phê duyệt đề xuất này mới được áp dụng; nếu cần thay đổi, hãy tạo quy trình phê duyệt mới';
  END IF;

  IF v_log.proposed_result IN ('DAT','KHONG_DAT') THEN
    IF v_log.decision_record_id IS NULL OR NOT EXISTS (
      SELECT 1
      FROM public.storage_factor_review_decisions d
      WHERE d.id = v_log.decision_record_id
        AND d.storage_factor_assessment_id = v_log.storage_factor_assessment_id
        AND d.basis_status = 'VERIFIED'
        AND d.decision_code IN ('EVIDENCE_SUPPORTS','EVIDENCE_CONTRADICTS')
    ) THEN
      RAISE EXCEPTION 'Căn cứ VERIFIED không hợp lệ hoặc không còn phù hợp';
    END IF;
  END IF;

  SELECT result INTO v_current_result
  FROM public.storage_factor_assessments
  WHERE id = v_log.storage_factor_assessment_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Không tìm thấy yếu tố đánh giá';
  END IF;

  IF v_current_result IS DISTINCT FROM v_log.prior_result THEN
    RAISE EXCEPTION 'Kết quả hiện hành đã thay đổi sau khi lập đề xuất; cần lập đề xuất mới';
  END IF;

  UPDATE public.storage_factor_assessments
  SET result = v_log.proposed_result,
      updated_at = now()
  WHERE id = v_log.storage_factor_assessment_id;

  RETURN p_transition_log_id;
END;
$$;

REVOKE ALL ON FUNCTION public.apply_approved_storage_factor_transition(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.apply_approved_storage_factor_transition(uuid) TO authenticated;

COMMENT ON FUNCTION public.apply_approved_storage_factor_transition(uuid) IS
  'Chỉ áp dụng đề xuất đã được phê duyệt bởi lãnh đạo/quản trị viên; kiểm tra căn cứ VERIFIED cho DAT/KHONG_DAT và phát hiện kết quả cũ đã thay đổi. Việc áp dụng trạng thái không thay thế kết luận pháp lý cuối cùng về điều kiện ATTP.';
