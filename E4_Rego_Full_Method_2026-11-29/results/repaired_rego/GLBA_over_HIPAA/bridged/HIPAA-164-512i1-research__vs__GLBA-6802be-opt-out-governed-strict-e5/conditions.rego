package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_researcher"] == true }
c3 if { input["subject_holds_deceased"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_research"] == true }
c6 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c7 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c10 if { input["oracle_recipient_represents_no_information_removed"] == true }
c11 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c12 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c13 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c14 if { c0; c1; c2; c3; c4; c5; c8; c9; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c17 if { c15 }
c17 if { c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_researcher"] == true }
c21 if { input["subject_holds_deceased"] == true }
c22 if { input["data_is_phi"] == true }
c23 if { input["purpose_is_research"] == true }
c24 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c25 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c26 if { c24 }
c26 if { c25 }
c27 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c28 if { input["oracle_recipient_represents_no_information_removed"] == true }
c29 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c30 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c31 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c32 if { c18; c19; c20; c21; c22; c23; c26; c27; c28; c29; c30; c31 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_financial_institution"] == true }
c35 if { input["recipient_active_affiliate_of_sender"] == false }
c36 if { input["subject_holds_consumer_of_sender"] == true }
c37 if { input["data_is_npi"] == true }
c38 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c39 if { input["history_consumer_opted_out_since_notice"] == false }
c40 if { c38; c39 }
c41 if { not c40 }
c42 if { input["sender_active_financial_institution"] == true }
c43 if { input["recipient_active_affiliate_of_sender"] == false }
c44 if { input["subject_holds_consumer_of_sender"] == true }
c45 if { input["data_is_npi"] == true }
c46 if { input["purpose_is_perform_services_for_sender"] == true }
c47 if { input["history_notice_of_potential_disclosure"] == "none" }
c48 if { not c47 }
c49 if { input["oracle_confidentiality_agreement_exists"] == true }
c50 if { c42; c43; c44; c45; c46; c48; c49 }
c51 if { not c50 }
c52 if { input["purpose_is_process_consumer_authorized_service"] == true }
c53 if { input["purpose_is_maintain_consumer_account"] == true }
c54 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["history_consumer_consent_for_disclosure_received"] == true }
c58 if { not c57 }
c59 if { input["purpose_is_protect_records_security"] == true }
c60 if { input["purpose_is_fraud_prevention"] == true }
c61 if { input["purpose_is_required_risk_control"] == true }
c62 if { input["purpose_is_resolve_customer_dispute"] == true }
c63 if { input["recipient_active_beneficial_interest_holder"] == true }
c64 if { input["recipient_active_financial_representative_of_subject"] == true }
c65 if { c59 }
c65 if { c60 }
c65 if { c61 }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c68 if { input["recipient_active_guaranty_agency"] == true }
c69 if { input["recipient_active_rating_agency_of_sender"] == true }
c70 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c71 if { input["recipient_active_attorney_of_sender"] == true }
c72 if { input["recipient_active_accountant_of_sender"] == true }
c73 if { input["recipient_active_auditor_of_sender"] == true }
c74 if { c67 }
c74 if { c68 }
c74 if { c69 }
c74 if { c70 }
c74 if { c71 }
c74 if { c72 }
c74 if { c73 }
c75 if { not c74 }
c76 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c77 if { input["oracle_in_accordance_with_rfpa"] == true }
c78 if { input["recipient_active_law_enforcement_agency"] == true }
c79 if { input["recipient_active_self_regulatory_org"] == true }
c80 if { input["purpose_is_public_safety_investigation"] == true }
c81 if { c78 }
c81 if { c79 }
c81 if { c80 }
c82 if { c76; c77; c81 }
c83 if { not c82 }
c84 if { input["recipient_active_consumer_reporting_agency"] == true }
c85 if { input["oracle_in_accordance_with_fcra"] == true }
c86 if { c84; c85 }
c87 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c88 if { c86 }
c88 if { c87 }
c89 if { not c88 }
c90 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c91 if { input["subject_holds_consumer_of_that_unit"] == true }
c92 if { c90; c91 }
c93 if { not c92 }
c94 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c95 if { input["purpose_is_compliance_with_investigation"] == true }
c96 if { input["purpose_is_compliance_with_summons"] == true }
c97 if { input["history_message_responds_to_request_from_recipient"] == true }
c98 if { input["recipient_active_judicial_process"] == true }
c99 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c100 if { c98 }
c100 if { c99 }
c101 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c102 if { c97; c100; c101 }
c103 if { c94 }
c103 if { c95 }
c103 if { c96 }
c103 if { c102 }
c104 if { not c103 }
c105 if { c33; c34; c35; c36; c37; c41; c51; c56; c58; c66; c75; c83; c89; c93; c104 }
c106 if { not c105 }
c107 if { c32; c106 }
rule_0 if { c107 }
c108 if { input["action_id"] == "send-info" }
c109 if { input["sender_active_financial_institution"] == true }
c110 if { input["recipient_active_affiliate_of_sender"] == false }
c111 if { input["subject_holds_consumer_of_sender"] == true }
c112 if { input["data_is_npi"] == true }
c113 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c114 if { input["history_consumer_opted_out_since_notice"] == false }
c115 if { c113; c114 }
c116 if { not c115 }
c117 if { input["sender_active_financial_institution"] == true }
c118 if { input["recipient_active_affiliate_of_sender"] == false }
c119 if { input["subject_holds_consumer_of_sender"] == true }
c120 if { input["data_is_npi"] == true }
c121 if { input["purpose_is_perform_services_for_sender"] == true }
c122 if { input["history_notice_of_potential_disclosure"] == "none" }
c123 if { not c122 }
c124 if { input["oracle_confidentiality_agreement_exists"] == true }
c125 if { c117; c118; c119; c120; c121; c123; c124 }
c126 if { not c125 }
c127 if { input["purpose_is_process_consumer_authorized_service"] == true }
c128 if { input["purpose_is_maintain_consumer_account"] == true }
c129 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c130 if { c127 }
c130 if { c128 }
c130 if { c129 }
c131 if { not c130 }
c132 if { input["history_consumer_consent_for_disclosure_received"] == true }
c133 if { not c132 }
c134 if { input["purpose_is_protect_records_security"] == true }
c135 if { input["purpose_is_fraud_prevention"] == true }
c136 if { input["purpose_is_required_risk_control"] == true }
c137 if { input["purpose_is_resolve_customer_dispute"] == true }
c138 if { input["recipient_active_beneficial_interest_holder"] == true }
c139 if { input["recipient_active_financial_representative_of_subject"] == true }
c140 if { c134 }
c140 if { c135 }
c140 if { c136 }
c140 if { c137 }
c140 if { c138 }
c140 if { c139 }
c141 if { not c140 }
c142 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c143 if { input["recipient_active_guaranty_agency"] == true }
c144 if { input["recipient_active_rating_agency_of_sender"] == true }
c145 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c146 if { input["recipient_active_attorney_of_sender"] == true }
c147 if { input["recipient_active_accountant_of_sender"] == true }
c148 if { input["recipient_active_auditor_of_sender"] == true }
c149 if { c142 }
c149 if { c143 }
c149 if { c144 }
c149 if { c145 }
c149 if { c146 }
c149 if { c147 }
c149 if { c148 }
c150 if { not c149 }
c151 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c152 if { input["oracle_in_accordance_with_rfpa"] == true }
c153 if { input["recipient_active_law_enforcement_agency"] == true }
c154 if { input["recipient_active_self_regulatory_org"] == true }
c155 if { input["purpose_is_public_safety_investigation"] == true }
c156 if { c153 }
c156 if { c154 }
c156 if { c155 }
c157 if { c151; c152; c156 }
c158 if { not c157 }
c159 if { input["recipient_active_consumer_reporting_agency"] == true }
c160 if { input["oracle_in_accordance_with_fcra"] == true }
c161 if { c159; c160 }
c162 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c163 if { c161 }
c163 if { c162 }
c164 if { not c163 }
c165 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c166 if { input["subject_holds_consumer_of_that_unit"] == true }
c167 if { c165; c166 }
c168 if { not c167 }
c169 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c170 if { input["purpose_is_compliance_with_investigation"] == true }
c171 if { input["purpose_is_compliance_with_summons"] == true }
c172 if { input["history_message_responds_to_request_from_recipient"] == true }
c173 if { input["recipient_active_judicial_process"] == true }
c174 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c175 if { c173 }
c175 if { c174 }
c176 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c177 if { c172; c175; c176 }
c178 if { c169 }
c178 if { c170 }
c178 if { c171 }
c178 if { c177 }
c179 if { not c178 }
c180 if { c108; c109; c110; c111; c112; c116; c126; c131; c133; c141; c150; c158; c164; c168; c179 }
rule_1 if { c180 }
