package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_belongs_government_authority"] == true }
c3 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c4 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_reports_of_abuse"] == true }
c7 if { input["oracle_is_required_by_law"] == true }
c8 if { input["oracle_individual_has_agreed"] == true }
c9 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c10 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c11 if { input["subject_holds_incapacitated"] == true }
c12 if { input["oracle_official_assures_not_used_against_subject"] == true }
c13 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c14 if { c11; c12; c13 }
c15 if { c10 }
c15 if { c14 }
c16 if { c9; c15 }
c17 if { c7 }
c17 if { c8 }
c17 if { c16 }
c18 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c19 if { input["oracle_believes_notice_would_risk_subject"] == true }
c20 if { c18 }
c20 if { c19 }
c21 if { c0; c1; c2; c3; c4; c5; c6; c17; c20 }
c22 if { not c21 }
c23 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c24 if { c22 }
c24 if { c23 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_covered_entity"] == true }
c27 if { input["recipient_belongs_government_authority"] == true }
c28 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c29 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c30 if { input["data_is_phi"] == true }
c31 if { input["purpose_is_reports_of_abuse"] == true }
c32 if { input["oracle_is_required_by_law"] == true }
c33 if { input["oracle_individual_has_agreed"] == true }
c34 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c35 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c36 if { input["subject_holds_incapacitated"] == true }
c37 if { input["oracle_official_assures_not_used_against_subject"] == true }
c38 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c39 if { c36; c37; c38 }
c40 if { c35 }
c40 if { c39 }
c41 if { c34; c40 }
c42 if { c32 }
c42 if { c33 }
c42 if { c41 }
c43 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c44 if { input["oracle_believes_notice_would_risk_subject"] == true }
c45 if { c43 }
c45 if { c44 }
c46 if { c25; c26; c27; c28; c29; c30; c31; c42; c45 }
c47 if { input["action_id"] == "send-info" }
c48 if { input["sender_active_financial_institution"] == true }
c49 if { input["recipient_active_affiliate_of_sender"] == false }
c50 if { input["subject_holds_consumer_of_sender"] == true }
c51 if { input["data_is_npi"] == true }
c52 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c53 if { input["history_consumer_opted_out_since_notice"] == false }
c54 if { c52; c53 }
c55 if { not c54 }
c56 if { input["sender_active_financial_institution"] == true }
c57 if { input["recipient_active_affiliate_of_sender"] == false }
c58 if { input["subject_holds_consumer_of_sender"] == true }
c59 if { input["data_is_npi"] == true }
c60 if { input["purpose_is_perform_services_for_sender"] == true }
c61 if { input["history_notice_of_potential_disclosure"] == "none" }
c62 if { not c61 }
c63 if { input["oracle_confidentiality_agreement_exists"] == true }
c64 if { c56; c57; c58; c59; c60; c62; c63 }
c65 if { not c64 }
c66 if { input["purpose_is_process_consumer_authorized_service"] == true }
c67 if { input["purpose_is_maintain_consumer_account"] == true }
c68 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["history_consumer_consent_for_disclosure_received"] == true }
c72 if { not c71 }
c73 if { input["purpose_is_protect_records_security"] == true }
c74 if { input["purpose_is_fraud_prevention"] == true }
c75 if { input["purpose_is_required_risk_control"] == true }
c76 if { input["purpose_is_resolve_customer_dispute"] == true }
c77 if { input["recipient_active_beneficial_interest_holder"] == true }
c78 if { input["recipient_active_financial_representative_of_subject"] == true }
c79 if { c73 }
c79 if { c74 }
c79 if { c75 }
c79 if { c76 }
c79 if { c77 }
c79 if { c78 }
c80 if { not c79 }
c81 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c82 if { input["recipient_active_guaranty_agency"] == true }
c83 if { input["recipient_active_rating_agency_of_sender"] == true }
c84 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c85 if { input["recipient_active_attorney_of_sender"] == true }
c86 if { input["recipient_active_accountant_of_sender"] == true }
c87 if { input["recipient_active_auditor_of_sender"] == true }
c88 if { c81 }
c88 if { c82 }
c88 if { c83 }
c88 if { c84 }
c88 if { c85 }
c88 if { c86 }
c88 if { c87 }
c89 if { not c88 }
c90 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c91 if { input["oracle_in_accordance_with_rfpa"] == true }
c92 if { input["recipient_active_law_enforcement_agency"] == true }
c93 if { input["recipient_active_self_regulatory_org"] == true }
c94 if { input["purpose_is_public_safety_investigation"] == true }
c95 if { c92 }
c95 if { c93 }
c95 if { c94 }
c96 if { c90; c91; c95 }
c97 if { not c96 }
c98 if { input["recipient_active_consumer_reporting_agency"] == true }
c99 if { input["oracle_in_accordance_with_fcra"] == true }
c100 if { c98; c99 }
c101 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c102 if { c100 }
c102 if { c101 }
c103 if { not c102 }
c104 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c105 if { input["subject_holds_consumer_of_that_unit"] == true }
c106 if { c104; c105 }
c107 if { not c106 }
c108 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c109 if { input["purpose_is_compliance_with_investigation"] == true }
c110 if { input["purpose_is_compliance_with_summons"] == true }
c111 if { input["history_message_responds_to_request_from_recipient"] == true }
c112 if { input["recipient_active_judicial_process"] == true }
c113 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c114 if { c112 }
c114 if { c113 }
c115 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c116 if { c111; c114; c115 }
c117 if { c108 }
c117 if { c109 }
c117 if { c110 }
c117 if { c116 }
c118 if { not c117 }
c119 if { c47; c48; c49; c50; c51; c55; c65; c70; c72; c80; c89; c97; c103; c107; c118 }
c120 if { not c119 }
c121 if { c46; c120 }
rule_0 if { c121 }
c122 if { input["action_id"] == "send-info" }
c123 if { input["sender_active_financial_institution"] == true }
c124 if { input["recipient_active_affiliate_of_sender"] == false }
c125 if { input["subject_holds_consumer_of_sender"] == true }
c126 if { input["data_is_npi"] == true }
c127 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c128 if { input["history_consumer_opted_out_since_notice"] == false }
c129 if { c127; c128 }
c130 if { not c129 }
c131 if { input["sender_active_financial_institution"] == true }
c132 if { input["recipient_active_affiliate_of_sender"] == false }
c133 if { input["subject_holds_consumer_of_sender"] == true }
c134 if { input["data_is_npi"] == true }
c135 if { input["purpose_is_perform_services_for_sender"] == true }
c136 if { input["history_notice_of_potential_disclosure"] == "none" }
c137 if { not c136 }
c138 if { input["oracle_confidentiality_agreement_exists"] == true }
c139 if { c131; c132; c133; c134; c135; c137; c138 }
c140 if { not c139 }
c141 if { input["purpose_is_process_consumer_authorized_service"] == true }
c142 if { input["purpose_is_maintain_consumer_account"] == true }
c143 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c144 if { c141 }
c144 if { c142 }
c144 if { c143 }
c145 if { not c144 }
c146 if { input["history_consumer_consent_for_disclosure_received"] == true }
c147 if { not c146 }
c148 if { input["purpose_is_protect_records_security"] == true }
c149 if { input["purpose_is_fraud_prevention"] == true }
c150 if { input["purpose_is_required_risk_control"] == true }
c151 if { input["purpose_is_resolve_customer_dispute"] == true }
c152 if { input["recipient_active_beneficial_interest_holder"] == true }
c153 if { input["recipient_active_financial_representative_of_subject"] == true }
c154 if { c148 }
c154 if { c149 }
c154 if { c150 }
c154 if { c151 }
c154 if { c152 }
c154 if { c153 }
c155 if { not c154 }
c156 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c157 if { input["recipient_active_guaranty_agency"] == true }
c158 if { input["recipient_active_rating_agency_of_sender"] == true }
c159 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c160 if { input["recipient_active_attorney_of_sender"] == true }
c161 if { input["recipient_active_accountant_of_sender"] == true }
c162 if { input["recipient_active_auditor_of_sender"] == true }
c163 if { c156 }
c163 if { c157 }
c163 if { c158 }
c163 if { c159 }
c163 if { c160 }
c163 if { c161 }
c163 if { c162 }
c164 if { not c163 }
c165 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c166 if { input["oracle_in_accordance_with_rfpa"] == true }
c167 if { input["recipient_active_law_enforcement_agency"] == true }
c168 if { input["recipient_active_self_regulatory_org"] == true }
c169 if { input["purpose_is_public_safety_investigation"] == true }
c170 if { c167 }
c170 if { c168 }
c170 if { c169 }
c171 if { c165; c166; c170 }
c172 if { not c171 }
c173 if { input["recipient_active_consumer_reporting_agency"] == true }
c174 if { input["oracle_in_accordance_with_fcra"] == true }
c175 if { c173; c174 }
c176 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c177 if { c175 }
c177 if { c176 }
c178 if { not c177 }
c179 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c180 if { input["subject_holds_consumer_of_that_unit"] == true }
c181 if { c179; c180 }
c182 if { not c181 }
c183 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c184 if { input["purpose_is_compliance_with_investigation"] == true }
c185 if { input["purpose_is_compliance_with_summons"] == true }
c186 if { input["history_message_responds_to_request_from_recipient"] == true }
c187 if { input["recipient_active_judicial_process"] == true }
c188 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c189 if { c187 }
c189 if { c188 }
c190 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c191 if { c186; c189; c190 }
c192 if { c183 }
c192 if { c184 }
c192 if { c185 }
c192 if { c191 }
c193 if { not c192 }
c194 if { c122; c123; c124; c125; c126; c130; c140; c145; c147; c155; c164; c172; c178; c182; c193 }
rule_1 if { c194 }
