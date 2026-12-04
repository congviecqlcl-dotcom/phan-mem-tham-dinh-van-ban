
CREATE TABLE IF NOT EXISTS public.finding_support_links (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  finding_id uuid NOT NULL REFERENCES public.findings(id) ON DELETE RESTRICT,
  evidence_item_id uuid REFERENCES public.evidence_items(id) ON DELETE RESTRICT,
  claim_id uuid REFERENCES public.claims(id) ON DELETE RESTRICT,
  supported_fact_id uuid REFERENCES public.supported_facts(id) ON DELETE RESTRICT,
  method_version_id uuid REFERENCES public.method_versions(id) ON DELETE RESTRICT,
  rule_version_id uuid REFERENCES public.rule_versions(id) ON DELETE RESTRICT,
  relation text NOT NULL CHECK (
    relation IN ('SUPPORTS','PARTIAL_SUPPORT','CONTRADICTS','CONTEXT_ONLY','NOT_RELEVANT')
  ),
  scope_of_support_vi text NOT NULL,
  limitation_vi text NOT NULL,
  review_status text NOT NULL DEFAULT 'NEEDS_REVIEW' CHECK (
    review_status IN ('NEEDS_REVIEW','REVIEWED','REJECTED')
  ),
  created_at timestamptz NOT NULL DEFAULT now(),
  reviewed_at timestamptz,
  CONSTRAINT finding_support_links_source_check CHECK (
    evidence_item_id IS NOT NULL OR claim_id IS NOT NULL OR supported_fact_id IS NOT NULL
    OR method_version_id IS NOT NULL OR rule_version_id IS NOT NULL
  )
);

ALTER TABLE public.finding_support_links ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.finding_support_links FROM anon, authenticated;
GRANT SELECT ON public.finding_support_links TO authenticated;

DROP POLICY IF EXISTS finding_support_links_staff_select ON public.finding_support_links;
CREATE POLICY finding_support_links_staff_select
  ON public.finding_support_links
  FOR SELECT TO authenticated
  USING (public.has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']));

CREATE INDEX IF NOT EXISTS idx_finding_support_links_finding
  ON public.finding_support_links (finding_id);
CREATE INDEX IF NOT EXISTS idx_finding_support_links_evidence
  ON public.finding_support_links (evidence_item_id);
CREATE INDEX IF NOT EXISTS idx_finding_support_links_fact
  ON public.finding_support_links (supported_fact_id);

CREATE OR REPLACE VIEW public.assessment_finding_traceability_v1
WITH (security_invoker = true)
AS
SELECT
  c.case_code,
  ar.run_code,
  q.question_code,
  q.question_text_vi,
  q.status AS question_status,
  f.id AS finding_id,
  f.finding_type,
  f.finding_text_vi,
  f.status AS finding_status,
  COALESCE(sl.support_link_count, 0) AS support_link_count,
  COALESCE(sl.reviewed_link_count, 0) AS reviewed_link_count,
  COALESCE(sl.support_links, '[]'::jsonb) AS support_links,
  CASE
    WHEN COALESCE(sl.support_link_count, 0) = 0 THEN 'CHUA_GAN_CHUNG_CU_CU_THE'
    WHEN COALESCE(sl.reviewed_link_count, 0) < COALESCE(sl.support_link_count, 0) THEN 'LIEN_KET_CHUA_DUOC_RASOAT'
    ELSE 'DA_CO_LIEN_KET_CAN_DANH_GIA_PHAM_VI'
  END AS traceability_status
FROM public.findings f
JOIN public.assessment_questions q ON q.id = f.assessment_question_id
JOIN public.assessment_runs ar ON ar.id = q.assessment_run_id
JOIN public.case_versions cv ON cv.id = ar.case_version_id
JOIN public.cases c ON c.id = cv.case_id
LEFT JOIN LATERAL (
  SELECT
    count(*)::integer AS support_link_count,
    count(*) FILTER (WHERE l.review_status = 'REVIEWED')::integer AS reviewed_link_count,
    jsonb_agg(
      jsonb_build_object(
        'link_id', l.id,
        'relation', l.relation,
        'review_status', l.review_status,
        'evidence_item_id', l.evidence_item_id,
        'claim_id', l.claim_id,
        'supported_fact_id', l.supported_fact_id,
        'method_version_id', l.method_version_id,
        'rule_version_id', l.rule_version_id,
        'scope_of_support_vi', l.scope_of_support_vi,
        'limitation_vi', l.limitation_vi
      ) ORDER BY l.created_at, l.id
    ) AS support_links
  FROM public.finding_support_links l
  WHERE l.finding_id = f.id
) sl ON true;

REVOKE ALL ON public.assessment_finding_traceability_v1 FROM anon;
GRANT SELECT ON public.assessment_finding_traceability_v1 TO authenticated;

COMMENT ON TABLE public.finding_support_links IS
  'Liên kết tường minh giữa phát hiện và chứng cứ/khai báo/dữ kiện/phương pháp/quy tắc. Không tự gán chứng cứ cho phát hiện; mỗi liên kết phải nêu phạm vi và giới hạn chứng minh.';
COMMENT ON VIEW public.assessment_finding_traceability_v1 IS
  'Bảng kiểm tra khả năng truy xuất chứng cứ cho từng phát hiện; không coi có liên kết là bằng chứng tự động đủ mạnh.';
