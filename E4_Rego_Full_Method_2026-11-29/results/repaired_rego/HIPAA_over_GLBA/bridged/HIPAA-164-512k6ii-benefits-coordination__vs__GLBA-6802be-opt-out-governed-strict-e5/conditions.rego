package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_sender_program"] == true }
c7 if { input["oracle_programs_serve_similar_populations"] == true }
c8 if { input["oracle_necessary_for_program_coordination"] == true }
c9 if { input["oracle_necessary_to_improve_program_management"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { c0; c1; c2; c3; c4; c5; c6; c7; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c18 if { input["recipient_active_covered_entity"] == true }
c19 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["oracle_relates_to_sender_program"] == true }
c22 if { input["oracle_programs_serve_similar_populations"] == true }
c23 if { input["oracle_necessary_for_program_coordination"] == true }
c24 if { input["oracle_necessary_to_improve_program_management"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { c15; c16; c17; c18; c19; c20; c21; c22; c25 }
rule_0 if { c26 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c33 if { input["history_consumer_opted_out_since_notice"] == false }
c34 if { c32; c33 }
c35 if { not c34 }
c36 if { input["sender_active_financial_institution"] == true }
c37 if { input["recipient_active_affiliate_of_sender"] == false }
c38 if { input["subject_holds_consumer_of_sender"] == true }
c39 if { input["data_is_npi"] == true }
c40 if { input["purpose_is_perform_services_for_sender"] == true }
c41 if { input["history_notice_of_potential_disclosure"] == "none" }
c42 if { not c41 }
c43 if { input["oracle_confidentiality_agreement_exists"] == true }
c44 if { c36; c37; c38; c39; c40; c42; c43 }
c45 if { not c44 }
c46 if { input["purpose_is_process_consumer_authorized_service"] == true }
c47 if { input["purpose_is_maintain_consumer_account"] == true }
c48 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["history_consumer_consent_for_disclosure_received"] == true }
c52 if { not c51 }
c53 if { input["purpose_is_protect_records_security"] == true }
c54 if { input["purpose_is_fraud_prevention"] == true }
c55 if { input["purpose_is_required_risk_control"] == true }
c56 if { input["purpose_is_resolve_customer_dispute"] == true }
c57 if { input["recipient_active_beneficial_interest_holder"] == true }
c58 if { input["recipient_active_financial_representative_of_subject"] == true }
c59 if { c53 }
c59 if { c54 }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c62 if { input["recipient_active_guaranty_agency"] == true }
c63 if { input["recipient_active_rating_agency_of_sender"] == true }
c64 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c65 if { input["recipient_active_attorney_of_sender"] == true }
c66 if { input["recipient_active_accountant_of_sender"] == true }
c67 if { input["recipient_active_auditor_of_sender"] == true }
c68 if { c61 }
c68 if { c62 }
c68 if { c63 }
c68 if { c64 }
c68 if { c65 }
c68 if { c66 }
c68 if { c67 }
c69 if { not c68 }
c70 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c71 if { input["oracle_in_accordance_with_rfpa"] == true }
c72 if { input["recipient_active_law_enforcement_agency"] == true }
c73 if { input["recipient_active_self_regulatory_org"] == true }
c74 if { input["purpose_is_public_safety_investigation"] == true }
c75 if { c72 }
c75 if { c73 }
c75 if { c74 }
c76 if { c70; c71; c75 }
c77 if { not c76 }
c78 if { input["recipient_active_consumer_reporting_agency"] == true }
c79 if { input["oracle_in_accordance_with_fcra"] == true }
c80 if { c78; c79 }
c81 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c82 if { c80 }
c82 if { c81 }
c83 if { not c82 }
c84 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c85 if { input["subject_holds_consumer_of_that_unit"] == true }
c86 if { c84; c85 }
c87 if { not c86 }
c88 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c89 if { input["purpose_is_compliance_with_investigation"] == true }
c90 if { input["purpose_is_compliance_with_summons"] == true }
c91 if { input["history_message_responds_to_request_from_recipient"] == true }
c92 if { input["recipient_active_judicial_process"] == true }
c93 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c94 if { c92 }
c94 if { c93 }
c95 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c96 if { c91; c94; c95 }
c97 if { c88 }
c97 if { c89 }
c97 if { c90 }
c97 if { c96 }
c98 if { not c97 }
c99 if { c27; c28; c29; c30; c31; c35; c45; c50; c52; c60; c69; c77; c83; c87; c98 }
c100 if { input["action_id"] == "send-info" }
c101 if { input["sender_active_covered_entity"] == true }
c102 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c103 if { input["recipient_active_covered_entity"] == true }
c104 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c105 if { input["data_is_phi"] == true }
c106 if { input["oracle_relates_to_sender_program"] == true }
c107 if { input["oracle_programs_serve_similar_populations"] == true }
c108 if { input["oracle_necessary_for_program_coordination"] == true }
c109 if { input["oracle_necessary_to_improve_program_management"] == true }
c110 if { c108 }
c110 if { c109 }
c111 if { c100; c101; c102; c103; c104; c105; c106; c107; c110 }
c112 if { not c111 }
c113 if { c99; c112 }
rule_1 if { c113 }
