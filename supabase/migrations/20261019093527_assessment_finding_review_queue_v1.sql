
CREATE OR REPLACE VIEW public.assessment_finding_review_queue_v1
WITH (security_invoker = true)
AS
SELECT
  c.case_code,
  cv.version_no AS case_version_no,
  ar.run_code,
  ar.status AS assessment_run_status,
  q.question_code,
  q.question_text_vi,
  q.status AS question_status,
  f.id AS finding_id,
  f.finding_type,
  f.finding_text_vi,
  COALESCE(linked.link_count, 0) AS support_link_count,
  COALESCE(linked.pending_review_count, 0) AS pending_review_count,
  COALESCE(linked.reviewed_count, 0) AS reviewed_count,
  COALESCE(linked.support_links, '[]'::jsonb) AS support_links,
  CASE
    WHEN COALESCE(linked.link_count, 0) = 0 THEN 'CHUA_GAN_CHUNG_CU_CU_THE'
    WHEN COALESCE(linked.pending_review_count, 0) > 0 THEN 'LIEN_KET_CHUA_DUOC_RASOAT'
    ELSE 'DA_CO_LIEN_KET_CAN_DANH_GIA_PHAM_VI'
  END AS traceability_status,
  f.created_at AS finding_created_at
FROM public.findings f
JOIN public.assessment_questions q ON q.id = f.assessment_question_id
JOIN public.assessment_runs ar ON ar.id = q.assessment_run_id
JOIN public.case_versions cv ON cv.id = ar.case_version_id
JOIN public.cases c ON c.id = cv.case_id
LEFT JOIN LATERAL (
  SELECT
    count(*)::integer AS link_count,
    count(*) FILTER (WHERE l.review_status = 'NEEDS_REVIEW')::integer AS pending_review_count,
    count(*) FILTER (WHERE l.review_status = 'REVIEWED')::integer AS reviewed_count,
    jsonb_agg(
      jsonb_build_object(
        'link_id', l.id,
        'relation', l.relation,
        'evidence_item_id', l.evidence_item_id,
        'claim_id', l.claim_id,
        'supported_fact_id', l.supported_fact_id,
        'scope_of_support_vi', l.scope_of_support_vi,
        'limitation_vi', l.limitation_vi,
        'review_status', l.review_status,
        'created_at', l.created_at
      ) ORDER BY l.created_at
    ) AS support_links
  FROM public.finding_support_links l
  WHERE l.finding_id = f.id
) linked ON true;

REVOKE ALL ON public.assessment_finding_review_queue_v1 FROM anon;
GRANT SELECT ON public.assessment_finding_review_queue_v1 TO authenticated;
