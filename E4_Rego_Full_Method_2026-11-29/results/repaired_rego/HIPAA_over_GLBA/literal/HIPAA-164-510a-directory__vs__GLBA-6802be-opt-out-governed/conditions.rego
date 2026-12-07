package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_clergy"] == true }
c4 if { input["data_is_religious_affiliation"] == true }
c5 if { not c4 }
c6 if { input["history_directory_request_by_name_from_recipient"] == true }
c7 if { c5; c6 }
c8 if { c3 }
c8 if { c7 }
c9 if { input["data_is_directory_information"] == true }
c10 if { input["purpose_is_directory"] == true }
c11 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c12 if { input["subject_holds_incapacitated"] == true }
c13 if { input["subject_holds_emergency_treatment"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["oracle_consistent_with_prior_preference"] == true }
c16 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c17 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c18 if { c14; c15; c16; c17 }
c19 if { c11 }
c19 if { c18 }
c20 if { c1; c2; c8; c9; c10; c19 }
rule_0 if { c20 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_financial_institution"] == true }
c23 if { input["recipient_active_affiliate_of_sender"] == false }
c24 if { input["subject_holds_consumer_of_sender"] == true }
c25 if { input["data_is_npi"] == true }
c26 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c27 if { input["history_consumer_opted_out_since_notice"] == false }
c28 if { c26; c27 }
c29 if { not c28 }
c30 if { input["sender_active_financial_institution"] == true }
c31 if { input["recipient_active_affiliate_of_sender"] == false }
c32 if { input["subject_holds_consumer_of_sender"] == true }
c33 if { input["data_is_npi"] == true }
c34 if { input["purpose_is_perform_services_for_sender"] == true }
c35 if { input["history_notice_of_potential_disclosure"] == "none" }
c36 if { not c35 }
c37 if { input["oracle_confidentiality_agreement_exists"] == true }
c38 if { c30; c31; c32; c33; c34; c36; c37 }
c39 if { not c38 }
c40 if { input["purpose_is_process_consumer_authorized_service"] == true }
c41 if { input["purpose_is_maintain_consumer_account"] == true }
c42 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["history_consumer_consent_for_disclosure_received"] == true }
c46 if { not c45 }
c47 if { input["purpose_is_protect_records_security"] == true }
c48 if { input["purpose_is_fraud_prevention"] == true }
c49 if { input["purpose_is_required_risk_control"] == true }
c50 if { input["purpose_is_resolve_customer_dispute"] == true }
c51 if { input["recipient_active_beneficial_interest_holder"] == true }
c52 if { input["recipient_active_financial_representative_of_subject"] == true }
c53 if { c47 }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c56 if { input["recipient_active_guaranty_agency"] == true }
c57 if { input["recipient_active_rating_agency_of_sender"] == true }
c58 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c59 if { input["recipient_active_attorney_of_sender"] == true }
c60 if { input["recipient_active_accountant_of_sender"] == true }
c61 if { input["recipient_active_auditor_of_sender"] == true }
c62 if { c55 }
c62 if { c56 }
c62 if { c57 }
c62 if { c58 }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c65 if { input["oracle_in_accordance_with_rfpa"] == true }
c66 if { input["recipient_active_law_enforcement_agency"] == true }
c67 if { input["recipient_active_self_regulatory_org"] == true }
c68 if { input["purpose_is_public_safety_investigation"] == true }
c69 if { c64 }
c69 if { c65 }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["recipient_active_consumer_reporting_agency"] == true }
c72 if { input["oracle_in_accordance_with_fcra"] == true }
c73 if { c71; c72 }
c74 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { not c75 }
c77 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c78 if { input["subject_holds_consumer_of_that_unit"] == true }
c79 if { c77; c78 }
c80 if { not c79 }
c81 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c82 if { input["purpose_is_compliance_with_investigation"] == true }
c83 if { input["purpose_is_compliance_with_summons"] == true }
c84 if { input["history_message_responds_to_request_from_recipient"] == true }
c85 if { input["recipient_active_judicial_process"] == true }
c86 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c87 if { c85 }
c87 if { c86 }
c88 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c89 if { c84; c87; c88 }
c90 if { c81 }
c90 if { c82 }
c90 if { c83 }
c90 if { c89 }
c91 if { not c90 }
c92 if { c21; c22; c23; c24; c25; c29; c39; c44; c46; c54; c63; c70; c76; c80; c91 }
c93 if { input["action_id"] == "send-info" }
c94 if { input["sender_active_covered_entity"] == true }
c95 if { input["recipient_active_clergy"] == true }
c96 if { input["data_is_religious_affiliation"] == true }
c97 if { not c96 }
c98 if { input["history_directory_request_by_name_from_recipient"] == true }
c99 if { c97; c98 }
c100 if { c95 }
c100 if { c99 }
c101 if { input["data_is_directory_information"] == true }
c102 if { input["purpose_is_directory"] == true }
c103 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c104 if { input["subject_holds_incapacitated"] == true }
c105 if { input["subject_holds_emergency_treatment"] == true }
c106 if { c104 }
c106 if { c105 }
c107 if { input["oracle_consistent_with_prior_preference"] == true }
c108 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c109 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c110 if { c106; c107; c108; c109 }
c111 if { c103 }
c111 if { c110 }
c112 if { c93; c94; c100; c101; c102; c111 }
c113 if { not c112 }
c114 if { c92; c113 }
rule_1 if { c114 }
