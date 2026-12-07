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
c72 if { c67 }
c72 if { c68 }
c72 if { c69 }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["recipient_active_consumer_reporting_agency"] == true }
c75 if { input["oracle_in_accordance_with_fcra"] == true }
c76 if { c74; c75 }
c77 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c81 if { input["subject_holds_consumer_of_that_unit"] == true }
c82 if { c80; c81 }
c83 if { not c82 }
c84 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c85 if { input["purpose_is_compliance_with_investigation"] == true }
c86 if { input["purpose_is_compliance_with_summons"] == true }
c87 if { input["history_message_responds_to_request_from_recipient"] == true }
c88 if { input["recipient_active_judicial_process"] == true }
c89 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c90 if { c88 }
c90 if { c89 }
c91 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c92 if { c87; c90; c91 }
c93 if { c84 }
c93 if { c85 }
c93 if { c86 }
c93 if { c92 }
c94 if { not c93 }
c95 if { c24; c25; c26; c27; c28; c32; c42; c47; c49; c57; c66; c73; c79; c83; c94 }
c96 if { not c95 }
c97 if { c23; c96 }
rule_0 if { c97 }
c98 if { input["action_id"] == "send-info" }
c99 if { input["sender_active_financial_institution"] == true }
c100 if { input["recipient_active_affiliate_of_sender"] == false }
c101 if { input["subject_holds_consumer_of_sender"] == true }
c102 if { input["data_is_npi"] == true }
c103 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c104 if { input["history_consumer_opted_out_since_notice"] == false }
c105 if { c103; c104 }
c106 if { not c105 }
c107 if { input["sender_active_financial_institution"] == true }
c108 if { input["recipient_active_affiliate_of_sender"] == false }
c109 if { input["subject_holds_consumer_of_sender"] == true }
c110 if { input["data_is_npi"] == true }
c111 if { input["purpose_is_perform_services_for_sender"] == true }
c112 if { input["history_notice_of_potential_disclosure"] == "none" }
c113 if { not c112 }
c114 if { input["oracle_confidentiality_agreement_exists"] == true }
c115 if { c107; c108; c109; c110; c111; c113; c114 }
c116 if { not c115 }
c117 if { input["purpose_is_process_consumer_authorized_service"] == true }
c118 if { input["purpose_is_maintain_consumer_account"] == true }
c119 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c120 if { c117 }
c120 if { c118 }
c120 if { c119 }
c121 if { not c120 }
c122 if { input["history_consumer_consent_for_disclosure_received"] == true }
c123 if { not c122 }
c124 if { input["purpose_is_protect_records_security"] == true }
c125 if { input["purpose_is_fraud_prevention"] == true }
c126 if { input["purpose_is_required_risk_control"] == true }
c127 if { input["purpose_is_resolve_customer_dispute"] == true }
c128 if { input["recipient_active_beneficial_interest_holder"] == true }
c129 if { input["recipient_active_financial_representative_of_subject"] == true }
c130 if { c124 }
c130 if { c125 }
c130 if { c126 }
c130 if { c127 }
c130 if { c128 }
c130 if { c129 }
c131 if { not c130 }
c132 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c133 if { input["recipient_active_guaranty_agency"] == true }
c134 if { input["recipient_active_rating_agency_of_sender"] == true }
c135 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c136 if { input["recipient_active_attorney_of_sender"] == true }
c137 if { input["recipient_active_accountant_of_sender"] == true }
c138 if { input["recipient_active_auditor_of_sender"] == true }
c139 if { c132 }
c139 if { c133 }
c139 if { c134 }
c139 if { c135 }
c139 if { c136 }
c139 if { c137 }
c139 if { c138 }
c140 if { not c139 }
c141 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c142 if { input["oracle_in_accordance_with_rfpa"] == true }
c143 if { input["recipient_active_law_enforcement_agency"] == true }
c144 if { input["recipient_active_self_regulatory_org"] == true }
c145 if { input["purpose_is_public_safety_investigation"] == true }
c146 if { c141 }
c146 if { c142 }
c146 if { c143 }
c146 if { c144 }
c146 if { c145 }
c147 if { not c146 }
c148 if { input["recipient_active_consumer_reporting_agency"] == true }
c149 if { input["oracle_in_accordance_with_fcra"] == true }
c150 if { c148; c149 }
c151 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c152 if { c150 }
c152 if { c151 }
c153 if { not c152 }
c154 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c155 if { input["subject_holds_consumer_of_that_unit"] == true }
c156 if { c154; c155 }
c157 if { not c156 }
c158 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c159 if { input["purpose_is_compliance_with_investigation"] == true }
c160 if { input["purpose_is_compliance_with_summons"] == true }
c161 if { input["history_message_responds_to_request_from_recipient"] == true }
c162 if { input["recipient_active_judicial_process"] == true }
c163 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c164 if { c162 }
c164 if { c163 }
c165 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c166 if { c161; c164; c165 }
c167 if { c158 }
c167 if { c159 }
c167 if { c160 }
c167 if { c166 }
c168 if { not c167 }
c169 if { c98; c99; c100; c101; c102; c106; c116; c121; c123; c131; c140; c147; c153; c157; c168 }
rule_1 if { c169 }
