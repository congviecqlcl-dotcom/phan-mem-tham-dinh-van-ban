
CREATE TABLE IF NOT EXISTS public.storage_factor_review_decisions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  storage_factor_assessment_id uuid NOT NULL
    REFERENCES public.storage_factor_assessments(id) ON DELETE RESTRICT,
  decision_code text NOT NULL CHECK (
    decision_code IN (
      'EVIDENCE_SUPPORTS',
      'EVIDENCE_PARTIAL',
      'EVIDENCE_CONTRADICTS',
      'EVIDENCE_NOT_RELEVANT',
      'REQUEST_MORE_DOCUMENTS',
      'REQUIRES_HUMAN_REVIEW',
      'FIELD_VERIFICATION_REQUIRED',
      'LEGAL_OR_TECHNICAL_BASIS_UNVERIFIED'
    )
  ),
  rationale_vi text NOT NULL,
  evidence_scope_vi text NOT NULL,
  legal_or_technical_basis text,
  basis_status text NOT NULL DEFAULT 'NOT_VERIFIED' CHECK (
    basis_status IN ('VERIFIED', 'DRAFT', 'NOT_VERIFIED', 'NOT_APPLICABLE')
  ),
  decided_by uuid,
  decided_at timestamptz NOT NULL DEFAULT now(),
  supersedes_decision_id uuid REFERENCES public.storage_factor_review_decisions(id) ON DELETE RESTRICT
);

ALTER TABLE public.storage_factor_review_decisions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.storage_factor_review_decisions FROM anon, authenticated;
GRANT SELECT ON public.storage_factor_review_decisions TO authenticated;

DROP POLICY IF EXISTS storage_factor_review_decisions_staff_select
  ON public.storage_factor_review_decisions;
CREATE POLICY storage_factor_review_decisions_staff_select
  ON public.storage_factor_review_decisions
  FOR SELECT TO authenticated
  USING (public.has_app_role(ARRAY['CONG_CHUC','LANH_DAO','QUAN_TRI']));

CREATE INDEX IF NOT EXISTS idx_storage_factor_review_decisions_factor
  ON public.storage_factor_review_decisions (storage_factor_assessment_id, decided_at DESC);

COMMENT ON TABLE public.storage_factor_review_decisions IS
  'Lưu quyết định rà soát chứng cứ theo yếu tố bảo quản; không tự tạo kết luận đủ điều kiện ATTP. Ghi nhận lịch sử, không ghi đè quyết định cũ.';
COMMENT ON COLUMN public.storage_factor_review_decisions.basis_status IS
  'Chỉ VERIFIED mới thể hiện căn cứ đã xác minh; DRAFT/NOT_VERIFIED không được dùng làm căn cứ kết luận tự động.';
