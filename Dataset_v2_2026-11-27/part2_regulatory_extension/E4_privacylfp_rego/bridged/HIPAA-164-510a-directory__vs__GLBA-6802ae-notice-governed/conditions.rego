package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_clergy"] == true }
c3 if { input["data_is_religious_affiliation"] == true }
c4 if { not c3 }
c5 if { input["history_directory_request_by_name_from_recipient"] == true }
c6 if { c4; c5 }
c7 if { c2 }
c7 if { c6 }
c8 if { input["data_is_directory_information"] == true }
c9 if { input["purpose_is_directory"] == true }
c10 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c11 if { input["subject_holds_incapacitated"] == true }
c12 if { input["subject_holds_emergency_treatment"] == true }
c13 if { c11 }
c13 if { c12 }
c14 if { input["oracle_consistent_with_prior_preference"] == true }
c15 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c16 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c17 if { c13; c14; c15; c16 }
c18 if { c10 }
c18 if { c17 }
c19 if { c0; c1; c7; c8; c9; c18 }
c20 if { not c19 }
c21 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c22 if { c20 }
c22 if { c21 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_covered_entity"] == true }
c25 if { input["recipient_active_clergy"] == true }
c26 if { input["data_is_religious_affiliation"] == true }
c27 if { not c26 }
c28 if { input["history_directory_request_by_name_from_recipient"] == true }
c29 if { c27; c28 }
c30 if { c25 }
c30 if { c29 }
c31 if { input["data_is_directory_information"] == true }
c32 if { input["purpose_is_directory"] == true }
c33 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c34 if { input["subject_holds_incapacitated"] == true }
c35 if { input["subject_holds_emergency_treatment"] == true }
c36 if { c34 }
c36 if { c35 }
c37 if { input["oracle_consistent_with_prior_preference"] == true }
c38 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c39 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c40 if { c36; c37; c38; c39 }
c41 if { c33 }
c41 if { c40 }
c42 if { c23; c24; c30; c31; c32; c41 }
rule_0 if { c42 }
c43 if { input["action_id"] == "send-info" }
c44 if { input["sender_active_financial_institution"] == true }
c45 if { input["recipient_active_affiliate_of_sender"] == false }
c46 if { input["subject_holds_consumer_of_sender"] == true }
c47 if { input["data_is_npi"] == true }
c48 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c49 if { not c48 }
c50 if { input["purpose_is_process_consumer_authorized_service"] == true }
c51 if { input["purpose_is_maintain_consumer_account"] == true }
c52 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["history_consumer_consent_for_disclosure_received"] == true }
c56 if { not c55 }
c57 if { input["purpose_is_protect_records_security"] == true }
c58 if { input["purpose_is_fraud_prevention"] == true }
c59 if { input["purpose_is_required_risk_control"] == true }
c60 if { input["purpose_is_resolve_customer_dispute"] == true }
c61 if { input["recipient_active_beneficial_interest_holder"] == true }
c62 if { input["recipient_active_financial_representative_of_subject"] == true }
c63 if { c57 }
c63 if { c58 }
c63 if { c59 }
c63 if { c60 }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c66 if { input["recipient_active_guaranty_agency"] == true }
c67 if { input["recipient_active_rating_agency_of_sender"] == true }
c68 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c69 if { input["recipient_active_attorney_of_sender"] == true }
c70 if { input["recipient_active_accountant_of_sender"] == true }
c71 if { input["recipient_active_auditor_of_sender"] == true }
c72 if { c65 }
c72 if { c66 }
c72 if { c67 }
c72 if { c68 }
c72 if { c69 }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c75 if { input["oracle_in_accordance_with_rfpa"] == true }
c76 if { input["recipient_active_law_enforcement_agency"] == true }
c77 if { input["recipient_active_self_regulatory_org"] == true }
c78 if { input["purpose_is_public_safety_investigation"] == true }
c79 if { c74 }
c79 if { c75 }
c79 if { c76 }
c79 if { c77 }
c79 if { c78 }
c80 if { not c79 }
c81 if { input["recipient_active_consumer_reporting_agency"] == true }
c82 if { input["oracle_in_accordance_with_fcra"] == true }
c83 if { c81; c82 }
c84 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c85 if { c83 }
c85 if { c84 }
c86 if { not c85 }
c87 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c88 if { input["subject_holds_consumer_of_that_unit"] == true }
c89 if { c87; c88 }
c90 if { not c89 }
c91 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c92 if { input["purpose_is_compliance_with_investigation"] == true }
c93 if { input["purpose_is_compliance_with_summons"] == true }
c94 if { input["history_message_responds_to_request_from_recipient"] == true }
c95 if { input["recipient_active_judicial_process"] == true }
c96 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c97 if { c95 }
c97 if { c96 }
c98 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c99 if { c94; c97; c98 }
c100 if { c91 }
c100 if { c92 }
c100 if { c93 }
c100 if { c99 }
c101 if { not c100 }
c102 if { c43; c44; c45; c46; c47; c49; c54; c56; c64; c73; c80; c86; c90; c101 }
rule_1 if { c102 }
