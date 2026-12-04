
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

COMMENT ON FUNCTION public.approve_storage_factor_transition(uuid) IS
  'Xác thực người phê duyệt bằng auth.uid(), tài khoản đang hoạt động và vai trò LANH_DAO/QUAN_TRI. Chỉ đánh dấu phê duyệt đề xuất; không tự cập nhật kết quả đánh giá hiện hành.';
