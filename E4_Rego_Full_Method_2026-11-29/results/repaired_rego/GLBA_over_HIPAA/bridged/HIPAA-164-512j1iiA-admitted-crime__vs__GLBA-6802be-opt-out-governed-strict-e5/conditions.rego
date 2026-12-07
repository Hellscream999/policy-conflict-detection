package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c5 if { input["oracle_consistent_with_applicable_law"] == true }
c6 if { input["history_admission_of_crime_received_from_subject"] == true }
c7 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c8 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c9 if { not c8 }
c10 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c11 if { not c10 }
c12 if { input["data_is_from_subject_admission_statement"] == true }
c13 if { input["data_is_name_and_address"] == true }
c14 if { input["data_is_date_and_place_of_birth"] == true }
c15 if { input["data_is_social_security_number"] == true }
c16 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c17 if { input["data_is_type_of_injury"] == true }
c18 if { input["data_is_date_and_time_of_treatment"] == true }
c19 if { input["data_is_date_and_time_of_death"] == true }
c20 if { input["data_is_distinguishing_physical_characteristics"] == true }
c21 if { c12 }
c21 if { c13 }
c21 if { c14 }
c21 if { c15 }
c21 if { c16 }
c21 if { c17 }
c21 if { c18 }
c21 if { c19 }
c21 if { c20 }
c22 if { c0; c1; c2; c3; c4; c5; c6; c7; c9; c11; c21 }
c23 if { not c22 }
c24 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_covered_entity"] == true }
c28 if { input["recipient_active_law_enforcement_official"] == true }
c29 if { input["data_is_phi"] == true }
c30 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c31 if { input["oracle_consistent_with_applicable_law"] == true }
c32 if { input["history_admission_of_crime_received_from_subject"] == true }
c33 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c34 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c35 if { not c34 }
c36 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c37 if { not c36 }
c38 if { input["data_is_from_subject_admission_statement"] == true }
c39 if { input["data_is_name_and_address"] == true }
c40 if { input["data_is_date_and_place_of_birth"] == true }
c41 if { input["data_is_social_security_number"] == true }
c42 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c43 if { input["data_is_type_of_injury"] == true }
c44 if { input["data_is_date_and_time_of_treatment"] == true }
c45 if { input["data_is_date_and_time_of_death"] == true }
c46 if { input["data_is_distinguishing_physical_characteristics"] == true }
c47 if { c38 }
c47 if { c39 }
c47 if { c40 }
c47 if { c41 }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { c26; c27; c28; c29; c30; c31; c32; c33; c35; c37; c47 }
c49 if { input["action_id"] == "send-info" }
c50 if { input["sender_active_financial_institution"] == true }
c51 if { input["recipient_active_affiliate_of_sender"] == false }
c52 if { input["subject_holds_consumer_of_sender"] == true }
c53 if { input["data_is_npi"] == true }
c54 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c55 if { input["history_consumer_opted_out_since_notice"] == false }
c56 if { c54; c55 }
c57 if { not c56 }
c58 if { input["sender_active_financial_institution"] == true }
c59 if { input["recipient_active_affiliate_of_sender"] == false }
c60 if { input["subject_holds_consumer_of_sender"] == true }
c61 if { input["data_is_npi"] == true }
c62 if { input["purpose_is_perform_services_for_sender"] == true }
c63 if { input["history_notice_of_potential_disclosure"] == "none" }
c64 if { not c63 }
c65 if { input["oracle_confidentiality_agreement_exists"] == true }
c66 if { c58; c59; c60; c61; c62; c64; c65 }
c67 if { not c66 }
c68 if { input["purpose_is_process_consumer_authorized_service"] == true }
c69 if { input["purpose_is_maintain_consumer_account"] == true }
c70 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c71 if { c68 }
c71 if { c69 }
c71 if { c70 }
c72 if { not c71 }
c73 if { input["history_consumer_consent_for_disclosure_received"] == true }
c74 if { not c73 }
c75 if { input["purpose_is_protect_records_security"] == true }
c76 if { input["purpose_is_fraud_prevention"] == true }
c77 if { input["purpose_is_required_risk_control"] == true }
c78 if { input["purpose_is_resolve_customer_dispute"] == true }
c79 if { input["recipient_active_beneficial_interest_holder"] == true }
c80 if { input["recipient_active_financial_representative_of_subject"] == true }
c81 if { c75 }
c81 if { c76 }
c81 if { c77 }
c81 if { c78 }
c81 if { c79 }
c81 if { c80 }
c82 if { not c81 }
c83 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c84 if { input["recipient_active_guaranty_agency"] == true }
c85 if { input["recipient_active_rating_agency_of_sender"] == true }
c86 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c87 if { input["recipient_active_attorney_of_sender"] == true }
c88 if { input["recipient_active_accountant_of_sender"] == true }
c89 if { input["recipient_active_auditor_of_sender"] == true }
c90 if { c83 }
c90 if { c84 }
c90 if { c85 }
c90 if { c86 }
c90 if { c87 }
c90 if { c88 }
c90 if { c89 }
c91 if { not c90 }
c92 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c93 if { input["oracle_in_accordance_with_rfpa"] == true }
c94 if { input["recipient_active_law_enforcement_agency"] == true }
c95 if { input["recipient_active_self_regulatory_org"] == true }
c96 if { input["purpose_is_public_safety_investigation"] == true }
c97 if { c94 }
c97 if { c95 }
c97 if { c96 }
c98 if { c92; c93; c97 }
c99 if { not c98 }
c100 if { input["recipient_active_consumer_reporting_agency"] == true }
c101 if { input["oracle_in_accordance_with_fcra"] == true }
c102 if { c100; c101 }
c103 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c104 if { c102 }
c104 if { c103 }
c105 if { not c104 }
c106 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c107 if { input["subject_holds_consumer_of_that_unit"] == true }
c108 if { c106; c107 }
c109 if { not c108 }
c110 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c111 if { input["purpose_is_compliance_with_investigation"] == true }
c112 if { input["purpose_is_compliance_with_summons"] == true }
c113 if { input["history_message_responds_to_request_from_recipient"] == true }
c114 if { input["recipient_active_judicial_process"] == true }
c115 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c116 if { c114 }
c116 if { c115 }
c117 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c118 if { c113; c116; c117 }
c119 if { c110 }
c119 if { c111 }
c119 if { c112 }
c119 if { c118 }
c120 if { not c119 }
c121 if { c49; c50; c51; c52; c53; c57; c67; c72; c74; c82; c91; c99; c105; c109; c120 }
c122 if { not c121 }
c123 if { c48; c122 }
rule_0 if { c123 }
c124 if { input["action_id"] == "send-info" }
c125 if { input["sender_active_financial_institution"] == true }
c126 if { input["recipient_active_affiliate_of_sender"] == false }
c127 if { input["subject_holds_consumer_of_sender"] == true }
c128 if { input["data_is_npi"] == true }
c129 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c130 if { input["history_consumer_opted_out_since_notice"] == false }
c131 if { c129; c130 }
c132 if { not c131 }
c133 if { input["sender_active_financial_institution"] == true }
c134 if { input["recipient_active_affiliate_of_sender"] == false }
c135 if { input["subject_holds_consumer_of_sender"] == true }
c136 if { input["data_is_npi"] == true }
c137 if { input["purpose_is_perform_services_for_sender"] == true }
c138 if { input["history_notice_of_potential_disclosure"] == "none" }
c139 if { not c138 }
c140 if { input["oracle_confidentiality_agreement_exists"] == true }
c141 if { c133; c134; c135; c136; c137; c139; c140 }
c142 if { not c141 }
c143 if { input["purpose_is_process_consumer_authorized_service"] == true }
c144 if { input["purpose_is_maintain_consumer_account"] == true }
c145 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c146 if { c143 }
c146 if { c144 }
c146 if { c145 }
c147 if { not c146 }
c148 if { input["history_consumer_consent_for_disclosure_received"] == true }
c149 if { not c148 }
c150 if { input["purpose_is_protect_records_security"] == true }
c151 if { input["purpose_is_fraud_prevention"] == true }
c152 if { input["purpose_is_required_risk_control"] == true }
c153 if { input["purpose_is_resolve_customer_dispute"] == true }
c154 if { input["recipient_active_beneficial_interest_holder"] == true }
c155 if { input["recipient_active_financial_representative_of_subject"] == true }
c156 if { c150 }
c156 if { c151 }
c156 if { c152 }
c156 if { c153 }
c156 if { c154 }
c156 if { c155 }
c157 if { not c156 }
c158 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c159 if { input["recipient_active_guaranty_agency"] == true }
c160 if { input["recipient_active_rating_agency_of_sender"] == true }
c161 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c162 if { input["recipient_active_attorney_of_sender"] == true }
c163 if { input["recipient_active_accountant_of_sender"] == true }
c164 if { input["recipient_active_auditor_of_sender"] == true }
c165 if { c158 }
c165 if { c159 }
c165 if { c160 }
c165 if { c161 }
c165 if { c162 }
c165 if { c163 }
c165 if { c164 }
c166 if { not c165 }
c167 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c168 if { input["oracle_in_accordance_with_rfpa"] == true }
c169 if { input["recipient_active_law_enforcement_agency"] == true }
c170 if { input["recipient_active_self_regulatory_org"] == true }
c171 if { input["purpose_is_public_safety_investigation"] == true }
c172 if { c169 }
c172 if { c170 }
c172 if { c171 }
c173 if { c167; c168; c172 }
c174 if { not c173 }
c175 if { input["recipient_active_consumer_reporting_agency"] == true }
c176 if { input["oracle_in_accordance_with_fcra"] == true }
c177 if { c175; c176 }
c178 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c179 if { c177 }
c179 if { c178 }
c180 if { not c179 }
c181 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c182 if { input["subject_holds_consumer_of_that_unit"] == true }
c183 if { c181; c182 }
c184 if { not c183 }
c185 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c186 if { input["purpose_is_compliance_with_investigation"] == true }
c187 if { input["purpose_is_compliance_with_summons"] == true }
c188 if { input["history_message_responds_to_request_from_recipient"] == true }
c189 if { input["recipient_active_judicial_process"] == true }
c190 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c191 if { c189 }
c191 if { c190 }
c192 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c193 if { c188; c191; c192 }
c194 if { c185 }
c194 if { c186 }
c194 if { c187 }
c194 if { c193 }
c195 if { not c194 }
c196 if { c124; c125; c126; c127; c128; c132; c142; c147; c149; c157; c166; c174; c180; c184; c195 }
rule_1 if { c196 }
