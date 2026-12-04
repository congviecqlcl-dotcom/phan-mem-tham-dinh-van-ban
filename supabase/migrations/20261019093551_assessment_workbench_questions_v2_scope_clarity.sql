
CREATE OR REPLACE VIEW public.assessment_workbench_questions_v2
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
  COALESCE(ev.case_version_evidence_count, 0) AS case_version_evidence_count,
  COALESCE(cl.case_version_claim_count, 0) AS case_version_claim_count,
  COALESCE(sf.case_version_supported_fact_count, 0) AS case_version_supported_fact_count,
  COALESCE(sl.question_support_link_count, 0) AS question_support_link_count,
  COALESCE(sl.question_pending_review_link_count, 0) AS question_pending_review_link_count,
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
    jsonb_agg(jsonb_build_object(
      'finding_id', f.id,
      'finding_type', f.finding_type,
      'finding_text_vi', f.finding_text_vi,
      'status', f.status,
      'created_at', f.created_at
    ) ORDER BY f.created_at, f.id) AS findings,
    count(*)::integer AS finding_count
  FROM public.findings f
  WHERE f.assessment_question_id = q.id
) fx ON true
LEFT JOIN LATERAL (
  SELECT count(*)::integer AS case_version_evidence_count
  FROM public.evidence_items e
  WHERE e.case_version_id = cv.id
) ev ON true
LEFT JOIN LATERAL (
  SELECT count(*)::integer AS case_version_claim_count
  FROM public.claims clm
  WHERE clm.case_version_id = cv.id
) cl ON true
LEFT JOIN LATERAL (
  SELECT count(*)::integer AS case_version_supported_fact_count
  FROM public.supported_facts s
  WHERE s.case_version_id = cv.id
) sf ON true
LEFT JOIN LATERAL (
  SELECT
    count(*)::integer AS question_support_link_count,
    count(*) FILTER (WHERE l.review_status = 'NEEDS_REVIEW')::integer AS question_pending_review_link_count
  FROM public.finding_support_links l
  JOIN public.findings f ON f.id = l.finding_id
  WHERE f.assessment_question_id = q.id
) sl ON true;

REVOKE ALL ON public.assessment_workbench_questions_v2 FROM anon;
GRANT SELECT ON public.assessment_workbench_questions_v2 TO authenticated;
