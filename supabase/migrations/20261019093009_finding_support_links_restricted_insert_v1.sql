
REVOKE ALL ON TABLE public.finding_support_links FROM anon;
REVOKE INSERT, UPDATE, DELETE ON TABLE public.finding_support_links FROM authenticated;
GRANT SELECT ON TABLE public.finding_support_links TO authenticated;
GRANT INSERT ON TABLE public.finding_support_links TO authenticated;

DROP POLICY IF EXISTS finding_support_links_staff_insert ON public.finding_support_links;

CREATE POLICY finding_support_links_staff_insert
ON public.finding_support_links
FOR INSERT
TO authenticated
WITH CHECK (
  public.has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']::text[])
  AND review_status = 'NEEDS_REVIEW'
  AND reviewed_at IS NULL
  AND length(trim(scope_of_support_vi)) > 0
  AND length(trim(limitation_vi)) > 0
  AND (
    evidence_item_id IS NOT NULL
    OR claim_id IS NOT NULL
    OR supported_fact_id IS NOT NULL
  )
  AND EXISTS (
    SELECT 1
    FROM public.findings f
    JOIN public.assessment_questions q ON q.id = f.assessment_question_id
    JOIN public.assessment_runs ar ON ar.id = q.assessment_run_id
    WHERE f.id = finding_support_links.finding_id
      AND ar.case_version_id = (
        SELECT ar2.case_version_id
        FROM public.findings f2
        JOIN public.assessment_questions q2 ON q2.id = f2.assessment_question_id
        JOIN public.assessment_runs ar2 ON ar2.id = q2.assessment_run_id
        WHERE f2.id = finding_support_links.finding_id
      )
  )
  AND (
    evidence_item_id IS NULL
    OR EXISTS (
      SELECT 1 FROM public.evidence_items e
      JOIN public.assessment_runs ar ON ar.case_version_id = e.case_version_id
      JOIN public.assessment_questions q ON q.assessment_run_id = ar.id
      JOIN public.findings f ON f.assessment_question_id = q.id
      WHERE e.id = finding_support_links.evidence_item_id
        AND f.id = finding_support_links.finding_id
    )
  )
  AND (
    claim_id IS NULL
    OR EXISTS (
      SELECT 1 FROM public.claims c
      JOIN public.assessment_runs ar ON ar.case_version_id = c.case_version_id
      JOIN public.assessment_questions q ON q.assessment_run_id = ar.id
      JOIN public.findings f ON f.assessment_question_id = q.id
      WHERE c.id = finding_support_links.claim_id
        AND f.id = finding_support_links.finding_id
    )
  )
  AND (
    supported_fact_id IS NULL
    OR EXISTS (
      SELECT 1 FROM public.supported_facts sf
      JOIN public.assessment_runs ar ON ar.case_version_id = sf.case_version_id
      JOIN public.assessment_questions q ON q.assessment_run_id = ar.id
      JOIN public.findings f ON f.assessment_question_id = q.id
      WHERE sf.id = finding_support_links.supported_fact_id
        AND f.id = finding_support_links.finding_id
    )
  )
);
