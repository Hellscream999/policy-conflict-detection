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
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_financial_institution"] == true }
c23 if { input["recipient_active_affiliate_of_sender"] == false }
c24 if { input["subject_holds_consumer_of_sender"] == true }
c25 if { input["data_is_npi"] == true }
c26 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c27 if { not c26 }
c28 if { input["purpose_is_process_consumer_authorized_service"] == true }
c29 if { input["purpose_is_maintain_consumer_account"] == true }
c30 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c31 if { c28 }
c31 if { c29 }
c31 if { c30 }
c32 if { not c31 }
c33 if { input["history_consumer_consent_for_disclosure_received"] == true }
c34 if { not c33 }
c35 if { input["purpose_is_protect_records_security"] == true }
c36 if { input["purpose_is_fraud_prevention"] == true }
c37 if { input["purpose_is_required_risk_control"] == true }
c38 if { input["purpose_is_resolve_customer_dispute"] == true }
c39 if { input["recipient_active_beneficial_interest_holder"] == true }
c40 if { input["recipient_active_financial_representative_of_subject"] == true }
c41 if { c35 }
c41 if { c36 }
c41 if { c37 }
c41 if { c38 }
c41 if { c39 }
c41 if { c40 }
c42 if { not c41 }
c43 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c44 if { input["recipient_active_guaranty_agency"] == true }
c45 if { input["recipient_active_rating_agency_of_sender"] == true }
c46 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c47 if { input["recipient_active_attorney_of_sender"] == true }
c48 if { input["recipient_active_accountant_of_sender"] == true }
c49 if { input["recipient_active_auditor_of_sender"] == true }
c50 if { c43 }
c50 if { c44 }
c50 if { c45 }
c50 if { c46 }
c50 if { c47 }
c50 if { c48 }
c50 if { c49 }
c51 if { not c50 }
c52 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c53 if { input["oracle_in_accordance_with_rfpa"] == true }
c54 if { input["recipient_active_law_enforcement_agency"] == true }
c55 if { input["recipient_active_self_regulatory_org"] == true }
c56 if { input["purpose_is_public_safety_investigation"] == true }
c57 if { c52 }
c57 if { c53 }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["recipient_active_consumer_reporting_agency"] == true }
c60 if { input["oracle_in_accordance_with_fcra"] == true }
c61 if { c59; c60 }
c62 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c66 if { input["subject_holds_consumer_of_that_unit"] == true }
c67 if { c65; c66 }
c68 if { not c67 }
c69 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c70 if { input["purpose_is_compliance_with_investigation"] == true }
c71 if { input["purpose_is_compliance_with_summons"] == true }
c72 if { input["history_message_responds_to_request_from_recipient"] == true }
c73 if { input["recipient_active_judicial_process"] == true }
c74 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c77 if { c72; c75; c76 }
c78 if { c69 }
c78 if { c70 }
c78 if { c71 }
c78 if { c77 }
c79 if { not c78 }
c80 if { c21; c22; c23; c24; c25; c27; c32; c34; c42; c51; c58; c64; c68; c79 }
c81 if { not c80 }
c82 if { c20; c81 }
rule_0 if { c82 }
c83 if { input["action_id"] == "send-info" }
c84 if { input["sender_active_financial_institution"] == true }
c85 if { input["recipient_active_affiliate_of_sender"] == false }
c86 if { input["subject_holds_consumer_of_sender"] == true }
c87 if { input["data_is_npi"] == true }
c88 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c89 if { not c88 }
c90 if { input["purpose_is_process_consumer_authorized_service"] == true }
c91 if { input["purpose_is_maintain_consumer_account"] == true }
c92 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c93 if { c90 }
c93 if { c91 }
c93 if { c92 }
c94 if { not c93 }
c95 if { input["history_consumer_consent_for_disclosure_received"] == true }
c96 if { not c95 }
c97 if { input["purpose_is_protect_records_security"] == true }
c98 if { input["purpose_is_fraud_prevention"] == true }
c99 if { input["purpose_is_required_risk_control"] == true }
c100 if { input["purpose_is_resolve_customer_dispute"] == true }
c101 if { input["recipient_active_beneficial_interest_holder"] == true }
c102 if { input["recipient_active_financial_representative_of_subject"] == true }
c103 if { c97 }
c103 if { c98 }
c103 if { c99 }
c103 if { c100 }
c103 if { c101 }
c103 if { c102 }
c104 if { not c103 }
c105 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c106 if { input["recipient_active_guaranty_agency"] == true }
c107 if { input["recipient_active_rating_agency_of_sender"] == true }
c108 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c109 if { input["recipient_active_attorney_of_sender"] == true }
c110 if { input["recipient_active_accountant_of_sender"] == true }
c111 if { input["recipient_active_auditor_of_sender"] == true }
c112 if { c105 }
c112 if { c106 }
c112 if { c107 }
c112 if { c108 }
c112 if { c109 }
c112 if { c110 }
c112 if { c111 }
c113 if { not c112 }
c114 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c115 if { input["oracle_in_accordance_with_rfpa"] == true }
c116 if { input["recipient_active_law_enforcement_agency"] == true }
c117 if { input["recipient_active_self_regulatory_org"] == true }
c118 if { input["purpose_is_public_safety_investigation"] == true }
c119 if { c114 }
c119 if { c115 }
c119 if { c116 }
c119 if { c117 }
c119 if { c118 }
c120 if { not c119 }
c121 if { input["recipient_active_consumer_reporting_agency"] == true }
c122 if { input["oracle_in_accordance_with_fcra"] == true }
c123 if { c121; c122 }
c124 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c125 if { c123 }
c125 if { c124 }
c126 if { not c125 }
c127 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c128 if { input["subject_holds_consumer_of_that_unit"] == true }
c129 if { c127; c128 }
c130 if { not c129 }
c131 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c132 if { input["purpose_is_compliance_with_investigation"] == true }
c133 if { input["purpose_is_compliance_with_summons"] == true }
c134 if { input["history_message_responds_to_request_from_recipient"] == true }
c135 if { input["recipient_active_judicial_process"] == true }
c136 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c137 if { c135 }
c137 if { c136 }
c138 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c139 if { c134; c137; c138 }
c140 if { c131 }
c140 if { c132 }
c140 if { c133 }
c140 if { c139 }
c141 if { not c140 }
c142 if { c83; c84; c85; c86; c87; c89; c94; c96; c104; c113; c120; c126; c130; c141 }
rule_1 if { c142 }
