
CREATE OR REPLACE VIEW public.assessment_run_summary_v1
WITH (security_invoker = true)
AS
SELECT
  c.case_code,
  cv.id AS case_version_id,
  cv.version_no AS case_version_no,
  ar.id AS assessment_run_id,
  ar.run_code,
  ar.status AS assessment_run_status,
  ar.started_at,
  ar.completed_at,
  COALESCE(qs.question_count, 0) AS question_count,
  COALESCE(qs.blocked_question_count, 0) AS blocked_question_count,
  COALESCE(qs.needs_review_question_count, 0) AS needs_review_question_count,
  COALESCE(qs.ready_question_count, 0) AS ready_question_count,
  COALESCE(fs.finding_count, 0) AS finding_count,
  COALESCE(fs.findings_without_support_links, 0) AS findings_without_support_links,
  COALESCE(fs.findings_with_pending_support_review, 0) AS findings_with_pending_support_review,
  COALESCE(gs.gate_count, 0) AS gate_count,
  COALESCE(gs.gates_without_sufficient_basis, 0) AS gates_without_sufficient_basis,
  COALESCE(gs.gate_results, '[]'::jsonb) AS gate_results,
  CASE
    WHEN COALESCE(qs.blocked_question_count, 0) > 0
      OR COALESCE(gs.gates_without_sufficient_basis, 0) > 0
      THEN 'CAN_BO_SUNG_CAN_CU_HOAC_DU_LIEU'
    WHEN COALESCE(qs.needs_review_question_count, 0) > 0
      OR COALESCE(fs.findings_without_support_links, 0) > 0
      OR COALESCE(fs.findings_with_pending_support_review, 0) > 0
      THEN 'CAN_CONG_CHUC_RASOAT'
    WHEN COALESCE(qs.question_count, 0) = 0
      THEN 'CHUA_CO_CAU_HOI_THAM_DINH'
    ELSE 'CAN_DANH_GIA_KET_QUA_CO_GIOI_HAN'
  END AS suggested_next_action,
  'Đây là tổng hợp tiến độ phân tích hồ sơ; không phải kết luận cơ sở đủ điều kiện ATTP.'::text
    AS interpretation_limit
FROM public.assessment_runs ar
JOIN public.case_versions cv ON cv.id = ar.case_version_id
JOIN public.cases c ON c.id = cv.case_id
LEFT JOIN LATERAL (
  SELECT
    count(*)::integer AS question_count,
    count(*) FILTER (WHERE q.status = 'BLOCKED')::integer AS blocked_question_count,
    count(*) FILTER (WHERE q.status = 'NEEDS_REVIEW')::integer AS needs_review_question_count,
    count(*) FILTER (WHERE q.status = 'READY')::integer AS ready_question_count
  FROM public.assessment_questions q
  WHERE q.assessment_run_id = ar.id
) qs ON true
LEFT JOIN LATERAL (
  SELECT
    count(DISTINCT f.id)::integer AS finding_count,
    count(DISTINCT f.id) FILTER (
      WHERE NOT EXISTS (
        SELECT 1 FROM public.finding_support_links l
        WHERE l.finding_id = f.id
      )
    )::integer AS findings_without_support_links,
    count(DISTINCT f.id) FILTER (
      WHERE EXISTS (
        SELECT 1 FROM public.finding_support_links l
        WHERE l.finding_id = f.id
          AND l.review_status = 'NEEDS_REVIEW'
      )
    )::integer AS findings_with_pending_support_review
  FROM public.findings f
  JOIN public.assessment_questions q ON q.id = f.assessment_question_id
  WHERE q.assessment_run_id = ar.id
) fs ON true
LEFT JOIN LATERAL (
  SELECT
    count(*)::integer AS gate_count,
    count(*) FILTER (
      WHERE g.result IN ('CHUA_DU_CAN_CU', 'CAN_XAC_MINH')
    )::integer AS gates_without_sufficient_basis,
    jsonb_agg(jsonb_build_object(
      'gate_code', g.gate_code,
      'result', g.result,
      'explanation_vi', g.explanation_vi
    ) ORDER BY g.gate_code) AS gate_results
  FROM public.dossier_gate_results g
  WHERE g.assessment_run_id = ar.id
) gs ON true;

REVOKE ALL ON public.assessment_run_summary_v1 FROM anon;
GRANT SELECT ON public.assessment_run_summary_v1 TO authenticated;
