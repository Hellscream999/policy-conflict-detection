package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_component_of_dos"] == true }
c3 if { input["recipient_active_dos_official"] == true }
c4 if { input["data_is_medical_suitability_for_purpose"] == true }
c5 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c6 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c7 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c8 if { c5 }
c8 if { c6 }
c8 if { c7 }
c9 if { c0; c1; c2; c3; c4; c8 }
c10 if { not c9 }
c11 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c12 if { c10 }
c12 if { c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_covered_entity"] == true }
c15 if { input["sender_active_component_of_dos"] == true }
c16 if { input["recipient_active_dos_official"] == true }
c17 if { input["data_is_medical_suitability_for_purpose"] == true }
c18 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c19 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c20 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c21 if { c18 }
c21 if { c19 }
c21 if { c20 }
c22 if { c13; c14; c15; c16; c17; c21 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c29 if { input["history_consumer_opted_out_since_notice"] == false }
c30 if { c28; c29 }
c31 if { not c30 }
c32 if { input["sender_active_financial_institution"] == true }
c33 if { input["recipient_active_affiliate_of_sender"] == false }
c34 if { input["subject_holds_consumer_of_sender"] == true }
c35 if { input["data_is_npi"] == true }
c36 if { input["purpose_is_perform_services_for_sender"] == true }
c37 if { input["history_notice_of_potential_disclosure"] == "none" }
c38 if { not c37 }
c39 if { input["oracle_confidentiality_agreement_exists"] == true }
c40 if { c32; c33; c34; c35; c36; c38; c39 }
c41 if { not c40 }
c42 if { input["purpose_is_process_consumer_authorized_service"] == true }
c43 if { input["purpose_is_maintain_consumer_account"] == true }
c44 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["history_consumer_consent_for_disclosure_received"] == true }
c48 if { not c47 }
c49 if { input["purpose_is_protect_records_security"] == true }
c50 if { input["purpose_is_fraud_prevention"] == true }
c51 if { input["purpose_is_required_risk_control"] == true }
c52 if { input["purpose_is_resolve_customer_dispute"] == true }
c53 if { input["recipient_active_beneficial_interest_holder"] == true }
c54 if { input["recipient_active_financial_representative_of_subject"] == true }
c55 if { c49 }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c58 if { input["recipient_active_guaranty_agency"] == true }
c59 if { input["recipient_active_rating_agency_of_sender"] == true }
c60 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c61 if { input["recipient_active_attorney_of_sender"] == true }
c62 if { input["recipient_active_accountant_of_sender"] == true }
c63 if { input["recipient_active_auditor_of_sender"] == true }
c64 if { c57 }
c64 if { c58 }
c64 if { c59 }
c64 if { c60 }
c64 if { c61 }
c64 if { c62 }
c64 if { c63 }
c65 if { not c64 }
c66 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c67 if { input["oracle_in_accordance_with_rfpa"] == true }
c68 if { input["recipient_active_law_enforcement_agency"] == true }
c69 if { input["recipient_active_self_regulatory_org"] == true }
c70 if { input["purpose_is_public_safety_investigation"] == true }
c71 if { c68 }
c71 if { c69 }
c71 if { c70 }
c72 if { c66; c67; c71 }
c73 if { not c72 }
c74 if { input["recipient_active_consumer_reporting_agency"] == true }
c75 if { input["oracle_in_accordance_with_fcra"] == true }
c76 if { c74; c75 }
c77 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c81 if { input["subject_holds_consumer_of_that_unit"] == true }
c82 if { c80; c81 }
c83 if { not c82 }
c84 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c85 if { input["purpose_is_compliance_with_investigation"] == true }
c86 if { input["purpose_is_compliance_with_summons"] == true }
c87 if { input["history_message_responds_to_request_from_recipient"] == true }
c88 if { input["recipient_active_judicial_process"] == true }
c89 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c90 if { c88 }
c90 if { c89 }
c91 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c92 if { c87; c90; c91 }
c93 if { c84 }
c93 if { c85 }
c93 if { c86 }
c93 if { c92 }
c94 if { not c93 }
c95 if { c23; c24; c25; c26; c27; c31; c41; c46; c48; c56; c65; c73; c79; c83; c94 }
c96 if { not c95 }
c97 if { c22; c96 }
rule_0 if { c97 }
c98 if { input["action_id"] == "send-info" }
c99 if { input["sender_active_financial_institution"] == true }
c100 if { input["recipient_active_affiliate_of_sender"] == false }
c101 if { input["subject_holds_consumer_of_sender"] == true }
c102 if { input["data_is_npi"] == true }
c103 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c104 if { input["history_consumer_opted_out_since_notice"] == false }
c105 if { c103; c104 }
c106 if { not c105 }
c107 if { input["sender_active_financial_institution"] == true }
c108 if { input["recipient_active_affiliate_of_sender"] == false }
c109 if { input["subject_holds_consumer_of_sender"] == true }
c110 if { input["data_is_npi"] == true }
c111 if { input["purpose_is_perform_services_for_sender"] == true }
c112 if { input["history_notice_of_potential_disclosure"] == "none" }
c113 if { not c112 }
c114 if { input["oracle_confidentiality_agreement_exists"] == true }
c115 if { c107; c108; c109; c110; c111; c113; c114 }
c116 if { not c115 }
c117 if { input["purpose_is_process_consumer_authorized_service"] == true }
c118 if { input["purpose_is_maintain_consumer_account"] == true }
c119 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c120 if { c117 }
c120 if { c118 }
c120 if { c119 }
c121 if { not c120 }
c122 if { input["history_consumer_consent_for_disclosure_received"] == true }
c123 if { not c122 }
c124 if { input["purpose_is_protect_records_security"] == true }
c125 if { input["purpose_is_fraud_prevention"] == true }
c126 if { input["purpose_is_required_risk_control"] == true }
c127 if { input["purpose_is_resolve_customer_dispute"] == true }
c128 if { input["recipient_active_beneficial_interest_holder"] == true }
c129 if { input["recipient_active_financial_representative_of_subject"] == true }
c130 if { c124 }
c130 if { c125 }
c130 if { c126 }
c130 if { c127 }
c130 if { c128 }
c130 if { c129 }
c131 if { not c130 }
c132 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c133 if { input["recipient_active_guaranty_agency"] == true }
c134 if { input["recipient_active_rating_agency_of_sender"] == true }
c135 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c136 if { input["recipient_active_attorney_of_sender"] == true }
c137 if { input["recipient_active_accountant_of_sender"] == true }
c138 if { input["recipient_active_auditor_of_sender"] == true }
c139 if { c132 }
c139 if { c133 }
c139 if { c134 }
c139 if { c135 }
c139 if { c136 }
c139 if { c137 }
c139 if { c138 }
c140 if { not c139 }
c141 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c142 if { input["oracle_in_accordance_with_rfpa"] == true }
c143 if { input["recipient_active_law_enforcement_agency"] == true }
c144 if { input["recipient_active_self_regulatory_org"] == true }
c145 if { input["purpose_is_public_safety_investigation"] == true }
c146 if { c143 }
c146 if { c144 }
c146 if { c145 }
c147 if { c141; c142; c146 }
c148 if { not c147 }
c149 if { input["recipient_active_consumer_reporting_agency"] == true }
c150 if { input["oracle_in_accordance_with_fcra"] == true }
c151 if { c149; c150 }
c152 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c153 if { c151 }
c153 if { c152 }
c154 if { not c153 }
c155 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c156 if { input["subject_holds_consumer_of_that_unit"] == true }
c157 if { c155; c156 }
c158 if { not c157 }
c159 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c160 if { input["purpose_is_compliance_with_investigation"] == true }
c161 if { input["purpose_is_compliance_with_summons"] == true }
c162 if { input["history_message_responds_to_request_from_recipient"] == true }
c163 if { input["recipient_active_judicial_process"] == true }
c164 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c165 if { c163 }
c165 if { c164 }
c166 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c167 if { c162; c165; c166 }
c168 if { c159 }
c168 if { c160 }
c168 if { c161 }
c168 if { c167 }
c169 if { not c168 }
c170 if { c98; c99; c100; c101; c102; c106; c116; c121; c123; c131; c140; c148; c154; c158; c169 }
rule_1 if { c170 }
