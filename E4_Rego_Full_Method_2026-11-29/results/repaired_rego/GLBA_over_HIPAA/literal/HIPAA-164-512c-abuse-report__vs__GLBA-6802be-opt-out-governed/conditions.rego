package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_belongs_government_authority"] == true }
c4 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c5 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_reports_of_abuse"] == true }
c8 if { input["oracle_is_required_by_law"] == true }
c9 if { input["oracle_individual_has_agreed"] == true }
c10 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c11 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c12 if { input["subject_holds_incapacitated"] == true }
c13 if { input["oracle_official_assures_not_used_against_subject"] == true }
c14 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c15 if { c12; c13; c14 }
c16 if { c11 }
c16 if { c15 }
c17 if { c10; c16 }
c18 if { c8 }
c18 if { c9 }
c18 if { c17 }
c19 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c20 if { input["oracle_believes_notice_would_risk_subject"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { c1; c2; c3; c4; c5; c6; c7; c18; c21 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c29 if { input["history_consumer_opted_out_since_notice"] == false }
c30 if { c28; c29 }
c31 if { not c30 }
c32 if { input["sender_active_financial_institution"] == true }
c33 if { input["recipient_active_affiliate_of_sender"] == false }
c34 if { input["subject_holds_consumer_of_sender"] == true }
c35 if { input["data_is_npi"] == true }
c36 if { input["purpose_is_perform_services_for_sender"] == true }
c37 if { input["history_notice_of_potential_disclosure"] == "none" }
c38 if { not c37 }
c39 if { input["oracle_confidentiality_agreement_exists"] == true }
c40 if { c32; c33; c34; c35; c36; c38; c39 }
c41 if { not c40 }
c42 if { input["purpose_is_process_consumer_authorized_service"] == true }
c43 if { input["purpose_is_maintain_consumer_account"] == true }
c44 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["history_consumer_consent_for_disclosure_received"] == true }
c48 if { not c47 }
c49 if { input["purpose_is_protect_records_security"] == true }
c50 if { input["purpose_is_fraud_prevention"] == true }
c51 if { input["purpose_is_required_risk_control"] == true }
c52 if { input["purpose_is_resolve_customer_dispute"] == true }
c53 if { input["recipient_active_beneficial_interest_holder"] == true }
c54 if { input["recipient_active_financial_representative_of_subject"] == true }
c55 if { c49 }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c58 if { input["recipient_active_guaranty_agency"] == true }
c59 if { input["recipient_active_rating_agency_of_sender"] == true }
c60 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c61 if { input["recipient_active_attorney_of_sender"] == true }
c62 if { input["recipient_active_accountant_of_sender"] == true }
c63 if { input["recipient_active_auditor_of_sender"] == true }
c64 if { c57 }
c64 if { c58 }
c64 if { c59 }
c64 if { c60 }
c64 if { c61 }
c64 if { c62 }
c64 if { c63 }
c65 if { not c64 }
c66 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c67 if { input["oracle_in_accordance_with_rfpa"] == true }
c68 if { input["recipient_active_law_enforcement_agency"] == true }
c69 if { input["recipient_active_self_regulatory_org"] == true }
c70 if { input["purpose_is_public_safety_investigation"] == true }
c71 if { c66 }
c71 if { c67 }
c71 if { c68 }
c71 if { c69 }
c71 if { c70 }
c72 if { not c71 }
c73 if { input["recipient_active_consumer_reporting_agency"] == true }
c74 if { input["oracle_in_accordance_with_fcra"] == true }
c75 if { c73; c74 }
c76 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c77 if { c75 }
c77 if { c76 }
c78 if { not c77 }
c79 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c80 if { input["subject_holds_consumer_of_that_unit"] == true }
c81 if { c79; c80 }
c82 if { not c81 }
c83 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c84 if { input["purpose_is_compliance_with_investigation"] == true }
c85 if { input["purpose_is_compliance_with_summons"] == true }
c86 if { input["history_message_responds_to_request_from_recipient"] == true }
c87 if { input["recipient_active_judicial_process"] == true }
c88 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c89 if { c87 }
c89 if { c88 }
c90 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c91 if { c86; c89; c90 }
c92 if { c83 }
c92 if { c84 }
c92 if { c85 }
c92 if { c91 }
c93 if { not c92 }
c94 if { c23; c24; c25; c26; c27; c31; c41; c46; c48; c56; c65; c72; c78; c82; c93 }
c95 if { not c94 }
c96 if { c22; c95 }
rule_0 if { c96 }
c97 if { input["action_id"] == "send-info" }
c98 if { input["sender_active_financial_institution"] == true }
c99 if { input["recipient_active_affiliate_of_sender"] == false }
c100 if { input["subject_holds_consumer_of_sender"] == true }
c101 if { input["data_is_npi"] == true }
c102 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c103 if { input["history_consumer_opted_out_since_notice"] == false }
c104 if { c102; c103 }
c105 if { not c104 }
c106 if { input["sender_active_financial_institution"] == true }
c107 if { input["recipient_active_affiliate_of_sender"] == false }
c108 if { input["subject_holds_consumer_of_sender"] == true }
c109 if { input["data_is_npi"] == true }
c110 if { input["purpose_is_perform_services_for_sender"] == true }
c111 if { input["history_notice_of_potential_disclosure"] == "none" }
c112 if { not c111 }
c113 if { input["oracle_confidentiality_agreement_exists"] == true }
c114 if { c106; c107; c108; c109; c110; c112; c113 }
c115 if { not c114 }
c116 if { input["purpose_is_process_consumer_authorized_service"] == true }
c117 if { input["purpose_is_maintain_consumer_account"] == true }
c118 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c119 if { c116 }
c119 if { c117 }
c119 if { c118 }
c120 if { not c119 }
c121 if { input["history_consumer_consent_for_disclosure_received"] == true }
c122 if { not c121 }
c123 if { input["purpose_is_protect_records_security"] == true }
c124 if { input["purpose_is_fraud_prevention"] == true }
c125 if { input["purpose_is_required_risk_control"] == true }
c126 if { input["purpose_is_resolve_customer_dispute"] == true }
c127 if { input["recipient_active_beneficial_interest_holder"] == true }
c128 if { input["recipient_active_financial_representative_of_subject"] == true }
c129 if { c123 }
c129 if { c124 }
c129 if { c125 }
c129 if { c126 }
c129 if { c127 }
c129 if { c128 }
c130 if { not c129 }
c131 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c132 if { input["recipient_active_guaranty_agency"] == true }
c133 if { input["recipient_active_rating_agency_of_sender"] == true }
c134 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c135 if { input["recipient_active_attorney_of_sender"] == true }
c136 if { input["recipient_active_accountant_of_sender"] == true }
c137 if { input["recipient_active_auditor_of_sender"] == true }
c138 if { c131 }
c138 if { c132 }
c138 if { c133 }
c138 if { c134 }
c138 if { c135 }
c138 if { c136 }
c138 if { c137 }
c139 if { not c138 }
c140 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c141 if { input["oracle_in_accordance_with_rfpa"] == true }
c142 if { input["recipient_active_law_enforcement_agency"] == true }
c143 if { input["recipient_active_self_regulatory_org"] == true }
c144 if { input["purpose_is_public_safety_investigation"] == true }
c145 if { c140 }
c145 if { c141 }
c145 if { c142 }
c145 if { c143 }
c145 if { c144 }
c146 if { not c145 }
c147 if { input["recipient_active_consumer_reporting_agency"] == true }
c148 if { input["oracle_in_accordance_with_fcra"] == true }
c149 if { c147; c148 }
c150 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c151 if { c149 }
c151 if { c150 }
c152 if { not c151 }
c153 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c154 if { input["subject_holds_consumer_of_that_unit"] == true }
c155 if { c153; c154 }
c156 if { not c155 }
c157 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c158 if { input["purpose_is_compliance_with_investigation"] == true }
c159 if { input["purpose_is_compliance_with_summons"] == true }
c160 if { input["history_message_responds_to_request_from_recipient"] == true }
c161 if { input["recipient_active_judicial_process"] == true }
c162 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c163 if { c161 }
c163 if { c162 }
c164 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c165 if { c160; c163; c164 }
c166 if { c157 }
c166 if { c158 }
c166 if { c159 }
c166 if { c165 }
c167 if { not c166 }
c168 if { c97; c98; c99; c100; c101; c105; c115; c120; c122; c130; c139; c146; c152; c156; c167 }
rule_1 if { c168 }
