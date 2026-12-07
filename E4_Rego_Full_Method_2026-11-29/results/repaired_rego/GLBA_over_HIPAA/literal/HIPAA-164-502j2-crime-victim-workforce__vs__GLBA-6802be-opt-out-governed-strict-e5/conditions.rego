package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c3 if { input["sender_active_victim_of_crime"] == true }
c4 if { input["recipient_active_law_enforcement_official"] == true }
c5 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c6 if { input["data_is_info_164_512f2i"] == true }
c7 if { c1; c2; c3; c4; c5; c6 }
c8 if { input["action_id"] == "send-info" }
c9 if { input["sender_active_financial_institution"] == true }
c10 if { input["recipient_active_affiliate_of_sender"] == false }
c11 if { input["subject_holds_consumer_of_sender"] == true }
c12 if { input["data_is_npi"] == true }
c13 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c14 if { input["history_consumer_opted_out_since_notice"] == false }
c15 if { c13; c14 }
c16 if { not c15 }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_npi"] == true }
c21 if { input["purpose_is_perform_services_for_sender"] == true }
c22 if { input["history_notice_of_potential_disclosure"] == "none" }
c23 if { not c22 }
c24 if { input["oracle_confidentiality_agreement_exists"] == true }
c25 if { c17; c18; c19; c20; c21; c23; c24 }
c26 if { not c25 }
c27 if { input["purpose_is_process_consumer_authorized_service"] == true }
c28 if { input["purpose_is_maintain_consumer_account"] == true }
c29 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c30 if { c27 }
c30 if { c28 }
c30 if { c29 }
c31 if { not c30 }
c32 if { input["history_consumer_consent_for_disclosure_received"] == true }
c33 if { not c32 }
c34 if { input["purpose_is_protect_records_security"] == true }
c35 if { input["purpose_is_fraud_prevention"] == true }
c36 if { input["purpose_is_required_risk_control"] == true }
c37 if { input["purpose_is_resolve_customer_dispute"] == true }
c38 if { input["recipient_active_beneficial_interest_holder"] == true }
c39 if { input["recipient_active_financial_representative_of_subject"] == true }
c40 if { c34 }
c40 if { c35 }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c43 if { input["recipient_active_guaranty_agency"] == true }
c44 if { input["recipient_active_rating_agency_of_sender"] == true }
c45 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c46 if { input["recipient_active_attorney_of_sender"] == true }
c47 if { input["recipient_active_accountant_of_sender"] == true }
c48 if { input["recipient_active_auditor_of_sender"] == true }
c49 if { c42 }
c49 if { c43 }
c49 if { c44 }
c49 if { c45 }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c52 if { input["oracle_in_accordance_with_rfpa"] == true }
c53 if { input["recipient_active_law_enforcement_agency"] == true }
c54 if { input["recipient_active_self_regulatory_org"] == true }
c55 if { input["purpose_is_public_safety_investigation"] == true }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { c51; c52; c56 }
c58 if { not c57 }
c59 if { input["recipient_active_consumer_reporting_agency"] == true }
c60 if { input["oracle_in_accordance_with_fcra"] == true }
c61 if { c59; c60 }
c62 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c66 if { input["subject_holds_consumer_of_that_unit"] == true }
c67 if { c65; c66 }
c68 if { not c67 }
c69 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c70 if { input["purpose_is_compliance_with_investigation"] == true }
c71 if { input["purpose_is_compliance_with_summons"] == true }
c72 if { input["history_message_responds_to_request_from_recipient"] == true }
c73 if { input["recipient_active_judicial_process"] == true }
c74 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c77 if { c72; c75; c76 }
c78 if { c69 }
c78 if { c70 }
c78 if { c71 }
c78 if { c77 }
c79 if { not c78 }
c80 if { c8; c9; c10; c11; c12; c16; c26; c31; c33; c41; c50; c58; c64; c68; c79 }
c81 if { not c80 }
c82 if { c7; c81 }
rule_0 if { c82 }
c83 if { input["action_id"] == "send-info" }
c84 if { input["sender_active_financial_institution"] == true }
c85 if { input["recipient_active_affiliate_of_sender"] == false }
c86 if { input["subject_holds_consumer_of_sender"] == true }
c87 if { input["data_is_npi"] == true }
c88 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c89 if { input["history_consumer_opted_out_since_notice"] == false }
c90 if { c88; c89 }
c91 if { not c90 }
c92 if { input["sender_active_financial_institution"] == true }
c93 if { input["recipient_active_affiliate_of_sender"] == false }
c94 if { input["subject_holds_consumer_of_sender"] == true }
c95 if { input["data_is_npi"] == true }
c96 if { input["purpose_is_perform_services_for_sender"] == true }
c97 if { input["history_notice_of_potential_disclosure"] == "none" }
c98 if { not c97 }
c99 if { input["oracle_confidentiality_agreement_exists"] == true }
c100 if { c92; c93; c94; c95; c96; c98; c99 }
c101 if { not c100 }
c102 if { input["purpose_is_process_consumer_authorized_service"] == true }
c103 if { input["purpose_is_maintain_consumer_account"] == true }
c104 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c105 if { c102 }
c105 if { c103 }
c105 if { c104 }
c106 if { not c105 }
c107 if { input["history_consumer_consent_for_disclosure_received"] == true }
c108 if { not c107 }
c109 if { input["purpose_is_protect_records_security"] == true }
c110 if { input["purpose_is_fraud_prevention"] == true }
c111 if { input["purpose_is_required_risk_control"] == true }
c112 if { input["purpose_is_resolve_customer_dispute"] == true }
c113 if { input["recipient_active_beneficial_interest_holder"] == true }
c114 if { input["recipient_active_financial_representative_of_subject"] == true }
c115 if { c109 }
c115 if { c110 }
c115 if { c111 }
c115 if { c112 }
c115 if { c113 }
c115 if { c114 }
c116 if { not c115 }
c117 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c118 if { input["recipient_active_guaranty_agency"] == true }
c119 if { input["recipient_active_rating_agency_of_sender"] == true }
c120 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c121 if { input["recipient_active_attorney_of_sender"] == true }
c122 if { input["recipient_active_accountant_of_sender"] == true }
c123 if { input["recipient_active_auditor_of_sender"] == true }
c124 if { c117 }
c124 if { c118 }
c124 if { c119 }
c124 if { c120 }
c124 if { c121 }
c124 if { c122 }
c124 if { c123 }
c125 if { not c124 }
c126 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c127 if { input["oracle_in_accordance_with_rfpa"] == true }
c128 if { input["recipient_active_law_enforcement_agency"] == true }
c129 if { input["recipient_active_self_regulatory_org"] == true }
c130 if { input["purpose_is_public_safety_investigation"] == true }
c131 if { c128 }
c131 if { c129 }
c131 if { c130 }
c132 if { c126; c127; c131 }
c133 if { not c132 }
c134 if { input["recipient_active_consumer_reporting_agency"] == true }
c135 if { input["oracle_in_accordance_with_fcra"] == true }
c136 if { c134; c135 }
c137 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c138 if { c136 }
c138 if { c137 }
c139 if { not c138 }
c140 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c141 if { input["subject_holds_consumer_of_that_unit"] == true }
c142 if { c140; c141 }
c143 if { not c142 }
c144 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c145 if { input["purpose_is_compliance_with_investigation"] == true }
c146 if { input["purpose_is_compliance_with_summons"] == true }
c147 if { input["history_message_responds_to_request_from_recipient"] == true }
c148 if { input["recipient_active_judicial_process"] == true }
c149 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c150 if { c148 }
c150 if { c149 }
c151 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c152 if { c147; c150; c151 }
c153 if { c144 }
c153 if { c145 }
c153 if { c146 }
c153 if { c152 }
c154 if { not c153 }
c155 if { c83; c84; c85; c86; c87; c91; c101; c106; c108; c116; c125; c133; c139; c143; c154 }
rule_1 if { c155 }
