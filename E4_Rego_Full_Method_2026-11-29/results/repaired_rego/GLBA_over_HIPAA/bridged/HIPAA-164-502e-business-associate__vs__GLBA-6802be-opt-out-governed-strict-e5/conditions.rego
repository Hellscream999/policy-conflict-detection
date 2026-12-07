package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_business_associate_of_sender"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["history_business_associate_contract_164_504e_sent"] == true }
c5 if { input["sender_active_covered_entity"] == true }
c6 if { input["recipient_active_provider_of_subject"] == true }
c7 if { input["purpose_is_treatment"] == true }
c8 if { c5; c6; c7 }
c9 if { not c8 }
c10 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c11 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c12 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c13 if { c10; c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_agency"] == true }
c16 if { input["recipient_active_government_health_plan"] == true }
c17 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c18 if { input["history_recipient_collected_eligibility_info"] == false }
c19 if { c17 }
c19 if { c18 }
c20 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c21 if { c15; c16; c19; c20 }
c22 if { not c21 }
c23 if { c0; c1; c2; c3; c4; c9; c14; c22 }
c24 if { not c23 }
c25 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c26 if { c24 }
c26 if { c25 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_covered_entity"] == true }
c29 if { input["recipient_active_business_associate_of_sender"] == true }
c30 if { input["data_is_phi"] == true }
c31 if { input["history_business_associate_contract_164_504e_sent"] == true }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["recipient_active_provider_of_subject"] == true }
c34 if { input["purpose_is_treatment"] == true }
c35 if { c32; c33; c34 }
c36 if { not c35 }
c37 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c38 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c39 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c40 if { c37; c38; c39 }
c41 if { not c40 }
c42 if { input["sender_active_agency"] == true }
c43 if { input["recipient_active_government_health_plan"] == true }
c44 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c45 if { input["history_recipient_collected_eligibility_info"] == false }
c46 if { c44 }
c46 if { c45 }
c47 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c48 if { c42; c43; c46; c47 }
c49 if { not c48 }
c50 if { c27; c28; c29; c30; c31; c36; c41; c49 }
c51 if { input["action_id"] == "send-info" }
c52 if { input["sender_active_financial_institution"] == true }
c53 if { input["recipient_active_affiliate_of_sender"] == false }
c54 if { input["subject_holds_consumer_of_sender"] == true }
c55 if { input["data_is_npi"] == true }
c56 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c57 if { input["history_consumer_opted_out_since_notice"] == false }
c58 if { c56; c57 }
c59 if { not c58 }
c60 if { input["sender_active_financial_institution"] == true }
c61 if { input["recipient_active_affiliate_of_sender"] == false }
c62 if { input["subject_holds_consumer_of_sender"] == true }
c63 if { input["data_is_npi"] == true }
c64 if { input["purpose_is_perform_services_for_sender"] == true }
c65 if { input["history_notice_of_potential_disclosure"] == "none" }
c66 if { not c65 }
c67 if { input["oracle_confidentiality_agreement_exists"] == true }
c68 if { c60; c61; c62; c63; c64; c66; c67 }
c69 if { not c68 }
c70 if { input["purpose_is_process_consumer_authorized_service"] == true }
c71 if { input["purpose_is_maintain_consumer_account"] == true }
c72 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c73 if { c70 }
c73 if { c71 }
c73 if { c72 }
c74 if { not c73 }
c75 if { input["history_consumer_consent_for_disclosure_received"] == true }
c76 if { not c75 }
c77 if { input["purpose_is_protect_records_security"] == true }
c78 if { input["purpose_is_fraud_prevention"] == true }
c79 if { input["purpose_is_required_risk_control"] == true }
c80 if { input["purpose_is_resolve_customer_dispute"] == true }
c81 if { input["recipient_active_beneficial_interest_holder"] == true }
c82 if { input["recipient_active_financial_representative_of_subject"] == true }
c83 if { c77 }
c83 if { c78 }
c83 if { c79 }
c83 if { c80 }
c83 if { c81 }
c83 if { c82 }
c84 if { not c83 }
c85 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c86 if { input["recipient_active_guaranty_agency"] == true }
c87 if { input["recipient_active_rating_agency_of_sender"] == true }
c88 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c89 if { input["recipient_active_attorney_of_sender"] == true }
c90 if { input["recipient_active_accountant_of_sender"] == true }
c91 if { input["recipient_active_auditor_of_sender"] == true }
c92 if { c85 }
c92 if { c86 }
c92 if { c87 }
c92 if { c88 }
c92 if { c89 }
c92 if { c90 }
c92 if { c91 }
c93 if { not c92 }
c94 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c95 if { input["oracle_in_accordance_with_rfpa"] == true }
c96 if { input["recipient_active_law_enforcement_agency"] == true }
c97 if { input["recipient_active_self_regulatory_org"] == true }
c98 if { input["purpose_is_public_safety_investigation"] == true }
c99 if { c96 }
c99 if { c97 }
c99 if { c98 }
c100 if { c94; c95; c99 }
c101 if { not c100 }
c102 if { input["recipient_active_consumer_reporting_agency"] == true }
c103 if { input["oracle_in_accordance_with_fcra"] == true }
c104 if { c102; c103 }
c105 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c106 if { c104 }
c106 if { c105 }
c107 if { not c106 }
c108 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c109 if { input["subject_holds_consumer_of_that_unit"] == true }
c110 if { c108; c109 }
c111 if { not c110 }
c112 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c113 if { input["purpose_is_compliance_with_investigation"] == true }
c114 if { input["purpose_is_compliance_with_summons"] == true }
c115 if { input["history_message_responds_to_request_from_recipient"] == true }
c116 if { input["recipient_active_judicial_process"] == true }
c117 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c118 if { c116 }
c118 if { c117 }
c119 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c120 if { c115; c118; c119 }
c121 if { c112 }
c121 if { c113 }
c121 if { c114 }
c121 if { c120 }
c122 if { not c121 }
c123 if { c51; c52; c53; c54; c55; c59; c69; c74; c76; c84; c93; c101; c107; c111; c122 }
c124 if { not c123 }
c125 if { c50; c124 }
rule_0 if { c125 }
c126 if { input["action_id"] == "send-info" }
c127 if { input["sender_active_financial_institution"] == true }
c128 if { input["recipient_active_affiliate_of_sender"] == false }
c129 if { input["subject_holds_consumer_of_sender"] == true }
c130 if { input["data_is_npi"] == true }
c131 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c132 if { input["history_consumer_opted_out_since_notice"] == false }
c133 if { c131; c132 }
c134 if { not c133 }
c135 if { input["sender_active_financial_institution"] == true }
c136 if { input["recipient_active_affiliate_of_sender"] == false }
c137 if { input["subject_holds_consumer_of_sender"] == true }
c138 if { input["data_is_npi"] == true }
c139 if { input["purpose_is_perform_services_for_sender"] == true }
c140 if { input["history_notice_of_potential_disclosure"] == "none" }
c141 if { not c140 }
c142 if { input["oracle_confidentiality_agreement_exists"] == true }
c143 if { c135; c136; c137; c138; c139; c141; c142 }
c144 if { not c143 }
c145 if { input["purpose_is_process_consumer_authorized_service"] == true }
c146 if { input["purpose_is_maintain_consumer_account"] == true }
c147 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c148 if { c145 }
c148 if { c146 }
c148 if { c147 }
c149 if { not c148 }
c150 if { input["history_consumer_consent_for_disclosure_received"] == true }
c151 if { not c150 }
c152 if { input["purpose_is_protect_records_security"] == true }
c153 if { input["purpose_is_fraud_prevention"] == true }
c154 if { input["purpose_is_required_risk_control"] == true }
c155 if { input["purpose_is_resolve_customer_dispute"] == true }
c156 if { input["recipient_active_beneficial_interest_holder"] == true }
c157 if { input["recipient_active_financial_representative_of_subject"] == true }
c158 if { c152 }
c158 if { c153 }
c158 if { c154 }
c158 if { c155 }
c158 if { c156 }
c158 if { c157 }
c159 if { not c158 }
c160 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c161 if { input["recipient_active_guaranty_agency"] == true }
c162 if { input["recipient_active_rating_agency_of_sender"] == true }
c163 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c164 if { input["recipient_active_attorney_of_sender"] == true }
c165 if { input["recipient_active_accountant_of_sender"] == true }
c166 if { input["recipient_active_auditor_of_sender"] == true }
c167 if { c160 }
c167 if { c161 }
c167 if { c162 }
c167 if { c163 }
c167 if { c164 }
c167 if { c165 }
c167 if { c166 }
c168 if { not c167 }
c169 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c170 if { input["oracle_in_accordance_with_rfpa"] == true }
c171 if { input["recipient_active_law_enforcement_agency"] == true }
c172 if { input["recipient_active_self_regulatory_org"] == true }
c173 if { input["purpose_is_public_safety_investigation"] == true }
c174 if { c171 }
c174 if { c172 }
c174 if { c173 }
c175 if { c169; c170; c174 }
c176 if { not c175 }
c177 if { input["recipient_active_consumer_reporting_agency"] == true }
c178 if { input["oracle_in_accordance_with_fcra"] == true }
c179 if { c177; c178 }
c180 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c181 if { c179 }
c181 if { c180 }
c182 if { not c181 }
c183 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c184 if { input["subject_holds_consumer_of_that_unit"] == true }
c185 if { c183; c184 }
c186 if { not c185 }
c187 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c188 if { input["purpose_is_compliance_with_investigation"] == true }
c189 if { input["purpose_is_compliance_with_summons"] == true }
c190 if { input["history_message_responds_to_request_from_recipient"] == true }
c191 if { input["recipient_active_judicial_process"] == true }
c192 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c193 if { c191 }
c193 if { c192 }
c194 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c195 if { c190; c193; c194 }
c196 if { c187 }
c196 if { c188 }
c196 if { c189 }
c196 if { c195 }
c197 if { not c196 }
c198 if { c126; c127; c128; c129; c130; c134; c144; c149; c151; c159; c168; c176; c182; c186; c197 }
rule_1 if { c198 }
