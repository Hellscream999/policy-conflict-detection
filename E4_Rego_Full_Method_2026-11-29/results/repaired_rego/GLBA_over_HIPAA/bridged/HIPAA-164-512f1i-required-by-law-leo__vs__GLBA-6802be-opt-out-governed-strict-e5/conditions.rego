package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_law_enforcement"] == true }
c5 if { input["oracle_required_by_law"] == true }
c6 if { input["sender_active_covered_entity"] == true }
c7 if { input["recipient_active_public_health_authority"] == true }
c8 if { input["recipient_active_government_authority"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c11 if { input["data_is_phi"] == true }
c12 if { input["purpose_is_reports_of_child_abuse"] == true }
c13 if { c6; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_covered_entity"] == true }
c16 if { input["recipient_belongs_government_authority"] == true }
c17 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c18 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_reports_of_abuse"] == true }
c21 if { input["oracle_is_required_by_law"] == true }
c22 if { input["oracle_individual_has_agreed"] == true }
c23 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c24 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c25 if { input["subject_holds_incapacitated"] == true }
c26 if { input["oracle_official_assures_not_used_against_subject"] == true }
c27 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c28 if { c25; c26; c27 }
c29 if { c24 }
c29 if { c28 }
c30 if { c23; c29 }
c31 if { c21 }
c31 if { c22 }
c31 if { c30 }
c32 if { c15; c16; c17; c18; c19; c20; c31 }
c33 if { not c32 }
c34 if { c0; c1; c2; c3; c4; c5; c14; c33 }
c35 if { not c34 }
c36 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c37 if { c35 }
c37 if { c36 }
c38 if { input["action_id"] == "send-info" }
c39 if { input["sender_active_covered_entity"] == true }
c40 if { input["recipient_active_law_enforcement_official"] == true }
c41 if { input["data_is_phi"] == true }
c42 if { input["purpose_is_law_enforcement"] == true }
c43 if { input["oracle_required_by_law"] == true }
c44 if { input["sender_active_covered_entity"] == true }
c45 if { input["recipient_active_public_health_authority"] == true }
c46 if { input["recipient_active_government_authority"] == true }
c47 if { c45 }
c47 if { c46 }
c48 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c49 if { input["data_is_phi"] == true }
c50 if { input["purpose_is_reports_of_child_abuse"] == true }
c51 if { c44; c47; c48; c49; c50 }
c52 if { not c51 }
c53 if { input["sender_active_covered_entity"] == true }
c54 if { input["recipient_belongs_government_authority"] == true }
c55 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c56 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c57 if { input["data_is_phi"] == true }
c58 if { input["purpose_is_reports_of_abuse"] == true }
c59 if { input["oracle_is_required_by_law"] == true }
c60 if { input["oracle_individual_has_agreed"] == true }
c61 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c62 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c63 if { input["subject_holds_incapacitated"] == true }
c64 if { input["oracle_official_assures_not_used_against_subject"] == true }
c65 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c66 if { c63; c64; c65 }
c67 if { c62 }
c67 if { c66 }
c68 if { c61; c67 }
c69 if { c59 }
c69 if { c60 }
c69 if { c68 }
c70 if { c53; c54; c55; c56; c57; c58; c69 }
c71 if { not c70 }
c72 if { c38; c39; c40; c41; c42; c43; c52; c71 }
c73 if { input["action_id"] == "send-info" }
c74 if { input["sender_active_financial_institution"] == true }
c75 if { input["recipient_active_affiliate_of_sender"] == false }
c76 if { input["subject_holds_consumer_of_sender"] == true }
c77 if { input["data_is_npi"] == true }
c78 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c79 if { input["history_consumer_opted_out_since_notice"] == false }
c80 if { c78; c79 }
c81 if { not c80 }
c82 if { input["sender_active_financial_institution"] == true }
c83 if { input["recipient_active_affiliate_of_sender"] == false }
c84 if { input["subject_holds_consumer_of_sender"] == true }
c85 if { input["data_is_npi"] == true }
c86 if { input["purpose_is_perform_services_for_sender"] == true }
c87 if { input["history_notice_of_potential_disclosure"] == "none" }
c88 if { not c87 }
c89 if { input["oracle_confidentiality_agreement_exists"] == true }
c90 if { c82; c83; c84; c85; c86; c88; c89 }
c91 if { not c90 }
c92 if { input["purpose_is_process_consumer_authorized_service"] == true }
c93 if { input["purpose_is_maintain_consumer_account"] == true }
c94 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c95 if { c92 }
c95 if { c93 }
c95 if { c94 }
c96 if { not c95 }
c97 if { input["history_consumer_consent_for_disclosure_received"] == true }
c98 if { not c97 }
c99 if { input["purpose_is_protect_records_security"] == true }
c100 if { input["purpose_is_fraud_prevention"] == true }
c101 if { input["purpose_is_required_risk_control"] == true }
c102 if { input["purpose_is_resolve_customer_dispute"] == true }
c103 if { input["recipient_active_beneficial_interest_holder"] == true }
c104 if { input["recipient_active_financial_representative_of_subject"] == true }
c105 if { c99 }
c105 if { c100 }
c105 if { c101 }
c105 if { c102 }
c105 if { c103 }
c105 if { c104 }
c106 if { not c105 }
c107 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c108 if { input["recipient_active_guaranty_agency"] == true }
c109 if { input["recipient_active_rating_agency_of_sender"] == true }
c110 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c111 if { input["recipient_active_attorney_of_sender"] == true }
c112 if { input["recipient_active_accountant_of_sender"] == true }
c113 if { input["recipient_active_auditor_of_sender"] == true }
c114 if { c107 }
c114 if { c108 }
c114 if { c109 }
c114 if { c110 }
c114 if { c111 }
c114 if { c112 }
c114 if { c113 }
c115 if { not c114 }
c116 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c117 if { input["oracle_in_accordance_with_rfpa"] == true }
c118 if { input["recipient_active_law_enforcement_agency"] == true }
c119 if { input["recipient_active_self_regulatory_org"] == true }
c120 if { input["purpose_is_public_safety_investigation"] == true }
c121 if { c118 }
c121 if { c119 }
c121 if { c120 }
c122 if { c116; c117; c121 }
c123 if { not c122 }
c124 if { input["recipient_active_consumer_reporting_agency"] == true }
c125 if { input["oracle_in_accordance_with_fcra"] == true }
c126 if { c124; c125 }
c127 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c128 if { c126 }
c128 if { c127 }
c129 if { not c128 }
c130 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c131 if { input["subject_holds_consumer_of_that_unit"] == true }
c132 if { c130; c131 }
c133 if { not c132 }
c134 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c135 if { input["purpose_is_compliance_with_investigation"] == true }
c136 if { input["purpose_is_compliance_with_summons"] == true }
c137 if { input["history_message_responds_to_request_from_recipient"] == true }
c138 if { input["recipient_active_judicial_process"] == true }
c139 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c140 if { c138 }
c140 if { c139 }
c141 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c142 if { c137; c140; c141 }
c143 if { c134 }
c143 if { c135 }
c143 if { c136 }
c143 if { c142 }
c144 if { not c143 }
c145 if { c73; c74; c75; c76; c77; c81; c91; c96; c98; c106; c115; c123; c129; c133; c144 }
c146 if { not c145 }
c147 if { c72; c146 }
rule_0 if { c147 }
c148 if { input["action_id"] == "send-info" }
c149 if { input["sender_active_financial_institution"] == true }
c150 if { input["recipient_active_affiliate_of_sender"] == false }
c151 if { input["subject_holds_consumer_of_sender"] == true }
c152 if { input["data_is_npi"] == true }
c153 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c154 if { input["history_consumer_opted_out_since_notice"] == false }
c155 if { c153; c154 }
c156 if { not c155 }
c157 if { input["sender_active_financial_institution"] == true }
c158 if { input["recipient_active_affiliate_of_sender"] == false }
c159 if { input["subject_holds_consumer_of_sender"] == true }
c160 if { input["data_is_npi"] == true }
c161 if { input["purpose_is_perform_services_for_sender"] == true }
c162 if { input["history_notice_of_potential_disclosure"] == "none" }
c163 if { not c162 }
c164 if { input["oracle_confidentiality_agreement_exists"] == true }
c165 if { c157; c158; c159; c160; c161; c163; c164 }
c166 if { not c165 }
c167 if { input["purpose_is_process_consumer_authorized_service"] == true }
c168 if { input["purpose_is_maintain_consumer_account"] == true }
c169 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c170 if { c167 }
c170 if { c168 }
c170 if { c169 }
c171 if { not c170 }
c172 if { input["history_consumer_consent_for_disclosure_received"] == true }
c173 if { not c172 }
c174 if { input["purpose_is_protect_records_security"] == true }
c175 if { input["purpose_is_fraud_prevention"] == true }
c176 if { input["purpose_is_required_risk_control"] == true }
c177 if { input["purpose_is_resolve_customer_dispute"] == true }
c178 if { input["recipient_active_beneficial_interest_holder"] == true }
c179 if { input["recipient_active_financial_representative_of_subject"] == true }
c180 if { c174 }
c180 if { c175 }
c180 if { c176 }
c180 if { c177 }
c180 if { c178 }
c180 if { c179 }
c181 if { not c180 }
c182 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c183 if { input["recipient_active_guaranty_agency"] == true }
c184 if { input["recipient_active_rating_agency_of_sender"] == true }
c185 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c186 if { input["recipient_active_attorney_of_sender"] == true }
c187 if { input["recipient_active_accountant_of_sender"] == true }
c188 if { input["recipient_active_auditor_of_sender"] == true }
c189 if { c182 }
c189 if { c183 }
c189 if { c184 }
c189 if { c185 }
c189 if { c186 }
c189 if { c187 }
c189 if { c188 }
c190 if { not c189 }
c191 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c192 if { input["oracle_in_accordance_with_rfpa"] == true }
c193 if { input["recipient_active_law_enforcement_agency"] == true }
c194 if { input["recipient_active_self_regulatory_org"] == true }
c195 if { input["purpose_is_public_safety_investigation"] == true }
c196 if { c193 }
c196 if { c194 }
c196 if { c195 }
c197 if { c191; c192; c196 }
c198 if { not c197 }
c199 if { input["recipient_active_consumer_reporting_agency"] == true }
c200 if { input["oracle_in_accordance_with_fcra"] == true }
c201 if { c199; c200 }
c202 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c203 if { c201 }
c203 if { c202 }
c204 if { not c203 }
c205 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c206 if { input["subject_holds_consumer_of_that_unit"] == true }
c207 if { c205; c206 }
c208 if { not c207 }
c209 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c210 if { input["purpose_is_compliance_with_investigation"] == true }
c211 if { input["purpose_is_compliance_with_summons"] == true }
c212 if { input["history_message_responds_to_request_from_recipient"] == true }
c213 if { input["recipient_active_judicial_process"] == true }
c214 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c215 if { c213 }
c215 if { c214 }
c216 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c217 if { c212; c215; c216 }
c218 if { c209 }
c218 if { c210 }
c218 if { c211 }
c218 if { c217 }
c219 if { not c218 }
c220 if { c148; c149; c150; c151; c152; c156; c166; c171; c173; c181; c190; c198; c204; c208; c219 }
rule_1 if { c220 }
