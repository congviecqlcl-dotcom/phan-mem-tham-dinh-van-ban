
CREATE TABLE IF NOT EXISTS public.storage_factor_review_transition_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  storage_factor_assessment_id uuid NOT NULL
    REFERENCES public.storage_factor_assessments(id) ON DELETE RESTRICT,
  prior_result text CHECK (
    prior_result IS NULL OR prior_result IN ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG')
  ),
  proposed_result text NOT NULL CHECK (
    proposed_result IN ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG')
  ),
  transition_reason_vi text NOT NULL,
  evidence_review_ids uuid[] NOT NULL DEFAULT '{}',
  decision_record_id uuid REFERENCES public.storage_factor_review_decisions(id) ON DELETE RESTRICT,
  actor_user_id uuid,
  actor_role text NOT NULL CHECK (actor_role IN ('CONG_CHUC','LANH_DAO','QUAN_TRI','SYSTEM_DRAFT')),
  human_approved boolean NOT NULL DEFAULT false,
  approved_by_user_id uuid,
  approved_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now(),
  CHECK (
    (human_approved = false AND approved_by_user_id IS NULL AND approved_at IS NULL)
    OR
    (human_approved = true AND approved_by_user_id IS NOT NULL AND approved_at IS NOT NULL)
  )
);

ALTER TABLE public.storage_factor_review_transition_log ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.storage_factor_review_transition_log FROM anon, authenticated;
GRANT SELECT ON public.storage_factor_review_transition_log TO authenticated;

DROP POLICY IF EXISTS storage_factor_review_transition_log_staff_select
  ON public.storage_factor_review_transition_log;
CREATE POLICY storage_factor_review_transition_log_staff_select
  ON public.storage_factor_review_transition_log
  FOR SELECT TO authenticated
  USING (public.has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']));

CREATE INDEX IF NOT EXISTS idx_storage_factor_transition_factor
  ON public.storage_factor_review_transition_log (storage_factor_assessment_id, created_at DESC);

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
  v_factor_code text;
BEGIN
  IF p_proposed_result NOT IN ('DAT','KHONG_DAT','CHUA_DU_CAN_CU','CAN_XAC_MINH','KHONG_AP_DUNG') THEN
    RAISE EXCEPTION 'Trạng thái đề xuất không hợp lệ';
  END IF;

  IF p_transition_reason_vi IS NULL OR length(trim(p_transition_reason_vi)) = 0 THEN
    RAISE EXCEPTION 'Phải nêu lý do đề xuất';
  END IF;

  SELECT result, factor_code
    INTO v_current_result, v_factor_code
  FROM public.storage_factor_assessments
  WHERE id = p_storage_factor_assessment_id
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Không tìm thấy yếu tố đánh giá';
  END IF;

  IF p_proposed_result IN ('DAT','KHONG_DAT') THEN
    IF p_decision_record_id IS NULL THEN
      RAISE EXCEPTION 'Đề xuất DAT/KHONG_DAT cần bản ghi quyết định rà soát';
    END IF;

    IF NOT EXISTS (
      SELECT 1
      FROM public.storage_factor_review_decisions d
      WHERE d.id = p_decision_record_id
        AND d.storage_factor_assessment_id = p_storage_factor_assessment_id
        AND d.basis_status = 'VERIFIED'
        AND d.decision_code IN ('EVIDENCE_SUPPORTS','EVIDENCE_CONTRADICTS')
    ) THEN
      RAISE EXCEPTION 'Chưa có quyết định rà soát phù hợp với căn cứ VERIFIED';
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
    actor_role, human_approved
  )
  VALUES (
    p_storage_factor_assessment_id, v_current_result, p_proposed_result,
    trim(p_transition_reason_vi), COALESCE(p_evidence_review_ids, '{}'),
    p_decision_record_id, 'SYSTEM_DRAFT', false
  )
  RETURNING id INTO v_log_id;

  RETURN v_log_id;
END;
$$;

REVOKE ALL ON FUNCTION public.propose_storage_factor_result(uuid,text,text,uuid[],uuid) FROM PUBLIC, anon, authenticated;
COMMENT ON FUNCTION public.propose_storage_factor_result(uuid,text,text,uuid[],uuid) IS
  'Chỉ ghi nhận đề xuất trạng thái vào nhật ký; không tự cập nhật kết quả đánh giá và không thay thế phê duyệt của công chức.';
