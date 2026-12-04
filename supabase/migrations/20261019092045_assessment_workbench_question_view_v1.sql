
CREATE OR REPLACE VIEW public.assessment_workbench_questions_v1
WITH (security_invoker = true)
AS
SELECT
  c.case_code,
  cv.id AS case_version_id,
  cv.version_no,
  ar.id AS assessment_run_id,
  ar.run_code,
  ar.status AS assessment_run_status,
  q.id AS assessment_question_id,
  q.question_code,
  q.question_text_vi,
  q.question_type,
  q.status AS question_status,
  COALESCE(fx.findings, '[]'::jsonb) AS findings,
  COALESCE(fx.finding_count, 0) AS finding_count,
  COALESCE(ev.evidence_count, 0) AS evidence_count,
  COALESCE(cl.claim_count, 0) AS claim_count,
  COALESCE(sf.supported_fact_count, 0) AS supported_fact_count,
  CASE
    WHEN q.status = 'BLOCKED' THEN 'CAN_BO_SUNG_CAN_CU_HOAC_DU_LIEU'
    WHEN q.status = 'NEEDS_REVIEW' THEN 'CAN_CONG_CHUC_XEM_XET'
    WHEN q.status = 'READY' THEN 'CO_THE_TIEP_TUC_DOI_CHIEU'
    ELSE 'CAN_KIEM_TRA_TRANG_THAI'
  END AS suggested_next_action
FROM public.assessment_questions q
JOIN public.assessment_runs ar ON ar.id = q.assessment_run_id
JOIN public.case_versions cv ON cv.id = ar.case_version_id
JOIN public.cases c ON c.id = cv.case_id
LEFT JOIN LATERAL (
  SELECT
    jsonb_agg(
      jsonb_build_object(
        'finding_id', f.id,
        'finding_type', f.finding_type,
        'finding_text_vi', f.finding_text_vi,
        'status', f.status,
        'created_at', f.created_at
      )
      ORDER BY f.created_at, f.id
    ) AS findings,
    count(*)::integer AS finding_count
  FROM public.findings f
  WHERE f.assessment_question_id = q.id
) fx ON true
LEFT JOIN LATERAL (
  SELECT count(*)::integer AS evidence_count
  FROM public.evidence_items e
  WHERE e.case_version_id = cv.id
) ev ON true
LEFT JOIN LATERAL (
  SELECT count(*)::integer AS claim_count
  FROM public.claims clm
  WHERE clm.case_version_id = cv.id
) cl ON true
LEFT JOIN LATERAL (
  SELECT count(*)::integer AS supported_fact_count
  FROM public.supported_facts s
  WHERE s.case_version_id = cv.id
) sf ON true;

REVOKE ALL ON public.assessment_workbench_questions_v1 FROM anon;
GRANT SELECT ON public.assessment_workbench_questions_v1 TO authenticated;

COMMENT ON VIEW public.assessment_workbench_questions_v1 IS
  'Bảng làm việc cho công chức: câu hỏi, trạng thái, phát hiện, số lượng dữ liệu và bước tiếp theo gợi ý. Không tự kết luận điều kiện ATTP; dùng security_invoker để tôn trọng RLS của bảng nguồn.';
