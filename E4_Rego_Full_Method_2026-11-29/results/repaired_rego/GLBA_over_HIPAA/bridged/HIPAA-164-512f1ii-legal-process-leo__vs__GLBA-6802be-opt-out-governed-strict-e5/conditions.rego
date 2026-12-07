package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_law_enforcement"] == true }
c5 if { input["oracle_in_compliance_with_court_order"] == true }
c6 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c7 if { input["oracle_in_compliance_with_administrative_request"] == true }
c8 if { input["oracle_minimum_necessary"] == true }
c9 if { input["oracle_deidentified_information_not_sufficient"] == true }
c10 if { c7; c8; c9 }
c11 if { c5 }
c11 if { c6 }
c11 if { c10 }
c12 if { c0; c1; c2; c3; c4; c11 }
c13 if { not c12 }
c14 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c15 if { c13 }
c15 if { c14 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_covered_entity"] == true }
c18 if { input["recipient_active_law_enforcement_official"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_law_enforcement"] == true }
c21 if { input["oracle_in_compliance_with_court_order"] == true }
c22 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c23 if { input["oracle_in_compliance_with_administrative_request"] == true }
c24 if { input["oracle_minimum_necessary"] == true }
c25 if { input["oracle_deidentified_information_not_sufficient"] == true }
c26 if { c23; c24; c25 }
c27 if { c21 }
c27 if { c22 }
c27 if { c26 }
c28 if { c16; c17; c18; c19; c20; c27 }
c29 if { input["action_id"] == "send-info" }
c30 if { input["sender_active_financial_institution"] == true }
c31 if { input["recipient_active_affiliate_of_sender"] == false }
c32 if { input["subject_holds_consumer_of_sender"] == true }
c33 if { input["data_is_npi"] == true }
c34 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c35 if { input["history_consumer_opted_out_since_notice"] == false }
c36 if { c34; c35 }
c37 if { not c36 }
c38 if { input["sender_active_financial_institution"] == true }
c39 if { input["recipient_active_affiliate_of_sender"] == false }
c40 if { input["subject_holds_consumer_of_sender"] == true }
c41 if { input["data_is_npi"] == true }
c42 if { input["purpose_is_perform_services_for_sender"] == true }
c43 if { input["history_notice_of_potential_disclosure"] == "none" }
c44 if { not c43 }
c45 if { input["oracle_confidentiality_agreement_exists"] == true }
c46 if { c38; c39; c40; c41; c42; c44; c45 }
c47 if { not c46 }
c48 if { input["purpose_is_process_consumer_authorized_service"] == true }
c49 if { input["purpose_is_maintain_consumer_account"] == true }
c50 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["history_consumer_consent_for_disclosure_received"] == true }
c54 if { not c53 }
c55 if { input["purpose_is_protect_records_security"] == true }
c56 if { input["purpose_is_fraud_prevention"] == true }
c57 if { input["purpose_is_required_risk_control"] == true }
c58 if { input["purpose_is_resolve_customer_dispute"] == true }
c59 if { input["recipient_active_beneficial_interest_holder"] == true }
c60 if { input["recipient_active_financial_representative_of_subject"] == true }
c61 if { c55 }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c64 if { input["recipient_active_guaranty_agency"] == true }
c65 if { input["recipient_active_rating_agency_of_sender"] == true }
c66 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c67 if { input["recipient_active_attorney_of_sender"] == true }
c68 if { input["recipient_active_accountant_of_sender"] == true }
c69 if { input["recipient_active_auditor_of_sender"] == true }
c70 if { c63 }
c70 if { c64 }
c70 if { c65 }
c70 if { c66 }
c70 if { c67 }
c70 if { c68 }
c70 if { c69 }
c71 if { not c70 }
c72 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c73 if { input["oracle_in_accordance_with_rfpa"] == true }
c74 if { input["recipient_active_law_enforcement_agency"] == true }
c75 if { input["recipient_active_self_regulatory_org"] == true }
c76 if { input["purpose_is_public_safety_investigation"] == true }
c77 if { c74 }
c77 if { c75 }
c77 if { c76 }
c78 if { c72; c73; c77 }
c79 if { not c78 }
c80 if { input["recipient_active_consumer_reporting_agency"] == true }
c81 if { input["oracle_in_accordance_with_fcra"] == true }
c82 if { c80; c81 }
c83 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c84 if { c82 }
c84 if { c83 }
c85 if { not c84 }
c86 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c87 if { input["subject_holds_consumer_of_that_unit"] == true }
c88 if { c86; c87 }
c89 if { not c88 }
c90 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c91 if { input["purpose_is_compliance_with_investigation"] == true }
c92 if { input["purpose_is_compliance_with_summons"] == true }
c93 if { input["history_message_responds_to_request_from_recipient"] == true }
c94 if { input["recipient_active_judicial_process"] == true }
c95 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c96 if { c94 }
c96 if { c95 }
c97 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c98 if { c93; c96; c97 }
c99 if { c90 }
c99 if { c91 }
c99 if { c92 }
c99 if { c98 }
c100 if { not c99 }
c101 if { c29; c30; c31; c32; c33; c37; c47; c52; c54; c62; c71; c79; c85; c89; c100 }
c102 if { not c101 }
c103 if { c28; c102 }
rule_0 if { c103 }
c104 if { input["action_id"] == "send-info" }
c105 if { input["sender_active_financial_institution"] == true }
c106 if { input["recipient_active_affiliate_of_sender"] == false }
c107 if { input["subject_holds_consumer_of_sender"] == true }
c108 if { input["data_is_npi"] == true }
c109 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c110 if { input["history_consumer_opted_out_since_notice"] == false }
c111 if { c109; c110 }
c112 if { not c111 }
c113 if { input["sender_active_financial_institution"] == true }
c114 if { input["recipient_active_affiliate_of_sender"] == false }
c115 if { input["subject_holds_consumer_of_sender"] == true }
c116 if { input["data_is_npi"] == true }
c117 if { input["purpose_is_perform_services_for_sender"] == true }
c118 if { input["history_notice_of_potential_disclosure"] == "none" }
c119 if { not c118 }
c120 if { input["oracle_confidentiality_agreement_exists"] == true }
c121 if { c113; c114; c115; c116; c117; c119; c120 }
c122 if { not c121 }
c123 if { input["purpose_is_process_consumer_authorized_service"] == true }
c124 if { input["purpose_is_maintain_consumer_account"] == true }
c125 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c126 if { c123 }
c126 if { c124 }
c126 if { c125 }
c127 if { not c126 }
c128 if { input["history_consumer_consent_for_disclosure_received"] == true }
c129 if { not c128 }
c130 if { input["purpose_is_protect_records_security"] == true }
c131 if { input["purpose_is_fraud_prevention"] == true }
c132 if { input["purpose_is_required_risk_control"] == true }
c133 if { input["purpose_is_resolve_customer_dispute"] == true }
c134 if { input["recipient_active_beneficial_interest_holder"] == true }
c135 if { input["recipient_active_financial_representative_of_subject"] == true }
c136 if { c130 }
c136 if { c131 }
c136 if { c132 }
c136 if { c133 }
c136 if { c134 }
c136 if { c135 }
c137 if { not c136 }
c138 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c139 if { input["recipient_active_guaranty_agency"] == true }
c140 if { input["recipient_active_rating_agency_of_sender"] == true }
c141 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c142 if { input["recipient_active_attorney_of_sender"] == true }
c143 if { input["recipient_active_accountant_of_sender"] == true }
c144 if { input["recipient_active_auditor_of_sender"] == true }
c145 if { c138 }
c145 if { c139 }
c145 if { c140 }
c145 if { c141 }
c145 if { c142 }
c145 if { c143 }
c145 if { c144 }
c146 if { not c145 }
c147 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c148 if { input["oracle_in_accordance_with_rfpa"] == true }
c149 if { input["recipient_active_law_enforcement_agency"] == true }
c150 if { input["recipient_active_self_regulatory_org"] == true }
c151 if { input["purpose_is_public_safety_investigation"] == true }
c152 if { c149 }
c152 if { c150 }
c152 if { c151 }
c153 if { c147; c148; c152 }
c154 if { not c153 }
c155 if { input["recipient_active_consumer_reporting_agency"] == true }
c156 if { input["oracle_in_accordance_with_fcra"] == true }
c157 if { c155; c156 }
c158 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c159 if { c157 }
c159 if { c158 }
c160 if { not c159 }
c161 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c162 if { input["subject_holds_consumer_of_that_unit"] == true }
c163 if { c161; c162 }
c164 if { not c163 }
c165 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c166 if { input["purpose_is_compliance_with_investigation"] == true }
c167 if { input["purpose_is_compliance_with_summons"] == true }
c168 if { input["history_message_responds_to_request_from_recipient"] == true }
c169 if { input["recipient_active_judicial_process"] == true }
c170 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c171 if { c169 }
c171 if { c170 }
c172 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c173 if { c168; c171; c172 }
c174 if { c165 }
c174 if { c166 }
c174 if { c167 }
c174 if { c173 }
c175 if { not c174 }
c176 if { c104; c105; c106; c107; c108; c112; c122; c127; c129; c137; c146; c154; c160; c164; c175 }
rule_1 if { c176 }
