
CREATE TABLE IF NOT EXISTS public.finding_support_link_review_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  finding_support_link_id uuid NOT NULL REFERENCES public.finding_support_links(id),
  decision_code text NOT NULL CHECK (
    decision_code = ANY (ARRAY[
      'ACCEPT_SCOPE',
      'ACCEPT_PARTIAL_SCOPE',
      'MARK_CONTRADICTION',
      'MARK_NOT_RELEVANT',
      'REQUEST_BETTER_EVIDENCE'
    ])
  ),
  review_reason_vi text NOT NULL CHECK (length(trim(review_reason_vi)) > 0),
  verified_scope_vi text NOT NULL CHECK (length(trim(verified_scope_vi)) > 0),
  verified_limitation_vi text NOT NULL CHECK (length(trim(verified_limitation_vi)) > 0),
  reviewer_user_id uuid REFERENCES auth.users(id),
  reviewer_role text NOT NULL CHECK (reviewer_role = ANY (ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI'])),
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.finding_support_link_review_events ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.finding_support_link_review_events FROM anon, authenticated;
GRANT SELECT ON public.finding_support_link_review_events TO authenticated;

DROP POLICY IF EXISTS finding_support_link_review_events_staff_select
ON public.finding_support_link_review_events;

CREATE POLICY finding_support_link_review_events_staff_select
ON public.finding_support_link_review_events
FOR SELECT TO authenticated
USING (public.has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']::text[]));

CREATE OR REPLACE VIEW public.finding_support_link_review_work_v1
WITH (security_invoker = true)
AS
SELECT
  l.id AS finding_support_link_id,
  c.case_code,
  cv.version_no AS case_version_no,
  ar.run_code,
  q.question_code,
  f.id AS finding_id,
  f.finding_type,
  f.finding_text_vi,
  l.relation AS proposed_relation,
  l.scope_of_support_vi AS proposed_scope_vi,
  l.limitation_vi AS proposed_limitation_vi,
  l.review_status,
  l.created_at AS link_created_at,
  COALESCE(ev.evidence_items, '[]'::jsonb) AS evidence_items,
  COALESCE(cl.claims, '[]'::jsonb) AS claims,
  COALESCE(sf.supported_facts, '[]'::jsonb) AS supported_facts,
  COALESCE(rev.review_event_count, 0) AS review_event_count,
  COALESCE(rev.latest_review_event, '{}'::jsonb) AS latest_review_event
FROM public.finding_support_links l
JOIN public.findings f ON f.id = l.finding_id
JOIN public.assessment_questions q ON q.id = f.assessment_question_id
JOIN public.assessment_runs ar ON ar.id = q.assessment_run_id
JOIN public.case_versions cv ON cv.id = ar.case_version_id
JOIN public.cases c ON c.id = cv.case_id
LEFT JOIN LATERAL (
  SELECT jsonb_agg(jsonb_build_object(
    'id', e.id,
    'source_name', e.source_name,
    'evidence_type', e.evidence_type,
    'scope_of_support', e.scope_of_support,
    'scope_limitation', e.scope_limitation,
    'status', e.status
  )) AS evidence_items
  FROM public.evidence_items e
  WHERE e.id = l.evidence_item_id
) ev ON true
LEFT JOIN LATERAL (
  SELECT jsonb_agg(jsonb_build_object(
    'id', clm.id,
    'predicate', clm.predicate,
    'value_text', clm.value_text,
    'value_numeric', clm.value_numeric,
    'unit', clm.unit,
    'semantic_origin', clm.semantic_origin,
    'status', clm.status
  )) AS claims
  FROM public.claims clm
  WHERE clm.id = l.claim_id
) cl ON true
LEFT JOIN LATERAL (
  SELECT jsonb_agg(jsonb_build_object(
    'id', s.id,
    'fact_type', s.fact_type,
    'target_type', s.target_type,
    'value_text', s.value_text,
    'value_numeric', s.value_numeric,
    'unit', s.unit,
    'derivation_type', s.derivation_type,
    'limitation', s.limitation
  )) AS supported_facts
  FROM public.supported_facts s
  WHERE s.id = l.supported_fact_id
) sf ON true
LEFT JOIN LATERAL (
  SELECT
    count(*)::integer AS review_event_count,
    (jsonb_agg(jsonb_build_object(
      'decision_code', e.decision_code,
      'review_reason_vi', e.review_reason_vi,
      'verified_scope_vi', e.verified_scope_vi,
      'verified_limitation_vi', e.verified_limitation_vi,
      'reviewer_role', e.reviewer_role,
      'created_at', e.created_at
    ) ORDER BY e.created_at DESC))[1] AS latest_review_event
  FROM public.finding_support_link_review_events e
  WHERE e.finding_support_link_id = l.id
) rev ON true;

REVOKE ALL ON public.finding_support_link_review_work_v1 FROM anon;
GRANT SELECT ON public.finding_support_link_review_work_v1 TO authenticated;
