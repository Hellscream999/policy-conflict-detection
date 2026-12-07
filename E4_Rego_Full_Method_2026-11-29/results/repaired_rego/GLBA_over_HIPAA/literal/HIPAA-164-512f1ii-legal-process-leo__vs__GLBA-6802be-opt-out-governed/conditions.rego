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
c62 if { c57 }
c62 if { c58 }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["recipient_active_consumer_reporting_agency"] == true }
c65 if { input["oracle_in_accordance_with_fcra"] == true }
c66 if { c64; c65 }
c67 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c68 if { c66 }
c68 if { c67 }
c69 if { not c68 }
c70 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c71 if { input["subject_holds_consumer_of_that_unit"] == true }
c72 if { c70; c71 }
c73 if { not c72 }
c74 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c75 if { input["purpose_is_compliance_with_investigation"] == true }
c76 if { input["purpose_is_compliance_with_summons"] == true }
c77 if { input["history_message_responds_to_request_from_recipient"] == true }
c78 if { input["recipient_active_judicial_process"] == true }
c79 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c80 if { c78 }
c80 if { c79 }
c81 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c82 if { c77; c80; c81 }
c83 if { c74 }
c83 if { c75 }
c83 if { c76 }
c83 if { c82 }
c84 if { not c83 }
c85 if { c14; c15; c16; c17; c18; c22; c32; c37; c39; c47; c56; c63; c69; c73; c84 }
c86 if { not c85 }
c87 if { c13; c86 }
rule_0 if { c87 }
c88 if { input["action_id"] == "send-info" }
c89 if { input["sender_active_financial_institution"] == true }
c90 if { input["recipient_active_affiliate_of_sender"] == false }
c91 if { input["subject_holds_consumer_of_sender"] == true }
c92 if { input["data_is_npi"] == true }
c93 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c94 if { input["history_consumer_opted_out_since_notice"] == false }
c95 if { c93; c94 }
c96 if { not c95 }
c97 if { input["sender_active_financial_institution"] == true }
c98 if { input["recipient_active_affiliate_of_sender"] == false }
c99 if { input["subject_holds_consumer_of_sender"] == true }
c100 if { input["data_is_npi"] == true }
c101 if { input["purpose_is_perform_services_for_sender"] == true }
c102 if { input["history_notice_of_potential_disclosure"] == "none" }
c103 if { not c102 }
c104 if { input["oracle_confidentiality_agreement_exists"] == true }
c105 if { c97; c98; c99; c100; c101; c103; c104 }
c106 if { not c105 }
c107 if { input["purpose_is_process_consumer_authorized_service"] == true }
c108 if { input["purpose_is_maintain_consumer_account"] == true }
c109 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c110 if { c107 }
c110 if { c108 }
c110 if { c109 }
c111 if { not c110 }
c112 if { input["history_consumer_consent_for_disclosure_received"] == true }
c113 if { not c112 }
c114 if { input["purpose_is_protect_records_security"] == true }
c115 if { input["purpose_is_fraud_prevention"] == true }
c116 if { input["purpose_is_required_risk_control"] == true }
c117 if { input["purpose_is_resolve_customer_dispute"] == true }
c118 if { input["recipient_active_beneficial_interest_holder"] == true }
c119 if { input["recipient_active_financial_representative_of_subject"] == true }
c120 if { c114 }
c120 if { c115 }
c120 if { c116 }
c120 if { c117 }
c120 if { c118 }
c120 if { c119 }
c121 if { not c120 }
c122 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c123 if { input["recipient_active_guaranty_agency"] == true }
c124 if { input["recipient_active_rating_agency_of_sender"] == true }
c125 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c126 if { input["recipient_active_attorney_of_sender"] == true }
c127 if { input["recipient_active_accountant_of_sender"] == true }
c128 if { input["recipient_active_auditor_of_sender"] == true }
c129 if { c122 }
c129 if { c123 }
c129 if { c124 }
c129 if { c125 }
c129 if { c126 }
c129 if { c127 }
c129 if { c128 }
c130 if { not c129 }
c131 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c132 if { input["oracle_in_accordance_with_rfpa"] == true }
c133 if { input["recipient_active_law_enforcement_agency"] == true }
c134 if { input["recipient_active_self_regulatory_org"] == true }
c135 if { input["purpose_is_public_safety_investigation"] == true }
c136 if { c131 }
c136 if { c132 }
c136 if { c133 }
c136 if { c134 }
c136 if { c135 }
c137 if { not c136 }
c138 if { input["recipient_active_consumer_reporting_agency"] == true }
c139 if { input["oracle_in_accordance_with_fcra"] == true }
c140 if { c138; c139 }
c141 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c142 if { c140 }
c142 if { c141 }
c143 if { not c142 }
c144 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c145 if { input["subject_holds_consumer_of_that_unit"] == true }
c146 if { c144; c145 }
c147 if { not c146 }
c148 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c149 if { input["purpose_is_compliance_with_investigation"] == true }
c150 if { input["purpose_is_compliance_with_summons"] == true }
c151 if { input["history_message_responds_to_request_from_recipient"] == true }
c152 if { input["recipient_active_judicial_process"] == true }
c153 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c154 if { c152 }
c154 if { c153 }
c155 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c156 if { c151; c154; c155 }
c157 if { c148 }
c157 if { c149 }
c157 if { c150 }
c157 if { c156 }
c158 if { not c157 }
c159 if { c88; c89; c90; c91; c92; c96; c106; c111; c113; c121; c130; c137; c143; c147; c158 }
rule_1 if { c159 }
