
CREATE OR REPLACE FUNCTION public.record_finding_support_link_review(
  p_link_id uuid,
  p_decision_code text,
  p_review_reason_vi text,
  p_verified_scope_vi text,
  p_verified_limitation_vi text
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_user_id uuid;
  v_role text;
  v_event_id uuid;
  v_status text;
BEGIN
  v_user_id := auth.uid();

  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'Cần đăng nhập để rà soát chứng cứ';
  END IF;

  SELECT ur.role_code
    INTO v_role
  FROM public.user_roles ur
  JOIN public.app_users au ON au.id = ur.user_id
  WHERE au.auth_user_id = v_user_id
    AND au.is_active = true
    AND ur.role_code = ANY (ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']::text[])
  ORDER BY CASE ur.role_code WHEN 'CONG_CHUC' THEN 1 WHEN 'LANH_DAO' THEN 2 ELSE 3 END
  LIMIT 1;

  IF v_role IS NULL THEN
    RAISE EXCEPTION 'Tài khoản chưa được cấp vai trò thẩm định hợp lệ';
  END IF;

  IF p_decision_code IS NULL OR p_decision_code <> ALL (ARRAY[
    'ACCEPT_SCOPE','ACCEPT_PARTIAL_SCOPE','MARK_CONTRADICTION',
    'MARK_NOT_RELEVANT','REQUEST_BETTER_EVIDENCE'
  ]::text[]) THEN
    RAISE EXCEPTION 'Mã kết quả rà soát không hợp lệ';
  END IF;

  IF length(trim(coalesce(p_review_reason_vi,''))) = 0
     OR length(trim(coalesce(p_verified_scope_vi,''))) = 0
     OR length(trim(coalesce(p_verified_limitation_vi,''))) = 0 THEN
    RAISE EXCEPTION 'Phải ghi lý do, phạm vi chứng minh và giới hạn chứng minh';
  END IF;

  SELECT l.review_status INTO v_status
  FROM public.finding_support_links l
  WHERE l.id = p_link_id;

  IF v_status IS NULL THEN
    RAISE EXCEPTION 'Không tìm thấy liên kết chứng cứ';
  END IF;

  INSERT INTO public.finding_support_link_review_events (
    finding_support_link_id, decision_code, review_reason_vi,
    verified_scope_vi, verified_limitation_vi, reviewer_user_id, reviewer_role
  ) VALUES (
    p_link_id, p_decision_code, trim(p_review_reason_vi),
    trim(p_verified_scope_vi), trim(p_verified_limitation_vi), v_user_id, v_role
  ) RETURNING id INTO v_event_id;

  IF p_decision_code = 'ACCEPT_SCOPE' THEN
    UPDATE public.finding_support_links
    SET review_status = 'REVIEWED',
        reviewed_at = now(),
        relation = 'SUPPORTS',
        scope_of_support_vi = trim(p_verified_scope_vi),
        limitation_vi = trim(p_verified_limitation_vi)
    WHERE id = p_link_id;
  ELSIF p_decision_code = 'ACCEPT_PARTIAL_SCOPE' THEN
    UPDATE public.finding_support_links
    SET review_status = 'REVIEWED',
        reviewed_at = now(),
        relation = 'PARTIAL_SUPPORT',
        scope_of_support_vi = trim(p_verified_scope_vi),
        limitation_vi = trim(p_verified_limitation_vi)
    WHERE id = p_link_id;
  ELSIF p_decision_code = 'MARK_CONTRADICTION' THEN
    UPDATE public.finding_support_links
    SET review_status = 'REVIEWED',
        reviewed_at = now(),
        relation = 'CONTRADICTS',
        scope_of_support_vi = trim(p_verified_scope_vi),
        limitation_vi = trim(p_verified_limitation_vi)
    WHERE id = p_link_id;
  ELSIF p_decision_code = 'MARK_NOT_RELEVANT' THEN
    UPDATE public.finding_support_links
    SET review_status = 'REJECTED',
        reviewed_at = now(),
        relation = 'NOT_RELEVANT',
        scope_of_support_vi = trim(p_verified_scope_vi),
        limitation_vi = trim(p_verified_limitation_vi)
    WHERE id = p_link_id;
  ELSE
    UPDATE public.finding_support_links
    SET review_status = 'NEEDS_REVIEW',
        reviewed_at = NULL,
        scope_of_support_vi = trim(p_verified_scope_vi),
        limitation_vi = trim(p_verified_limitation_vi)
    WHERE id = p_link_id;
  END IF;

  RETURN v_event_id;
END;
$$;

REVOKE ALL ON FUNCTION public.record_finding_support_link_review(uuid,text,text,text,text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.record_finding_support_link_review(uuid,text,text,text,text) TO authenticated;
