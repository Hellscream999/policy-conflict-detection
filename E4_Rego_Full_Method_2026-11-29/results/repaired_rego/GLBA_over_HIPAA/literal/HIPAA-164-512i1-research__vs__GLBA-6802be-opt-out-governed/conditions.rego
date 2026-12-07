package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_researcher"] == true }
c4 if { input["subject_holds_deceased"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_research"] == true }
c7 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c8 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c11 if { input["oracle_recipient_represents_no_information_removed"] == true }
c12 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c13 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c14 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c15 if { c1; c2; c3; c4; c5; c6; c9; c10; c11; c12; c13; c14 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_npi"] == true }
c21 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c22 if { input["history_consumer_opted_out_since_notice"] == false }
c23 if { c21; c22 }
c24 if { not c23 }
c25 if { input["sender_active_financial_institution"] == true }
c26 if { input["recipient_active_affiliate_of_sender"] == false }
c27 if { input["subject_holds_consumer_of_sender"] == true }
c28 if { input["data_is_npi"] == true }
c29 if { input["purpose_is_perform_services_for_sender"] == true }
c30 if { input["history_notice_of_potential_disclosure"] == "none" }
c31 if { not c30 }
c32 if { input["oracle_confidentiality_agreement_exists"] == true }
c33 if { c25; c26; c27; c28; c29; c31; c32 }
c34 if { not c33 }
c35 if { input["purpose_is_process_consumer_authorized_service"] == true }
c36 if { input["purpose_is_maintain_consumer_account"] == true }
c37 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c38 if { c35 }
c38 if { c36 }
c38 if { c37 }
c39 if { not c38 }
c40 if { input["history_consumer_consent_for_disclosure_received"] == true }
c41 if { not c40 }
c42 if { input["purpose_is_protect_records_security"] == true }
c43 if { input["purpose_is_fraud_prevention"] == true }
c44 if { input["purpose_is_required_risk_control"] == true }
c45 if { input["purpose_is_resolve_customer_dispute"] == true }
c46 if { input["recipient_active_beneficial_interest_holder"] == true }
c47 if { input["recipient_active_financial_representative_of_subject"] == true }
c48 if { c42 }
c48 if { c43 }
c48 if { c44 }
c48 if { c45 }
c48 if { c46 }
c48 if { c47 }
c49 if { not c48 }
c50 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c51 if { input["recipient_active_guaranty_agency"] == true }
c52 if { input["recipient_active_rating_agency_of_sender"] == true }
c53 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c54 if { input["recipient_active_attorney_of_sender"] == true }
c55 if { input["recipient_active_accountant_of_sender"] == true }
c56 if { input["recipient_active_auditor_of_sender"] == true }
c57 if { c50 }
c57 if { c51 }
c57 if { c52 }
c57 if { c53 }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c60 if { input["oracle_in_accordance_with_rfpa"] == true }
c61 if { input["recipient_active_law_enforcement_agency"] == true }
c62 if { input["recipient_active_self_regulatory_org"] == true }
c63 if { input["purpose_is_public_safety_investigation"] == true }
c64 if { c59 }
c64 if { c60 }
c64 if { c61 }
c64 if { c62 }
c64 if { c63 }
c65 if { not c64 }
c66 if { input["recipient_active_consumer_reporting_agency"] == true }
c67 if { input["oracle_in_accordance_with_fcra"] == true }
c68 if { c66; c67 }
c69 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c70 if { c68 }
c70 if { c69 }
c71 if { not c70 }
c72 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c73 if { input["subject_holds_consumer_of_that_unit"] == true }
c74 if { c72; c73 }
c75 if { not c74 }
c76 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c77 if { input["purpose_is_compliance_with_investigation"] == true }
c78 if { input["purpose_is_compliance_with_summons"] == true }
c79 if { input["history_message_responds_to_request_from_recipient"] == true }
c80 if { input["recipient_active_judicial_process"] == true }
c81 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c82 if { c80 }
c82 if { c81 }
c83 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c84 if { c79; c82; c83 }
c85 if { c76 }
c85 if { c77 }
c85 if { c78 }
c85 if { c84 }
c86 if { not c85 }
c87 if { c16; c17; c18; c19; c20; c24; c34; c39; c41; c49; c58; c65; c71; c75; c86 }
c88 if { not c87 }
c89 if { c15; c88 }
rule_0 if { c89 }
c90 if { input["action_id"] == "send-info" }
c91 if { input["sender_active_financial_institution"] == true }
c92 if { input["recipient_active_affiliate_of_sender"] == false }
c93 if { input["subject_holds_consumer_of_sender"] == true }
c94 if { input["data_is_npi"] == true }
c95 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c96 if { input["history_consumer_opted_out_since_notice"] == false }
c97 if { c95; c96 }
c98 if { not c97 }
c99 if { input["sender_active_financial_institution"] == true }
c100 if { input["recipient_active_affiliate_of_sender"] == false }
c101 if { input["subject_holds_consumer_of_sender"] == true }
c102 if { input["data_is_npi"] == true }
c103 if { input["purpose_is_perform_services_for_sender"] == true }
c104 if { input["history_notice_of_potential_disclosure"] == "none" }
c105 if { not c104 }
c106 if { input["oracle_confidentiality_agreement_exists"] == true }
c107 if { c99; c100; c101; c102; c103; c105; c106 }
c108 if { not c107 }
c109 if { input["purpose_is_process_consumer_authorized_service"] == true }
c110 if { input["purpose_is_maintain_consumer_account"] == true }
c111 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c112 if { c109 }
c112 if { c110 }
c112 if { c111 }
c113 if { not c112 }
c114 if { input["history_consumer_consent_for_disclosure_received"] == true }
c115 if { not c114 }
c116 if { input["purpose_is_protect_records_security"] == true }
c117 if { input["purpose_is_fraud_prevention"] == true }
c118 if { input["purpose_is_required_risk_control"] == true }
c119 if { input["purpose_is_resolve_customer_dispute"] == true }
c120 if { input["recipient_active_beneficial_interest_holder"] == true }
c121 if { input["recipient_active_financial_representative_of_subject"] == true }
c122 if { c116 }
c122 if { c117 }
c122 if { c118 }
c122 if { c119 }
c122 if { c120 }
c122 if { c121 }
c123 if { not c122 }
c124 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c125 if { input["recipient_active_guaranty_agency"] == true }
c126 if { input["recipient_active_rating_agency_of_sender"] == true }
c127 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c128 if { input["recipient_active_attorney_of_sender"] == true }
c129 if { input["recipient_active_accountant_of_sender"] == true }
c130 if { input["recipient_active_auditor_of_sender"] == true }
c131 if { c124 }
c131 if { c125 }
c131 if { c126 }
c131 if { c127 }
c131 if { c128 }
c131 if { c129 }
c131 if { c130 }
c132 if { not c131 }
c133 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c134 if { input["oracle_in_accordance_with_rfpa"] == true }
c135 if { input["recipient_active_law_enforcement_agency"] == true }
c136 if { input["recipient_active_self_regulatory_org"] == true }
c137 if { input["purpose_is_public_safety_investigation"] == true }
c138 if { c133 }
c138 if { c134 }
c138 if { c135 }
c138 if { c136 }
c138 if { c137 }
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
c161 if { c90; c91; c92; c93; c94; c98; c108; c113; c115; c123; c132; c139; c145; c149; c160 }
rule_1 if { c161 }
