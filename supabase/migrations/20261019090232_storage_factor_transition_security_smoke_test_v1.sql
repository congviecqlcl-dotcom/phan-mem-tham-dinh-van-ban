
DO $$
DECLARE
  v_factor_id uuid;
  v_log_id uuid;
  v_blocked boolean;
  v_original_result text;
BEGIN
  SELECT sfa.id, sfa.result
    INTO v_factor_id, v_original_result
  FROM public.storage_factor_assessments sfa
  JOIN public.storage_design_assessments sda
    ON sda.id = sfa.storage_design_assessment_id
  WHERE sda.id = 'e5fe78f1-9157-4742-aa1c-7761b43f2d4c'::uuid
    AND sfa.factor_code = 'CONDITION_REQUIREMENTS'
  LIMIT 1;

  IF v_factor_id IS NULL THEN
    RAISE EXCEPTION 'TEST FAILED: test factor not found';
  END IF;

  -- Test 1: terminal result must not be proposed without verified decision.
  v_blocked := false;
  BEGIN
    PERFORM public.propose_storage_factor_result(
      v_factor_id, 'DAT',
      'SMOKE TEST: must block without verified decision',
      '{}', NULL
    );
  EXCEPTION WHEN OTHERS THEN
    v_blocked := true;
  END;
  IF NOT v_blocked THEN
    RAISE EXCEPTION 'TEST FAILED: DAT proposal was not blocked';
  END IF;

  -- Test 2: create a non-terminal draft proposal, then prove anonymous approval is blocked.
  SELECT public.propose_storage_factor_result(
    v_factor_id, 'CHUA_DU_CAN_CU',
    'SMOKE TEST: verify anonymous approval is rejected',
    '{}', NULL
  ) INTO v_log_id;

  v_blocked := false;
  BEGIN
    PERFORM public.approve_storage_factor_transition(v_log_id);
  EXCEPTION WHEN OTHERS THEN
    v_blocked := true;
  END;
  IF NOT v_blocked THEN
    RAISE EXCEPTION 'TEST FAILED: approval without auth.uid() was not blocked';
  END IF;

  -- Test 3: application without approval/auth must be blocked.
  v_blocked := false;
  BEGIN
    PERFORM public.apply_approved_storage_factor_transition(v_log_id);
  EXCEPTION WHEN OTHERS THEN
    v_blocked := true;
  END;
  IF NOT v_blocked THEN
    RAISE EXCEPTION 'TEST FAILED: application without approval/auth was not blocked';
  END IF;

  -- Test 4: current assessment result must remain unchanged.
  IF NOT EXISTS (
    SELECT 1 FROM public.storage_factor_assessments
    WHERE id = v_factor_id AND result = v_original_result
  ) THEN
    RAISE EXCEPTION 'TEST FAILED: current assessment result changed';
  END IF;

  DELETE FROM public.storage_factor_review_transition_log
  WHERE id = v_log_id;

  RAISE NOTICE 'PASS: DAT without verified basis blocked; anonymous approval blocked; unapproved application blocked; current result unchanged; test draft cleaned.';
END $$;
