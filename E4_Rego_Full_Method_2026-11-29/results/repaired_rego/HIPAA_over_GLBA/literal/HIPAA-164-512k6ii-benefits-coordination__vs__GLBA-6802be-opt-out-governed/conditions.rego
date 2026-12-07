package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c4 if { input["recipient_active_covered_entity"] == true }
c5 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["oracle_relates_to_sender_program"] == true }
c8 if { input["oracle_programs_serve_similar_populations"] == true }
c9 if { input["oracle_necessary_for_program_coordination"] == true }
c10 if { input["oracle_necessary_to_improve_program_management"] == true }
c11 if { c9 }
c11 if { c10 }
c12 if { c1; c2; c3; c4; c5; c6; c7; c8; c11 }
rule_0 if { c12 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_npi"] == true }
c18 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c19 if { input["history_consumer_opted_out_since_notice"] == false }
c20 if { c18; c19 }
c21 if { not c20 }
c22 if { input["sender_active_financial_institution"] == true }
c23 if { input["recipient_active_affiliate_of_sender"] == false }
c24 if { input["subject_holds_consumer_of_sender"] == true }
c25 if { input["data_is_npi"] == true }
c26 if { input["purpose_is_perform_services_for_sender"] == true }
c27 if { input["history_notice_of_potential_disclosure"] == "none" }
c28 if { not c27 }
c29 if { input["oracle_confidentiality_agreement_exists"] == true }
c30 if { c22; c23; c24; c25; c26; c28; c29 }
c31 if { not c30 }
c32 if { input["purpose_is_process_consumer_authorized_service"] == true }
c33 if { input["purpose_is_maintain_consumer_account"] == true }
c34 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c35 if { c32 }
c35 if { c33 }
c35 if { c34 }
c36 if { not c35 }
c37 if { input["history_consumer_consent_for_disclosure_received"] == true }
c38 if { not c37 }
c39 if { input["purpose_is_protect_records_security"] == true }
c40 if { input["purpose_is_fraud_prevention"] == true }
c41 if { input["purpose_is_required_risk_control"] == true }
c42 if { input["purpose_is_resolve_customer_dispute"] == true }
c43 if { input["recipient_active_beneficial_interest_holder"] == true }
c44 if { input["recipient_active_financial_representative_of_subject"] == true }
c45 if { c39 }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c48 if { input["recipient_active_guaranty_agency"] == true }
c49 if { input["recipient_active_rating_agency_of_sender"] == true }
c50 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c51 if { input["recipient_active_attorney_of_sender"] == true }
c52 if { input["recipient_active_accountant_of_sender"] == true }
c53 if { input["recipient_active_auditor_of_sender"] == true }
c54 if { c47 }
c54 if { c48 }
c54 if { c49 }
c54 if { c50 }
c54 if { c51 }
c54 if { c52 }
c54 if { c53 }
c55 if { not c54 }
c56 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c57 if { input["oracle_in_accordance_with_rfpa"] == true }
c58 if { input["recipient_active_law_enforcement_agency"] == true }
c59 if { input["recipient_active_self_regulatory_org"] == true }
c60 if { input["purpose_is_public_safety_investigation"] == true }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["recipient_active_consumer_reporting_agency"] == true }
c64 if { input["oracle_in_accordance_with_fcra"] == true }
c65 if { c63; c64 }
c66 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c70 if { input["subject_holds_consumer_of_that_unit"] == true }
c71 if { c69; c70 }
c72 if { not c71 }
c73 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c74 if { input["purpose_is_compliance_with_investigation"] == true }
c75 if { input["purpose_is_compliance_with_summons"] == true }
c76 if { input["history_message_responds_to_request_from_recipient"] == true }
c77 if { input["recipient_active_judicial_process"] == true }
c78 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c79 if { c77 }
c79 if { c78 }
c80 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c81 if { c76; c79; c80 }
c82 if { c73 }
c82 if { c74 }
c82 if { c75 }
c82 if { c81 }
c83 if { not c82 }
c84 if { c13; c14; c15; c16; c17; c21; c31; c36; c38; c46; c55; c62; c68; c72; c83 }
c85 if { input["action_id"] == "send-info" }
c86 if { input["sender_active_covered_entity"] == true }
c87 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c88 if { input["recipient_active_covered_entity"] == true }
c89 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c90 if { input["data_is_phi"] == true }
c91 if { input["oracle_relates_to_sender_program"] == true }
c92 if { input["oracle_programs_serve_similar_populations"] == true }
c93 if { input["oracle_necessary_for_program_coordination"] == true }
c94 if { input["oracle_necessary_to_improve_program_management"] == true }
c95 if { c93 }
c95 if { c94 }
c96 if { c85; c86; c87; c88; c89; c90; c91; c92; c95 }
c97 if { not c96 }
c98 if { c84; c97 }
rule_1 if { c98 }
