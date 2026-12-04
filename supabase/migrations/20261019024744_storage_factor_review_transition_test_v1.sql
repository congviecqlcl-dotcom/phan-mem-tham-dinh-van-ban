
DO $$
DECLARE
  v_factor_id uuid;
  v_decision_id uuid;
  v_log_id uuid;
  v_blocked boolean := false;
BEGIN
  SELECT sfa.id INTO v_factor_id
  FROM public.storage_factor_assessments sfa
  JOIN public.storage_design_assessments sda ON sda.id = sfa.storage_design_assessment_id
  WHERE sda.id = 'e5fe78f1-9157-4742-aa1c-7761b43f2d4c'::uuid
    AND sfa.factor_code = 'CONDITION_REQUIREMENTS'
  LIMIT 1;

  IF v_factor_id IS NULL THEN
    RAISE EXCEPTION 'TEST FAILED: missing CONDITION_REQUIREMENTS factor';
  END IF;

  BEGIN
    PERFORM public.propose_storage_factor_result(
      v_factor_id, 'DAT',
      'TEST: must be blocked without verified decision',
      '{}', NULL
    );
  EXCEPTION WHEN OTHERS THEN
    v_blocked := true;
  END;

  IF NOT v_blocked THEN
    RAISE EXCEPTION 'TEST FAILED: DAT proposal was not blocked without verified decision';
  END IF;

  SELECT public.propose_storage_factor_result(
    v_factor_id, 'CHUA_DU_CAN_CU',
    'TEST: missing product-specific storage basis and linked support',
    '{}', NULL
  ) INTO v_log_id;

  IF NOT EXISTS (
    SELECT 1 FROM public.storage_factor_review_transition_log
    WHERE id = v_log_id
      AND proposed_result = 'CHUA_DU_CAN_CU'
      AND human_approved = false
      AND actor_role = 'SYSTEM_DRAFT'
  ) THEN
    RAISE EXCEPTION 'TEST FAILED: draft proposal log not recorded correctly';
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM public.storage_factor_assessments
    WHERE id = v_factor_id AND result = 'CHUA_DU_CAN_CU'
  ) THEN
    RAISE EXCEPTION 'TEST FAILED: proposal changed current result unexpectedly';
  END IF;

  DELETE FROM public.storage_factor_review_transition_log WHERE id = v_log_id;
END $$;
