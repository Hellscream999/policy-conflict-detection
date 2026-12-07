package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_law_enforcement"] == true }
c6 if { input["oracle_required_by_law"] == true }
c7 if { input["sender_active_covered_entity"] == true }
c8 if { input["recipient_active_public_health_authority"] == true }
c9 if { input["recipient_active_government_authority"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c12 if { input["data_is_phi"] == true }
c13 if { input["purpose_is_reports_of_child_abuse"] == true }
c14 if { c7; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_belongs_government_authority"] == true }
c18 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c19 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["purpose_is_reports_of_abuse"] == true }
c22 if { input["oracle_is_required_by_law"] == true }
c23 if { input["oracle_individual_has_agreed"] == true }
c24 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c25 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c26 if { input["subject_holds_incapacitated"] == true }
c27 if { input["oracle_official_assures_not_used_against_subject"] == true }
c28 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c29 if { c26; c27; c28 }
c30 if { c25 }
c30 if { c29 }
c31 if { c24; c30 }
c32 if { c22 }
c32 if { c23 }
c32 if { c31 }
c33 if { c16; c17; c18; c19; c20; c21; c32 }
c34 if { not c33 }
c35 if { c1; c2; c3; c4; c5; c6; c15; c34 }
c36 if { input["action_id"] == "send-info" }
c37 if { input["sender_active_financial_institution"] == true }
c38 if { input["recipient_active_affiliate_of_sender"] == false }
c39 if { input["subject_holds_consumer_of_sender"] == true }
c40 if { input["data_is_npi"] == true }
c41 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c42 if { input["history_consumer_opted_out_since_notice"] == false }
c43 if { c41; c42 }
c44 if { not c43 }
c45 if { input["sender_active_financial_institution"] == true }
c46 if { input["recipient_active_affiliate_of_sender"] == false }
c47 if { input["subject_holds_consumer_of_sender"] == true }
c48 if { input["data_is_npi"] == true }
c49 if { input["purpose_is_perform_services_for_sender"] == true }
c50 if { input["history_notice_of_potential_disclosure"] == "none" }
c51 if { not c50 }
c52 if { input["oracle_confidentiality_agreement_exists"] == true }
c53 if { c45; c46; c47; c48; c49; c51; c52 }
c54 if { not c53 }
c55 if { input["purpose_is_process_consumer_authorized_service"] == true }
c56 if { input["purpose_is_maintain_consumer_account"] == true }
c57 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c58 if { c55 }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["history_consumer_consent_for_disclosure_received"] == true }
c61 if { not c60 }
c62 if { input["purpose_is_protect_records_security"] == true }
c63 if { input["purpose_is_fraud_prevention"] == true }
c64 if { input["purpose_is_required_risk_control"] == true }
c65 if { input["purpose_is_resolve_customer_dispute"] == true }
c66 if { input["recipient_active_beneficial_interest_holder"] == true }
c67 if { input["recipient_active_financial_representative_of_subject"] == true }
c68 if { c62 }
c68 if { c63 }
c68 if { c64 }
c68 if { c65 }
c68 if { c66 }
c68 if { c67 }
c69 if { not c68 }
c70 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c71 if { input["recipient_active_guaranty_agency"] == true }
c72 if { input["recipient_active_rating_agency_of_sender"] == true }
c73 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c74 if { input["recipient_active_attorney_of_sender"] == true }
c75 if { input["recipient_active_accountant_of_sender"] == true }
c76 if { input["recipient_active_auditor_of_sender"] == true }
c77 if { c70 }
c77 if { c71 }
c77 if { c72 }
c77 if { c73 }
c77 if { c74 }
c77 if { c75 }
c77 if { c76 }
c78 if { not c77 }
c79 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c80 if { input["oracle_in_accordance_with_rfpa"] == true }
c81 if { input["recipient_active_law_enforcement_agency"] == true }
c82 if { input["recipient_active_self_regulatory_org"] == true }
c83 if { input["purpose_is_public_safety_investigation"] == true }
c84 if { c81 }
c84 if { c82 }
c84 if { c83 }
c85 if { c79; c80; c84 }
c86 if { not c85 }
c87 if { input["recipient_active_consumer_reporting_agency"] == true }
c88 if { input["oracle_in_accordance_with_fcra"] == true }
c89 if { c87; c88 }
c90 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c91 if { c89 }
c91 if { c90 }
c92 if { not c91 }
c93 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c94 if { input["subject_holds_consumer_of_that_unit"] == true }
c95 if { c93; c94 }
c96 if { not c95 }
c97 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c98 if { input["purpose_is_compliance_with_investigation"] == true }
c99 if { input["purpose_is_compliance_with_summons"] == true }
c100 if { input["history_message_responds_to_request_from_recipient"] == true }
c101 if { input["recipient_active_judicial_process"] == true }
c102 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c103 if { c101 }
c103 if { c102 }
c104 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c105 if { c100; c103; c104 }
c106 if { c97 }
c106 if { c98 }
c106 if { c99 }
c106 if { c105 }
c107 if { not c106 }
c108 if { c36; c37; c38; c39; c40; c44; c54; c59; c61; c69; c78; c86; c92; c96; c107 }
c109 if { not c108 }
c110 if { c35; c109 }
rule_0 if { c110 }
c111 if { input["action_id"] == "send-info" }
c112 if { input["sender_active_financial_institution"] == true }
c113 if { input["recipient_active_affiliate_of_sender"] == false }
c114 if { input["subject_holds_consumer_of_sender"] == true }
c115 if { input["data_is_npi"] == true }
c116 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c117 if { input["history_consumer_opted_out_since_notice"] == false }
c118 if { c116; c117 }
c119 if { not c118 }
c120 if { input["sender_active_financial_institution"] == true }
c121 if { input["recipient_active_affiliate_of_sender"] == false }
c122 if { input["subject_holds_consumer_of_sender"] == true }
c123 if { input["data_is_npi"] == true }
c124 if { input["purpose_is_perform_services_for_sender"] == true }
c125 if { input["history_notice_of_potential_disclosure"] == "none" }
c126 if { not c125 }
c127 if { input["oracle_confidentiality_agreement_exists"] == true }
c128 if { c120; c121; c122; c123; c124; c126; c127 }
c129 if { not c128 }
c130 if { input["purpose_is_process_consumer_authorized_service"] == true }
c131 if { input["purpose_is_maintain_consumer_account"] == true }
c132 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c133 if { c130 }
c133 if { c131 }
c133 if { c132 }
c134 if { not c133 }
c135 if { input["history_consumer_consent_for_disclosure_received"] == true }
c136 if { not c135 }
c137 if { input["purpose_is_protect_records_security"] == true }
c138 if { input["purpose_is_fraud_prevention"] == true }
c139 if { input["purpose_is_required_risk_control"] == true }
c140 if { input["purpose_is_resolve_customer_dispute"] == true }
c141 if { input["recipient_active_beneficial_interest_holder"] == true }
c142 if { input["recipient_active_financial_representative_of_subject"] == true }
c143 if { c137 }
c143 if { c138 }
c143 if { c139 }
c143 if { c140 }
c143 if { c141 }
c143 if { c142 }
c144 if { not c143 }
c145 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c146 if { input["recipient_active_guaranty_agency"] == true }
c147 if { input["recipient_active_rating_agency_of_sender"] == true }
c148 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c149 if { input["recipient_active_attorney_of_sender"] == true }
c150 if { input["recipient_active_accountant_of_sender"] == true }
c151 if { input["recipient_active_auditor_of_sender"] == true }
c152 if { c145 }
c152 if { c146 }
c152 if { c147 }
c152 if { c148 }
c152 if { c149 }
c152 if { c150 }
c152 if { c151 }
c153 if { not c152 }
c154 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c155 if { input["oracle_in_accordance_with_rfpa"] == true }
c156 if { input["recipient_active_law_enforcement_agency"] == true }
c157 if { input["recipient_active_self_regulatory_org"] == true }
c158 if { input["purpose_is_public_safety_investigation"] == true }
c159 if { c156 }
c159 if { c157 }
c159 if { c158 }
c160 if { c154; c155; c159 }
c161 if { not c160 }
c162 if { input["recipient_active_consumer_reporting_agency"] == true }
c163 if { input["oracle_in_accordance_with_fcra"] == true }
c164 if { c162; c163 }
c165 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c166 if { c164 }
c166 if { c165 }
c167 if { not c166 }
c168 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c169 if { input["subject_holds_consumer_of_that_unit"] == true }
c170 if { c168; c169 }
c171 if { not c170 }
c172 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c173 if { input["purpose_is_compliance_with_investigation"] == true }
c174 if { input["purpose_is_compliance_with_summons"] == true }
c175 if { input["history_message_responds_to_request_from_recipient"] == true }
c176 if { input["recipient_active_judicial_process"] == true }
c177 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c178 if { c176 }
c178 if { c177 }
c179 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c180 if { c175; c178; c179 }
c181 if { c172 }
c181 if { c173 }
c181 if { c174 }
c181 if { c180 }
c182 if { not c181 }
c183 if { c111; c112; c113; c114; c115; c119; c129; c134; c136; c144; c153; c161; c167; c171; c182 }
rule_1 if { c183 }
