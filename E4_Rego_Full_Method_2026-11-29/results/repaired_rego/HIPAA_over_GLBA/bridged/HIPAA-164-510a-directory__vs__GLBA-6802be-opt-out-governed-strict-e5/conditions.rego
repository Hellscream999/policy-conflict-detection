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
c48 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c49 if { input["history_consumer_opted_out_since_notice"] == false }
c50 if { c48; c49 }
c51 if { not c50 }
c52 if { input["sender_active_financial_institution"] == true }
c53 if { input["recipient_active_affiliate_of_sender"] == false }
c54 if { input["subject_holds_consumer_of_sender"] == true }
c55 if { input["data_is_npi"] == true }
c56 if { input["purpose_is_perform_services_for_sender"] == true }
c57 if { input["history_notice_of_potential_disclosure"] == "none" }
c58 if { not c57 }
c59 if { input["oracle_confidentiality_agreement_exists"] == true }
c60 if { c52; c53; c54; c55; c56; c58; c59 }
c61 if { not c60 }
c62 if { input["purpose_is_process_consumer_authorized_service"] == true }
c63 if { input["purpose_is_maintain_consumer_account"] == true }
c64 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["history_consumer_consent_for_disclosure_received"] == true }
c68 if { not c67 }
c69 if { input["purpose_is_protect_records_security"] == true }
c70 if { input["purpose_is_fraud_prevention"] == true }
c71 if { input["purpose_is_required_risk_control"] == true }
c72 if { input["purpose_is_resolve_customer_dispute"] == true }
c73 if { input["recipient_active_beneficial_interest_holder"] == true }
c74 if { input["recipient_active_financial_representative_of_subject"] == true }
c75 if { c69 }
c75 if { c70 }
c75 if { c71 }
c75 if { c72 }
c75 if { c73 }
c75 if { c74 }
c76 if { not c75 }
c77 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c78 if { input["recipient_active_guaranty_agency"] == true }
c79 if { input["recipient_active_rating_agency_of_sender"] == true }
c80 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c81 if { input["recipient_active_attorney_of_sender"] == true }
c82 if { input["recipient_active_accountant_of_sender"] == true }
c83 if { input["recipient_active_auditor_of_sender"] == true }
c84 if { c77 }
c84 if { c78 }
c84 if { c79 }
c84 if { c80 }
c84 if { c81 }
c84 if { c82 }
c84 if { c83 }
c85 if { not c84 }
c86 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c87 if { input["oracle_in_accordance_with_rfpa"] == true }
c88 if { input["recipient_active_law_enforcement_agency"] == true }
c89 if { input["recipient_active_self_regulatory_org"] == true }
c90 if { input["purpose_is_public_safety_investigation"] == true }
c91 if { c88 }
c91 if { c89 }
c91 if { c90 }
c92 if { c86; c87; c91 }
c93 if { not c92 }
c94 if { input["recipient_active_consumer_reporting_agency"] == true }
c95 if { input["oracle_in_accordance_with_fcra"] == true }
c96 if { c94; c95 }
c97 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c98 if { c96 }
c98 if { c97 }
c99 if { not c98 }
c100 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c101 if { input["subject_holds_consumer_of_that_unit"] == true }
c102 if { c100; c101 }
c103 if { not c102 }
c104 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c105 if { input["purpose_is_compliance_with_investigation"] == true }
c106 if { input["purpose_is_compliance_with_summons"] == true }
c107 if { input["history_message_responds_to_request_from_recipient"] == true }
c108 if { input["recipient_active_judicial_process"] == true }
c109 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c110 if { c108 }
c110 if { c109 }
c111 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c112 if { c107; c110; c111 }
c113 if { c104 }
c113 if { c105 }
c113 if { c106 }
c113 if { c112 }
c114 if { not c113 }
c115 if { c43; c44; c45; c46; c47; c51; c61; c66; c68; c76; c85; c93; c99; c103; c114 }
c116 if { input["action_id"] == "send-info" }
c117 if { input["sender_active_covered_entity"] == true }
c118 if { input["recipient_active_clergy"] == true }
c119 if { input["data_is_religious_affiliation"] == true }
c120 if { not c119 }
c121 if { input["history_directory_request_by_name_from_recipient"] == true }
c122 if { c120; c121 }
c123 if { c118 }
c123 if { c122 }
c124 if { input["data_is_directory_information"] == true }
c125 if { input["purpose_is_directory"] == true }
c126 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c127 if { input["subject_holds_incapacitated"] == true }
c128 if { input["subject_holds_emergency_treatment"] == true }
c129 if { c127 }
c129 if { c128 }
c130 if { input["oracle_consistent_with_prior_preference"] == true }
c131 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c132 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c133 if { c129; c130; c131; c132 }
c134 if { c126 }
c134 if { c133 }
c135 if { c116; c117; c123; c124; c125; c134 }
c136 if { not c135 }
c137 if { c115; c136 }
rule_1 if { c137 }
