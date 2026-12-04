DocuGuard AI — Original Supabase migration SQL archive

Source project: cong-chuc-tham-dinh-attp-dev (nresxqsvdhzqoetsvhhr)
Source table: supabase_migrations.schema_migrations
Extraction: SELECT version, name, statements, rollback, md5(statements::text), cardinality(statements).
Each SQL file is the exact concatenation of the stored statements array in order. No SQL was edited or executed. Rollback field was NULL for the extracted rows.
MD5 is PostgreSQL md5(statements::text), not a checksum of the concatenated file bytes.

Count: 47 migration files. Archive only; do not replay against an existing database without a separately approved recovery plan.


## PostgreSQL source fingerprints

| Version | Migration | `md5(statements::text)` |
|---|---|---|
| 20261007101514 | attp_v1_world_model | `e4a466d4497ff0e1bb758a3759c95b77` |
| 20261007101523 | attp_v1_evidence_method_rule | `8cd061a66fb70de356daff69fbac00c1` |
| 20261007101529 | attp_v1_assessment_audit | `07d01344c8fc34555e88ea5f2b4a2738` |
| 20261007101727 | attp_v1_identity_indexes | `e1def0acca44897b42991dffb5ad6700` |
| 20261007101737 | attp_v1_rls_read_policies | `24506943490086b362f06d4badbdc119` |
| 20261007101745 | attp_v1_harden_role_helper | `e01591444e7cc24d4264dada8364af65` |
| 20261007102034 | attp_v1_knowledge_store | `49b95d5c40401c96aa96dfd4ada4ac3a` |
| 20261007102258 | attp_v1_reference_applicability | `e860e9da24d4b16fcfbd274c22eb27b8` |
| 20261007102459 | attp_v1_legal_and_dimension_store | `78bb484850363cc41082f7ece08058be` |
| 20261007102637 | attp_v1_event_resource_temporal | `04e0204b8e7805a8cbbf95fe458ffabe` |
| 20261007102853 | attp_v1_rule_execution_engine | `4ca89cdbcc00a75c6dd15e6db15b4751` |
| 20261007103153 | attp_v1_pesticide_registration | `6eabce664c3d899af586e61ef94d8f12` |
| 20261007103433 | attp_v1_canonical_dictionary | `1322ad227adf61e86772653f1407a005` |
| 20261007103452 | attp_v1_entity_resolution | `8a37ae80abfd2641d4ec8bbf5a8183d1` |
| 20261007104135 | attp_v1_distribution_traceability | `d2438543166ba85a817a03fca7b60be6` |
| 20261015035203 | attp_v1_storage_design_assessment | `2311d8d787ef6826732577d69f482aba` |
| 20261015040246 | goldfruit_traceability_chain_gate_v1 | `4b61a170e944d7dfed181243a858d4f2` |
| 20261015040312 | traceability_gate_refresh_function_v1 | `d9d1f5ec24d1d7f19c22b217fbc56253` |
| 20261015040424 | traceability_checks_v1 | `f7cb1bc60a7f391d886ea6da5e5c3400` |
| 20261015040521 | lot_balance_assessment_v1 | `edb8c94cdaf0302f99bb7a32a0b54671` |
| 20261015040649 | transaction_consistency_check_function_v1 | `b2c3b0f4f14365f8b9e43fd8872aaa0b` |
| 20261015042223 | lot_balance_refresh_function_v1 | `ff5e8e1540f379f0559ff9a74f1dbe04` |
| 20261016020251 | document_fact_comparisons_v1 | `c92aea55555b5ef04ba67c2aced75d0b` |
| 20261016041256 | storage_factor_assessments_v1 | `9cb6caa4e68b92a8663f9daa1fbd8203` |
| 20261019023423 | storage_factor_assessment_traceability_v1 | `90c4181487da749094ae32f3474c8848` |
| 20261019023440 | storage_factor_evidence_review_v1 | `692373c14a2b1b789849735f5f648ef1` |
| 20261019023614 | storage_factor_evidence_review_workflow_v1 | `c799ce9c1d4e01ea8815854ef90ace1d` |
| 20261019023623 | goldfruit_storage_review_decision_seed_v1 | `79f450e67ba97cb7143a0c1247c0560e` |
| 20261019023907 | storage_factor_review_transition_controls_v1 | `bf71f8e3db7e86c62f325ace863a5792` |
| 20261019024744 | storage_factor_review_transition_test_v1 | `389f641d2684f444a6ed7f3d03a1f0b7` |
| 20261019024814 | storage_factor_review_human_approval_v1 | `ea93742506efb2bc601cf131e10b2daf` |
| 20261019090036 | storage_factor_transition_approval_guard_v1 | `ae12910179222cb0d9ec4ba37261b4db` |
| 20261019090232 | storage_factor_transition_security_smoke_test_v1 | `1befb8f882066cdcff4bec29b68b6df0` |
| 20261019090448 | auth_profile_provisioning_no_privilege_escalation_v1 | `7a45b8f35f11f49431efb7c01d31f986` |
| 20261019091411 | assessment_staff_workflow_policy_v1 | `c2bb12f92fdc0541cd9f09145f62af75` |
| 20261019092045 | assessment_workbench_question_view_v1 | `4a55bc6440336d13b8423a46b748bf8c` |
| 20261019092645 | finding_support_traceability_v1 | `91f13abf1373474853c4cd6196d3ebe7` |
| 20261019093009 | finding_support_links_restricted_insert_v1 | `c9bb71939c25b3964014cb1ec91bb7b6` |
| 20261019093527 | assessment_finding_review_queue_v1 | `791665d826e684a380b9743706c0d688` |
| 20261019093551 | assessment_workbench_questions_v2_scope_clarity | `ad2e0fa0709c0b56f1d3c3c16e35a0d9` |
| 20261019094711 | finding_support_link_review_actions_v1 | `6ce4798583d116d35418a483b3fe3277` |
| 20261019094720 | record_finding_support_link_review_v1 | `6b6a554eb2dc23d27731ed6df6d193f4` |
| 20261019094731 | restrict_finding_support_review_rpc_until_backend_v1 | `3cfb9fb7d7589353590a74b9ae5b5d5a` |
| 20261019095449 | assessment_run_summary_v1 | `5fb435e15c90d56b32fc6e1f27b59b04` |
| 20261106071459 | attp_storage_staff_access_policies | `f26f5aabfcc35afe4d120448b771047f` |
| 20261106074023 | attp_dossier_persistent_records_v1 | `da7d4f89d18c5e2447e34ee72b2d2a89` |
| 20261106074057 | attp_storage_scope_and_preserve_test_dossier | `9a8d2f94a9ae601ee4f6e44a417ada5a` |
