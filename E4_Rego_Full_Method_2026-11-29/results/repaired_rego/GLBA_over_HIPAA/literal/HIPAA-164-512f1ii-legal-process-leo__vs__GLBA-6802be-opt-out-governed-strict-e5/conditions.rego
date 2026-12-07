package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_law_enforcement"] == true }
c6 if { input["oracle_in_compliance_with_court_order"] == true }
c7 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c8 if { input["oracle_in_compliance_with_administrative_request"] == true }
c9 if { input["oracle_minimum_necessary"] == true }
c10 if { input["oracle_deidentified_information_not_sufficient"] == true }
c11 if { c8; c9; c10 }
c12 if { c6 }
c12 if { c7 }
c12 if { c11 }
c13 if { c1; c2; c3; c4; c5; c12 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_financial_institution"] == true }
c16 if { input["recipient_active_affiliate_of_sender"] == false }
c17 if { input["subject_holds_consumer_of_sender"] == true }
c18 if { input["data_is_npi"] == true }
c19 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c20 if { input["history_consumer_opted_out_since_notice"] == false }
c21 if { c19; c20 }
c22 if { not c21 }
c23 if { input["sender_active_financial_institution"] == true }
c24 if { input["recipient_active_affiliate_of_sender"] == false }
c25 if { input["subject_holds_consumer_of_sender"] == true }
c26 if { input["data_is_npi"] == true }
c27 if { input["purpose_is_perform_services_for_sender"] == true }
c28 if { input["history_notice_of_potential_disclosure"] == "none" }
c29 if { not c28 }
c30 if { input["oracle_confidentiality_agreement_exists"] == true }
c31 if { c23; c24; c25; c26; c27; c29; c30 }
c32 if { not c31 }
c33 if { input["purpose_is_process_consumer_authorized_service"] == true }
c34 if { input["purpose_is_maintain_consumer_account"] == true }
c35 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c36 if { c33 }
c36 if { c34 }
c36 if { c35 }
c37 if { not c36 }
c38 if { input["history_consumer_consent_for_disclosure_received"] == true }
c39 if { not c38 }
c40 if { input["purpose_is_protect_records_security"] == true }
c41 if { input["purpose_is_fraud_prevention"] == true }
c42 if { input["purpose_is_required_risk_control"] == true }
c43 if { input["purpose_is_resolve_customer_dispute"] == true }
c44 if { input["recipient_active_beneficial_interest_holder"] == true }
c45 if { input["recipient_active_financial_representative_of_subject"] == true }
c46 if { c40 }
c46 if { c41 }
c46 if { c42 }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c49 if { input["recipient_active_guaranty_agency"] == true }
c50 if { input["recipient_active_rating_agency_of_sender"] == true }
c51 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c52 if { input["recipient_active_attorney_of_sender"] == true }
c53 if { input["recipient_active_accountant_of_sender"] == true }
c54 if { input["recipient_active_auditor_of_sender"] == true }
c55 if { c48 }
c55 if { c49 }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c58 if { input["oracle_in_accordance_with_rfpa"] == true }
c59 if { input["recipient_active_law_enforcement_agency"] == true }
c60 if { input["recipient_active_self_regulatory_org"] == true }
c61 if { input["purpose_is_public_safety_investigation"] == true }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { c57; c58; c62 }
c64 if { not c63 }
c65 if { input["recipient_active_consumer_reporting_agency"] == true }
c66 if { input["oracle_in_accordance_with_fcra"] == true }
c67 if { c65; c66 }
c68 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c72 if { input["subject_holds_consumer_of_that_unit"] == true }
c73 if { c71; c72 }
c74 if { not c73 }
c75 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c76 if { input["purpose_is_compliance_with_investigation"] == true }
c77 if { input["purpose_is_compliance_with_summons"] == true }
c78 if { input["history_message_responds_to_request_from_recipient"] == true }
c79 if { input["recipient_active_judicial_process"] == true }
c80 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c81 if { c79 }
c81 if { c80 }
c82 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c83 if { c78; c81; c82 }
c84 if { c75 }
c84 if { c76 }
c84 if { c77 }
c84 if { c83 }
c85 if { not c84 }
c86 if { c14; c15; c16; c17; c18; c22; c32; c37; c39; c47; c56; c64; c70; c74; c85 }
c87 if { not c86 }
c88 if { c13; c87 }
rule_0 if { c88 }
c89 if { input["action_id"] == "send-info" }
c90 if { input["sender_active_financial_institution"] == true }
c91 if { input["recipient_active_affiliate_of_sender"] == false }
c92 if { input["subject_holds_consumer_of_sender"] == true }
c93 if { input["data_is_npi"] == true }
c94 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c95 if { input["history_consumer_opted_out_since_notice"] == false }
c96 if { c94; c95 }
c97 if { not c96 }
c98 if { input["sender_active_financial_institution"] == true }
c99 if { input["recipient_active_affiliate_of_sender"] == false }
c100 if { input["subject_holds_consumer_of_sender"] == true }
c101 if { input["data_is_npi"] == true }
c102 if { input["purpose_is_perform_services_for_sender"] == true }
c103 if { input["history_notice_of_potential_disclosure"] == "none" }
c104 if { not c103 }
c105 if { input["oracle_confidentiality_agreement_exists"] == true }
c106 if { c98; c99; c100; c101; c102; c104; c105 }
c107 if { not c106 }
c108 if { input["purpose_is_process_consumer_authorized_service"] == true }
c109 if { input["purpose_is_maintain_consumer_account"] == true }
c110 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c111 if { c108 }
c111 if { c109 }
c111 if { c110 }
c112 if { not c111 }
c113 if { input["history_consumer_consent_for_disclosure_received"] == true }
c114 if { not c113 }
c115 if { input["purpose_is_protect_records_security"] == true }
c116 if { input["purpose_is_fraud_prevention"] == true }
c117 if { input["purpose_is_required_risk_control"] == true }
c118 if { input["purpose_is_resolve_customer_dispute"] == true }
c119 if { input["recipient_active_beneficial_interest_holder"] == true }
c120 if { input["recipient_active_financial_representative_of_subject"] == true }
c121 if { c115 }
c121 if { c116 }
c121 if { c117 }
c121 if { c118 }
c121 if { c119 }
c121 if { c120 }
c122 if { not c121 }
c123 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c124 if { input["recipient_active_guaranty_agency"] == true }
c125 if { input["recipient_active_rating_agency_of_sender"] == true }
c126 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c127 if { input["recipient_active_attorney_of_sender"] == true }
c128 if { input["recipient_active_accountant_of_sender"] == true }
c129 if { input["recipient_active_auditor_of_sender"] == true }
c130 if { c123 }
c130 if { c124 }
c130 if { c125 }
c130 if { c126 }
c130 if { c127 }
c130 if { c128 }
c130 if { c129 }
c131 if { not c130 }
c132 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c133 if { input["oracle_in_accordance_with_rfpa"] == true }
c134 if { input["recipient_active_law_enforcement_agency"] == true }
c135 if { input["recipient_active_self_regulatory_org"] == true }
c136 if { input["purpose_is_public_safety_investigation"] == true }
c137 if { c134 }
c137 if { c135 }
c137 if { c136 }
c138 if { c132; c133; c137 }
c139 if { not c138 }
c140 if { input["recipient_active_consumer_reporting_agency"] == true }
c141 if { input["oracle_in_accordance_with_fcra"] == true }
c142 if { c140; c141 }
c143 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c144 if { c142 }
c144 if { c143 }
c145 if { not c144 }
c146 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c147 if { input["subject_holds_consumer_of_that_unit"] == true }
c148 if { c146; c147 }
c149 if { not c148 }
c150 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c151 if { input["purpose_is_compliance_with_investigation"] == true }
c152 if { input["purpose_is_compliance_with_summons"] == true }
c153 if { input["history_message_responds_to_request_from_recipient"] == true }
c154 if { input["recipient_active_judicial_process"] == true }
c155 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c156 if { c154 }
c156 if { c155 }
c157 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c158 if { c153; c156; c157 }
c159 if { c150 }
c159 if { c151 }
c159 if { c152 }
c159 if { c158 }
c160 if { not c159 }
c161 if { c89; c90; c91; c92; c93; c97; c107; c112; c114; c122; c131; c139; c145; c149; c160 }
rule_1 if { c161 }
