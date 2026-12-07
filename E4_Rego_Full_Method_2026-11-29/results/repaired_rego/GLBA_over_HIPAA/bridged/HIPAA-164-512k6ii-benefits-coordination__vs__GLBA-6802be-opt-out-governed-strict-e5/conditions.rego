package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_sender_program"] == true }
c7 if { input["oracle_programs_serve_similar_populations"] == true }
c8 if { input["oracle_necessary_for_program_coordination"] == true }
c9 if { input["oracle_necessary_to_improve_program_management"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { c0; c1; c2; c3; c4; c5; c6; c7; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c18 if { input["recipient_active_covered_entity"] == true }
c19 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["oracle_relates_to_sender_program"] == true }
c22 if { input["oracle_programs_serve_similar_populations"] == true }
c23 if { input["oracle_necessary_for_program_coordination"] == true }
c24 if { input["oracle_necessary_to_improve_program_management"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { c15; c16; c17; c18; c19; c20; c21; c22; c25 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c33 if { input["history_consumer_opted_out_since_notice"] == false }
c34 if { c32; c33 }
c35 if { not c34 }
c36 if { input["sender_active_financial_institution"] == true }
c37 if { input["recipient_active_affiliate_of_sender"] == false }
c38 if { input["subject_holds_consumer_of_sender"] == true }
c39 if { input["data_is_npi"] == true }
c40 if { input["purpose_is_perform_services_for_sender"] == true }
c41 if { input["history_notice_of_potential_disclosure"] == "none" }
c42 if { not c41 }
c43 if { input["oracle_confidentiality_agreement_exists"] == true }
c44 if { c36; c37; c38; c39; c40; c42; c43 }
c45 if { not c44 }
c46 if { input["purpose_is_process_consumer_authorized_service"] == true }
c47 if { input["purpose_is_maintain_consumer_account"] == true }
c48 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["history_consumer_consent_for_disclosure_received"] == true }
c52 if { not c51 }
c53 if { input["purpose_is_protect_records_security"] == true }
c54 if { input["purpose_is_fraud_prevention"] == true }
c55 if { input["purpose_is_required_risk_control"] == true }
c56 if { input["purpose_is_resolve_customer_dispute"] == true }
c57 if { input["recipient_active_beneficial_interest_holder"] == true }
c58 if { input["recipient_active_financial_representative_of_subject"] == true }
c59 if { c53 }
c59 if { c54 }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c62 if { input["recipient_active_guaranty_agency"] == true }
c63 if { input["recipient_active_rating_agency_of_sender"] == true }
c64 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c65 if { input["recipient_active_attorney_of_sender"] == true }
c66 if { input["recipient_active_accountant_of_sender"] == true }
c67 if { input["recipient_active_auditor_of_sender"] == true }
c68 if { c61 }
c68 if { c62 }
c68 if { c63 }
c68 if { c64 }
c68 if { c65 }
c68 if { c66 }
c68 if { c67 }
c69 if { not c68 }
c70 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c71 if { input["oracle_in_accordance_with_rfpa"] == true }
c72 if { input["recipient_active_law_enforcement_agency"] == true }
c73 if { input["recipient_active_self_regulatory_org"] == true }
c74 if { input["purpose_is_public_safety_investigation"] == true }
c75 if { c72 }
c75 if { c73 }
c75 if { c74 }
c76 if { c70; c71; c75 }
c77 if { not c76 }
c78 if { input["recipient_active_consumer_reporting_agency"] == true }
c79 if { input["oracle_in_accordance_with_fcra"] == true }
c80 if { c78; c79 }
c81 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c82 if { c80 }
c82 if { c81 }
c83 if { not c82 }
c84 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c85 if { input["subject_holds_consumer_of_that_unit"] == true }
c86 if { c84; c85 }
c87 if { not c86 }
c88 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c89 if { input["purpose_is_compliance_with_investigation"] == true }
c90 if { input["purpose_is_compliance_with_summons"] == true }
c91 if { input["history_message_responds_to_request_from_recipient"] == true }
c92 if { input["recipient_active_judicial_process"] == true }
c93 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c94 if { c92 }
c94 if { c93 }
c95 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c96 if { c91; c94; c95 }
c97 if { c88 }
c97 if { c89 }
c97 if { c90 }
c97 if { c96 }
c98 if { not c97 }
c99 if { c27; c28; c29; c30; c31; c35; c45; c50; c52; c60; c69; c77; c83; c87; c98 }
c100 if { not c99 }
c101 if { c26; c100 }
rule_0 if { c101 }
c102 if { input["action_id"] == "send-info" }
c103 if { input["sender_active_financial_institution"] == true }
c104 if { input["recipient_active_affiliate_of_sender"] == false }
c105 if { input["subject_holds_consumer_of_sender"] == true }
c106 if { input["data_is_npi"] == true }
c107 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c108 if { input["history_consumer_opted_out_since_notice"] == false }
c109 if { c107; c108 }
c110 if { not c109 }
c111 if { input["sender_active_financial_institution"] == true }
c112 if { input["recipient_active_affiliate_of_sender"] == false }
c113 if { input["subject_holds_consumer_of_sender"] == true }
c114 if { input["data_is_npi"] == true }
c115 if { input["purpose_is_perform_services_for_sender"] == true }
c116 if { input["history_notice_of_potential_disclosure"] == "none" }
c117 if { not c116 }
c118 if { input["oracle_confidentiality_agreement_exists"] == true }
c119 if { c111; c112; c113; c114; c115; c117; c118 }
c120 if { not c119 }
c121 if { input["purpose_is_process_consumer_authorized_service"] == true }
c122 if { input["purpose_is_maintain_consumer_account"] == true }
c123 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c124 if { c121 }
c124 if { c122 }
c124 if { c123 }
c125 if { not c124 }
c126 if { input["history_consumer_consent_for_disclosure_received"] == true }
c127 if { not c126 }
c128 if { input["purpose_is_protect_records_security"] == true }
c129 if { input["purpose_is_fraud_prevention"] == true }
c130 if { input["purpose_is_required_risk_control"] == true }
c131 if { input["purpose_is_resolve_customer_dispute"] == true }
c132 if { input["recipient_active_beneficial_interest_holder"] == true }
c133 if { input["recipient_active_financial_representative_of_subject"] == true }
c134 if { c128 }
c134 if { c129 }
c134 if { c130 }
c134 if { c131 }
c134 if { c132 }
c134 if { c133 }
c135 if { not c134 }
c136 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c137 if { input["recipient_active_guaranty_agency"] == true }
c138 if { input["recipient_active_rating_agency_of_sender"] == true }
c139 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c140 if { input["recipient_active_attorney_of_sender"] == true }
c141 if { input["recipient_active_accountant_of_sender"] == true }
c142 if { input["recipient_active_auditor_of_sender"] == true }
c143 if { c136 }
c143 if { c137 }
c143 if { c138 }
c143 if { c139 }
c143 if { c140 }
c143 if { c141 }
c143 if { c142 }
c144 if { not c143 }
c145 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c146 if { input["oracle_in_accordance_with_rfpa"] == true }
c147 if { input["recipient_active_law_enforcement_agency"] == true }
c148 if { input["recipient_active_self_regulatory_org"] == true }
c149 if { input["purpose_is_public_safety_investigation"] == true }
c150 if { c147 }
c150 if { c148 }
c150 if { c149 }
c151 if { c145; c146; c150 }
c152 if { not c151 }
c153 if { input["recipient_active_consumer_reporting_agency"] == true }
c154 if { input["oracle_in_accordance_with_fcra"] == true }
c155 if { c153; c154 }
c156 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c157 if { c155 }
c157 if { c156 }
c158 if { not c157 }
c159 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c160 if { input["subject_holds_consumer_of_that_unit"] == true }
c161 if { c159; c160 }
c162 if { not c161 }
c163 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c164 if { input["purpose_is_compliance_with_investigation"] == true }
c165 if { input["purpose_is_compliance_with_summons"] == true }
c166 if { input["history_message_responds_to_request_from_recipient"] == true }
c167 if { input["recipient_active_judicial_process"] == true }
c168 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c169 if { c167 }
c169 if { c168 }
c170 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c171 if { c166; c169; c170 }
c172 if { c163 }
c172 if { c164 }
c172 if { c165 }
c172 if { c171 }
c173 if { not c172 }
c174 if { c102; c103; c104; c105; c106; c110; c120; c125; c127; c135; c144; c152; c158; c162; c173 }
rule_1 if { c174 }
