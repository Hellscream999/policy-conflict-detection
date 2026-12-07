package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c2 if { input["sender_active_victim_of_crime"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c5 if { input["data_is_info_164_512f2i"] == true }
c6 if { c0; c1; c2; c3; c4; c5 }
c7 if { not c6 }
c8 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c12 if { input["sender_active_victim_of_crime"] == true }
c13 if { input["recipient_active_law_enforcement_official"] == true }
c14 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c15 if { input["data_is_info_164_512f2i"] == true }
c16 if { c10; c11; c12; c13; c14; c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_financial_institution"] == true }
c19 if { input["recipient_active_affiliate_of_sender"] == false }
c20 if { input["subject_holds_consumer_of_sender"] == true }
c21 if { input["data_is_npi"] == true }
c22 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c23 if { input["history_consumer_opted_out_since_notice"] == false }
c24 if { c22; c23 }
c25 if { not c24 }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["purpose_is_perform_services_for_sender"] == true }
c31 if { input["history_notice_of_potential_disclosure"] == "none" }
c32 if { not c31 }
c33 if { input["oracle_confidentiality_agreement_exists"] == true }
c34 if { c26; c27; c28; c29; c30; c32; c33 }
c35 if { not c34 }
c36 if { input["purpose_is_process_consumer_authorized_service"] == true }
c37 if { input["purpose_is_maintain_consumer_account"] == true }
c38 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { not c39 }
c41 if { input["history_consumer_consent_for_disclosure_received"] == true }
c42 if { not c41 }
c43 if { input["purpose_is_protect_records_security"] == true }
c44 if { input["purpose_is_fraud_prevention"] == true }
c45 if { input["purpose_is_required_risk_control"] == true }
c46 if { input["purpose_is_resolve_customer_dispute"] == true }
c47 if { input["recipient_active_beneficial_interest_holder"] == true }
c48 if { input["recipient_active_financial_representative_of_subject"] == true }
c49 if { c43 }
c49 if { c44 }
c49 if { c45 }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c52 if { input["recipient_active_guaranty_agency"] == true }
c53 if { input["recipient_active_rating_agency_of_sender"] == true }
c54 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c55 if { input["recipient_active_attorney_of_sender"] == true }
c56 if { input["recipient_active_accountant_of_sender"] == true }
c57 if { input["recipient_active_auditor_of_sender"] == true }
c58 if { c51 }
c58 if { c52 }
c58 if { c53 }
c58 if { c54 }
c58 if { c55 }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c61 if { input["oracle_in_accordance_with_rfpa"] == true }
c62 if { input["recipient_active_law_enforcement_agency"] == true }
c63 if { input["recipient_active_self_regulatory_org"] == true }
c64 if { input["purpose_is_public_safety_investigation"] == true }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { c60; c61; c65 }
c67 if { not c66 }
c68 if { input["recipient_active_consumer_reporting_agency"] == true }
c69 if { input["oracle_in_accordance_with_fcra"] == true }
c70 if { c68; c69 }
c71 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c75 if { input["subject_holds_consumer_of_that_unit"] == true }
c76 if { c74; c75 }
c77 if { not c76 }
c78 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c79 if { input["purpose_is_compliance_with_investigation"] == true }
c80 if { input["purpose_is_compliance_with_summons"] == true }
c81 if { input["history_message_responds_to_request_from_recipient"] == true }
c82 if { input["recipient_active_judicial_process"] == true }
c83 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c84 if { c82 }
c84 if { c83 }
c85 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c86 if { c81; c84; c85 }
c87 if { c78 }
c87 if { c79 }
c87 if { c80 }
c87 if { c86 }
c88 if { not c87 }
c89 if { c17; c18; c19; c20; c21; c25; c35; c40; c42; c50; c59; c67; c73; c77; c88 }
c90 if { not c89 }
c91 if { c16; c90 }
rule_0 if { c91 }
c92 if { input["action_id"] == "send-info" }
c93 if { input["sender_active_financial_institution"] == true }
c94 if { input["recipient_active_affiliate_of_sender"] == false }
c95 if { input["subject_holds_consumer_of_sender"] == true }
c96 if { input["data_is_npi"] == true }
c97 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c98 if { input["history_consumer_opted_out_since_notice"] == false }
c99 if { c97; c98 }
c100 if { not c99 }
c101 if { input["sender_active_financial_institution"] == true }
c102 if { input["recipient_active_affiliate_of_sender"] == false }
c103 if { input["subject_holds_consumer_of_sender"] == true }
c104 if { input["data_is_npi"] == true }
c105 if { input["purpose_is_perform_services_for_sender"] == true }
c106 if { input["history_notice_of_potential_disclosure"] == "none" }
c107 if { not c106 }
c108 if { input["oracle_confidentiality_agreement_exists"] == true }
c109 if { c101; c102; c103; c104; c105; c107; c108 }
c110 if { not c109 }
c111 if { input["purpose_is_process_consumer_authorized_service"] == true }
c112 if { input["purpose_is_maintain_consumer_account"] == true }
c113 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c114 if { c111 }
c114 if { c112 }
c114 if { c113 }
c115 if { not c114 }
c116 if { input["history_consumer_consent_for_disclosure_received"] == true }
c117 if { not c116 }
c118 if { input["purpose_is_protect_records_security"] == true }
c119 if { input["purpose_is_fraud_prevention"] == true }
c120 if { input["purpose_is_required_risk_control"] == true }
c121 if { input["purpose_is_resolve_customer_dispute"] == true }
c122 if { input["recipient_active_beneficial_interest_holder"] == true }
c123 if { input["recipient_active_financial_representative_of_subject"] == true }
c124 if { c118 }
c124 if { c119 }
c124 if { c120 }
c124 if { c121 }
c124 if { c122 }
c124 if { c123 }
c125 if { not c124 }
c126 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c127 if { input["recipient_active_guaranty_agency"] == true }
c128 if { input["recipient_active_rating_agency_of_sender"] == true }
c129 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c130 if { input["recipient_active_attorney_of_sender"] == true }
c131 if { input["recipient_active_accountant_of_sender"] == true }
c132 if { input["recipient_active_auditor_of_sender"] == true }
c133 if { c126 }
c133 if { c127 }
c133 if { c128 }
c133 if { c129 }
c133 if { c130 }
c133 if { c131 }
c133 if { c132 }
c134 if { not c133 }
c135 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c136 if { input["oracle_in_accordance_with_rfpa"] == true }
c137 if { input["recipient_active_law_enforcement_agency"] == true }
c138 if { input["recipient_active_self_regulatory_org"] == true }
c139 if { input["purpose_is_public_safety_investigation"] == true }
c140 if { c137 }
c140 if { c138 }
c140 if { c139 }
c141 if { c135; c136; c140 }
c142 if { not c141 }
c143 if { input["recipient_active_consumer_reporting_agency"] == true }
c144 if { input["oracle_in_accordance_with_fcra"] == true }
c145 if { c143; c144 }
c146 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c147 if { c145 }
c147 if { c146 }
c148 if { not c147 }
c149 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c150 if { input["subject_holds_consumer_of_that_unit"] == true }
c151 if { c149; c150 }
c152 if { not c151 }
c153 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c154 if { input["purpose_is_compliance_with_investigation"] == true }
c155 if { input["purpose_is_compliance_with_summons"] == true }
c156 if { input["history_message_responds_to_request_from_recipient"] == true }
c157 if { input["recipient_active_judicial_process"] == true }
c158 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c159 if { c157 }
c159 if { c158 }
c160 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c161 if { c156; c159; c160 }
c162 if { c153 }
c162 if { c154 }
c162 if { c155 }
c162 if { c161 }
c163 if { not c162 }
c164 if { c92; c93; c94; c95; c96; c100; c110; c115; c117; c125; c134; c142; c148; c152; c163 }
rule_1 if { c164 }
