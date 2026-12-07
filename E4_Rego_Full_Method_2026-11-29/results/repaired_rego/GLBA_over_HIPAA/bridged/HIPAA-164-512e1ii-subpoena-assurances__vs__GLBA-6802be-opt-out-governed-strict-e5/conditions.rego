package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["data_is_phi"] == true }
c3 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c4 if { input["history_lawful_process_received_from_recipient"] == true }
c5 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c6 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c7 if { c5 }
c7 if { c6 }
c8 if { c0; c1; c2; c3; c4; c7 }
c9 if { not c8 }
c10 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c11 if { c9 }
c11 if { c10 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_covered_entity"] == true }
c14 if { input["data_is_phi"] == true }
c15 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c16 if { input["history_lawful_process_received_from_recipient"] == true }
c17 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c18 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { c12; c13; c14; c15; c16; c19 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_financial_institution"] == true }
c23 if { input["recipient_active_affiliate_of_sender"] == false }
c24 if { input["subject_holds_consumer_of_sender"] == true }
c25 if { input["data_is_npi"] == true }
c26 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c27 if { input["history_consumer_opted_out_since_notice"] == false }
c28 if { c26; c27 }
c29 if { not c28 }
c30 if { input["sender_active_financial_institution"] == true }
c31 if { input["recipient_active_affiliate_of_sender"] == false }
c32 if { input["subject_holds_consumer_of_sender"] == true }
c33 if { input["data_is_npi"] == true }
c34 if { input["purpose_is_perform_services_for_sender"] == true }
c35 if { input["history_notice_of_potential_disclosure"] == "none" }
c36 if { not c35 }
c37 if { input["oracle_confidentiality_agreement_exists"] == true }
c38 if { c30; c31; c32; c33; c34; c36; c37 }
c39 if { not c38 }
c40 if { input["purpose_is_process_consumer_authorized_service"] == true }
c41 if { input["purpose_is_maintain_consumer_account"] == true }
c42 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["history_consumer_consent_for_disclosure_received"] == true }
c46 if { not c45 }
c47 if { input["purpose_is_protect_records_security"] == true }
c48 if { input["purpose_is_fraud_prevention"] == true }
c49 if { input["purpose_is_required_risk_control"] == true }
c50 if { input["purpose_is_resolve_customer_dispute"] == true }
c51 if { input["recipient_active_beneficial_interest_holder"] == true }
c52 if { input["recipient_active_financial_representative_of_subject"] == true }
c53 if { c47 }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c56 if { input["recipient_active_guaranty_agency"] == true }
c57 if { input["recipient_active_rating_agency_of_sender"] == true }
c58 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c59 if { input["recipient_active_attorney_of_sender"] == true }
c60 if { input["recipient_active_accountant_of_sender"] == true }
c61 if { input["recipient_active_auditor_of_sender"] == true }
c62 if { c55 }
c62 if { c56 }
c62 if { c57 }
c62 if { c58 }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c65 if { input["oracle_in_accordance_with_rfpa"] == true }
c66 if { input["recipient_active_law_enforcement_agency"] == true }
c67 if { input["recipient_active_self_regulatory_org"] == true }
c68 if { input["purpose_is_public_safety_investigation"] == true }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { c64; c65; c69 }
c71 if { not c70 }
c72 if { input["recipient_active_consumer_reporting_agency"] == true }
c73 if { input["oracle_in_accordance_with_fcra"] == true }
c74 if { c72; c73 }
c75 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c76 if { c74 }
c76 if { c75 }
c77 if { not c76 }
c78 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c79 if { input["subject_holds_consumer_of_that_unit"] == true }
c80 if { c78; c79 }
c81 if { not c80 }
c82 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c83 if { input["purpose_is_compliance_with_investigation"] == true }
c84 if { input["purpose_is_compliance_with_summons"] == true }
c85 if { input["history_message_responds_to_request_from_recipient"] == true }
c86 if { input["recipient_active_judicial_process"] == true }
c87 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c88 if { c86 }
c88 if { c87 }
c89 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c90 if { c85; c88; c89 }
c91 if { c82 }
c91 if { c83 }
c91 if { c84 }
c91 if { c90 }
c92 if { not c91 }
c93 if { c21; c22; c23; c24; c25; c29; c39; c44; c46; c54; c63; c71; c77; c81; c92 }
c94 if { not c93 }
c95 if { c20; c94 }
rule_0 if { c95 }
c96 if { input["action_id"] == "send-info" }
c97 if { input["sender_active_financial_institution"] == true }
c98 if { input["recipient_active_affiliate_of_sender"] == false }
c99 if { input["subject_holds_consumer_of_sender"] == true }
c100 if { input["data_is_npi"] == true }
c101 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c102 if { input["history_consumer_opted_out_since_notice"] == false }
c103 if { c101; c102 }
c104 if { not c103 }
c105 if { input["sender_active_financial_institution"] == true }
c106 if { input["recipient_active_affiliate_of_sender"] == false }
c107 if { input["subject_holds_consumer_of_sender"] == true }
c108 if { input["data_is_npi"] == true }
c109 if { input["purpose_is_perform_services_for_sender"] == true }
c110 if { input["history_notice_of_potential_disclosure"] == "none" }
c111 if { not c110 }
c112 if { input["oracle_confidentiality_agreement_exists"] == true }
c113 if { c105; c106; c107; c108; c109; c111; c112 }
c114 if { not c113 }
c115 if { input["purpose_is_process_consumer_authorized_service"] == true }
c116 if { input["purpose_is_maintain_consumer_account"] == true }
c117 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c118 if { c115 }
c118 if { c116 }
c118 if { c117 }
c119 if { not c118 }
c120 if { input["history_consumer_consent_for_disclosure_received"] == true }
c121 if { not c120 }
c122 if { input["purpose_is_protect_records_security"] == true }
c123 if { input["purpose_is_fraud_prevention"] == true }
c124 if { input["purpose_is_required_risk_control"] == true }
c125 if { input["purpose_is_resolve_customer_dispute"] == true }
c126 if { input["recipient_active_beneficial_interest_holder"] == true }
c127 if { input["recipient_active_financial_representative_of_subject"] == true }
c128 if { c122 }
c128 if { c123 }
c128 if { c124 }
c128 if { c125 }
c128 if { c126 }
c128 if { c127 }
c129 if { not c128 }
c130 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c131 if { input["recipient_active_guaranty_agency"] == true }
c132 if { input["recipient_active_rating_agency_of_sender"] == true }
c133 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c134 if { input["recipient_active_attorney_of_sender"] == true }
c135 if { input["recipient_active_accountant_of_sender"] == true }
c136 if { input["recipient_active_auditor_of_sender"] == true }
c137 if { c130 }
c137 if { c131 }
c137 if { c132 }
c137 if { c133 }
c137 if { c134 }
c137 if { c135 }
c137 if { c136 }
c138 if { not c137 }
c139 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c140 if { input["oracle_in_accordance_with_rfpa"] == true }
c141 if { input["recipient_active_law_enforcement_agency"] == true }
c142 if { input["recipient_active_self_regulatory_org"] == true }
c143 if { input["purpose_is_public_safety_investigation"] == true }
c144 if { c141 }
c144 if { c142 }
c144 if { c143 }
c145 if { c139; c140; c144 }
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
c168 if { c96; c97; c98; c99; c100; c104; c114; c119; c121; c129; c138; c146; c152; c156; c167 }
rule_1 if { c168 }
