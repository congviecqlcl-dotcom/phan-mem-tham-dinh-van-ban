
ALTER TABLE public.storage_factor_assessments
  ADD COLUMN IF NOT EXISTS assessment_question_id uuid
    REFERENCES public.assessment_questions(id) ON DELETE RESTRICT,
  ADD COLUMN IF NOT EXISTS finding_id uuid
    REFERENCES public.findings(id) ON DELETE RESTRICT;

UPDATE public.storage_factor_assessments sfa
SET assessment_question_id = aq.id,
    finding_id = CASE
      WHEN sfa.factor_code = 'FIELD_VERIFICATION' THEN f_field.id
      ELSE f_gap.id
    END,
    updated_at = now()
FROM public.storage_design_assessments sda
JOIN public.assessment_questions aq
  ON aq.question_code = 'AQ-GF-FACILITY-001'
JOIN public.findings f_gap
  ON f_gap.assessment_question_id = aq.id
 AND f_gap.finding_type = 'THIEU_DU_LIEU_BAO_QUAN'
JOIN public.findings f_field
  ON f_field.assessment_question_id = aq.id
 AND f_field.finding_type = 'CAN_DANH_GIA_DIEU_KIEN_BAO_QUAN'
WHERE sfa.storage_design_assessment_id = sda.id
  AND sda.id = 'e5fe78f1-9157-4742-aa1c-7761b43f2d4c'::uuid;

CREATE INDEX IF NOT EXISTS idx_storage_factor_assessments_question
  ON public.storage_factor_assessments (assessment_question_id);
CREATE INDEX IF NOT EXISTS idx_storage_factor_assessments_finding
  ON public.storage_factor_assessments (finding_id);

ALTER TABLE public.storage_factor_assessments ENABLE ROW LEVEL SECURITY;
