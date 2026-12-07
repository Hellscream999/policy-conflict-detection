package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c6 if { input["oracle_consistent_with_applicable_law"] == true }
c7 if { input["history_admission_of_crime_received_from_subject"] == true }
c8 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c9 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c10 if { not c9 }
c11 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c12 if { not c11 }
c13 if { input["data_is_from_subject_admission_statement"] == true }
c14 if { input["data_is_name_and_address"] == true }
c15 if { input["data_is_date_and_place_of_birth"] == true }
c16 if { input["data_is_social_security_number"] == true }
c17 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c18 if { input["data_is_type_of_injury"] == true }
c19 if { input["data_is_date_and_time_of_treatment"] == true }
c20 if { input["data_is_date_and_time_of_death"] == true }
c21 if { input["data_is_distinguishing_physical_characteristics"] == true }
c22 if { c13 }
c22 if { c14 }
c22 if { c15 }
c22 if { c16 }
c22 if { c17 }
c22 if { c18 }
c22 if { c19 }
c22 if { c20 }
c22 if { c21 }
c23 if { c1; c2; c3; c4; c5; c6; c7; c8; c10; c12; c22 }
c24 if { input["action_id"] == "send-info" }
c25 if { input["sender_active_financial_institution"] == true }
c26 if { input["recipient_active_affiliate_of_sender"] == false }
c27 if { input["subject_holds_consumer_of_sender"] == true }
c28 if { input["data_is_npi"] == true }
c29 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c30 if { input["history_consumer_opted_out_since_notice"] == false }
c31 if { c29; c30 }
c32 if { not c31 }
c33 if { input["sender_active_financial_institution"] == true }
c34 if { input["recipient_active_affiliate_of_sender"] == false }
c35 if { input["subject_holds_consumer_of_sender"] == true }
c36 if { input["data_is_npi"] == true }
c37 if { input["purpose_is_perform_services_for_sender"] == true }
c38 if { input["history_notice_of_potential_disclosure"] == "none" }
c39 if { not c38 }
c40 if { input["oracle_confidentiality_agreement_exists"] == true }
c41 if { c33; c34; c35; c36; c37; c39; c40 }
c42 if { not c41 }
c43 if { input["purpose_is_process_consumer_authorized_service"] == true }
c44 if { input["purpose_is_maintain_consumer_account"] == true }
c45 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["history_consumer_consent_for_disclosure_received"] == true }
c49 if { not c48 }
c50 if { input["purpose_is_protect_records_security"] == true }
c51 if { input["purpose_is_fraud_prevention"] == true }
c52 if { input["purpose_is_required_risk_control"] == true }
c53 if { input["purpose_is_resolve_customer_dispute"] == true }
c54 if { input["recipient_active_beneficial_interest_holder"] == true }
c55 if { input["recipient_active_financial_representative_of_subject"] == true }
c56 if { c50 }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c59 if { input["recipient_active_guaranty_agency"] == true }
c60 if { input["recipient_active_rating_agency_of_sender"] == true }
c61 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c62 if { input["recipient_active_attorney_of_sender"] == true }
c63 if { input["recipient_active_accountant_of_sender"] == true }
c64 if { input["recipient_active_auditor_of_sender"] == true }
c65 if { c58 }
c65 if { c59 }
c65 if { c60 }
c65 if { c61 }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c68 if { input["oracle_in_accordance_with_rfpa"] == true }
c69 if { input["recipient_active_law_enforcement_agency"] == true }
c70 if { input["recipient_active_self_regulatory_org"] == true }
c71 if { input["purpose_is_public_safety_investigation"] == true }
c72 if { c69 }
c72 if { c70 }
c72 if { c71 }
c73 if { c67; c68; c72 }
c74 if { not c73 }
c75 if { input["recipient_active_consumer_reporting_agency"] == true }
c76 if { input["oracle_in_accordance_with_fcra"] == true }
c77 if { c75; c76 }
c78 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c79 if { c77 }
c79 if { c78 }
c80 if { not c79 }
c81 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c82 if { input["subject_holds_consumer_of_that_unit"] == true }
c83 if { c81; c82 }
c84 if { not c83 }
c85 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c86 if { input["purpose_is_compliance_with_investigation"] == true }
c87 if { input["purpose_is_compliance_with_summons"] == true }
c88 if { input["history_message_responds_to_request_from_recipient"] == true }
c89 if { input["recipient_active_judicial_process"] == true }
c90 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c91 if { c89 }
c91 if { c90 }
c92 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c93 if { c88; c91; c92 }
c94 if { c85 }
c94 if { c86 }
c94 if { c87 }
c94 if { c93 }
c95 if { not c94 }
c96 if { c24; c25; c26; c27; c28; c32; c42; c47; c49; c57; c66; c74; c80; c84; c95 }
c97 if { not c96 }
c98 if { c23; c97 }
rule_0 if { c98 }
c99 if { input["action_id"] == "send-info" }
c100 if { input["sender_active_financial_institution"] == true }
c101 if { input["recipient_active_affiliate_of_sender"] == false }
c102 if { input["subject_holds_consumer_of_sender"] == true }
c103 if { input["data_is_npi"] == true }
c104 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c105 if { input["history_consumer_opted_out_since_notice"] == false }
c106 if { c104; c105 }
c107 if { not c106 }
c108 if { input["sender_active_financial_institution"] == true }
c109 if { input["recipient_active_affiliate_of_sender"] == false }
c110 if { input["subject_holds_consumer_of_sender"] == true }
c111 if { input["data_is_npi"] == true }
c112 if { input["purpose_is_perform_services_for_sender"] == true }
c113 if { input["history_notice_of_potential_disclosure"] == "none" }
c114 if { not c113 }
c115 if { input["oracle_confidentiality_agreement_exists"] == true }
c116 if { c108; c109; c110; c111; c112; c114; c115 }
c117 if { not c116 }
c118 if { input["purpose_is_process_consumer_authorized_service"] == true }
c119 if { input["purpose_is_maintain_consumer_account"] == true }
c120 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c121 if { c118 }
c121 if { c119 }
c121 if { c120 }
c122 if { not c121 }
c123 if { input["history_consumer_consent_for_disclosure_received"] == true }
c124 if { not c123 }
c125 if { input["purpose_is_protect_records_security"] == true }
c126 if { input["purpose_is_fraud_prevention"] == true }
c127 if { input["purpose_is_required_risk_control"] == true }
c128 if { input["purpose_is_resolve_customer_dispute"] == true }
c129 if { input["recipient_active_beneficial_interest_holder"] == true }
c130 if { input["recipient_active_financial_representative_of_subject"] == true }
c131 if { c125 }
c131 if { c126 }
c131 if { c127 }
c131 if { c128 }
c131 if { c129 }
c131 if { c130 }
c132 if { not c131 }
c133 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c134 if { input["recipient_active_guaranty_agency"] == true }
c135 if { input["recipient_active_rating_agency_of_sender"] == true }
c136 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c137 if { input["recipient_active_attorney_of_sender"] == true }
c138 if { input["recipient_active_accountant_of_sender"] == true }
c139 if { input["recipient_active_auditor_of_sender"] == true }
c140 if { c133 }
c140 if { c134 }
c140 if { c135 }
c140 if { c136 }
c140 if { c137 }
c140 if { c138 }
c140 if { c139 }
c141 if { not c140 }
c142 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c143 if { input["oracle_in_accordance_with_rfpa"] == true }
c144 if { input["recipient_active_law_enforcement_agency"] == true }
c145 if { input["recipient_active_self_regulatory_org"] == true }
c146 if { input["purpose_is_public_safety_investigation"] == true }
c147 if { c144 }
c147 if { c145 }
c147 if { c146 }
c148 if { c142; c143; c147 }
c149 if { not c148 }
c150 if { input["recipient_active_consumer_reporting_agency"] == true }
c151 if { input["oracle_in_accordance_with_fcra"] == true }
c152 if { c150; c151 }
c153 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c154 if { c152 }
c154 if { c153 }
c155 if { not c154 }
c156 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c157 if { input["subject_holds_consumer_of_that_unit"] == true }
c158 if { c156; c157 }
c159 if { not c158 }
c160 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c161 if { input["purpose_is_compliance_with_investigation"] == true }
c162 if { input["purpose_is_compliance_with_summons"] == true }
c163 if { input["history_message_responds_to_request_from_recipient"] == true }
c164 if { input["recipient_active_judicial_process"] == true }
c165 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c166 if { c164 }
c166 if { c165 }
c167 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c168 if { c163; c166; c167 }
c169 if { c160 }
c169 if { c161 }
c169 if { c162 }
c169 if { c168 }
c170 if { not c169 }
c171 if { c99; c100; c101; c102; c103; c107; c117; c122; c124; c132; c141; c149; c155; c159; c170 }
rule_1 if { c171 }
