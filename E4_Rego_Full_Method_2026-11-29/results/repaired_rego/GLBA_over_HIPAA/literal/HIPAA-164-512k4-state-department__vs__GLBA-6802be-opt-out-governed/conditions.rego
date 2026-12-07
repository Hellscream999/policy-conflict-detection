package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_component_of_dos"] == true }
c4 if { input["recipient_active_dos_official"] == true }
c5 if { input["data_is_medical_suitability_for_purpose"] == true }
c6 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c7 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c8 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c9 if { c6 }
c9 if { c7 }
c9 if { c8 }
c10 if { c1; c2; c3; c4; c5; c9 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_npi"] == true }
c16 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c17 if { input["history_consumer_opted_out_since_notice"] == false }
c18 if { c16; c17 }
c19 if { not c18 }
c20 if { input["sender_active_financial_institution"] == true }
c21 if { input["recipient_active_affiliate_of_sender"] == false }
c22 if { input["subject_holds_consumer_of_sender"] == true }
c23 if { input["data_is_npi"] == true }
c24 if { input["purpose_is_perform_services_for_sender"] == true }
c25 if { input["history_notice_of_potential_disclosure"] == "none" }
c26 if { not c25 }
c27 if { input["oracle_confidentiality_agreement_exists"] == true }
c28 if { c20; c21; c22; c23; c24; c26; c27 }
c29 if { not c28 }
c30 if { input["purpose_is_process_consumer_authorized_service"] == true }
c31 if { input["purpose_is_maintain_consumer_account"] == true }
c32 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { not c33 }
c35 if { input["history_consumer_consent_for_disclosure_received"] == true }
c36 if { not c35 }
c37 if { input["purpose_is_protect_records_security"] == true }
c38 if { input["purpose_is_fraud_prevention"] == true }
c39 if { input["purpose_is_required_risk_control"] == true }
c40 if { input["purpose_is_resolve_customer_dispute"] == true }
c41 if { input["recipient_active_beneficial_interest_holder"] == true }
c42 if { input["recipient_active_financial_representative_of_subject"] == true }
c43 if { c37 }
c43 if { c38 }
c43 if { c39 }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c46 if { input["recipient_active_guaranty_agency"] == true }
c47 if { input["recipient_active_rating_agency_of_sender"] == true }
c48 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c49 if { input["recipient_active_attorney_of_sender"] == true }
c50 if { input["recipient_active_accountant_of_sender"] == true }
c51 if { input["recipient_active_auditor_of_sender"] == true }
c52 if { c45 }
c52 if { c46 }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c55 if { input["oracle_in_accordance_with_rfpa"] == true }
c56 if { input["recipient_active_law_enforcement_agency"] == true }
c57 if { input["recipient_active_self_regulatory_org"] == true }
c58 if { input["purpose_is_public_safety_investigation"] == true }
c59 if { c54 }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["recipient_active_consumer_reporting_agency"] == true }
c62 if { input["oracle_in_accordance_with_fcra"] == true }
c63 if { c61; c62 }
c64 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c68 if { input["subject_holds_consumer_of_that_unit"] == true }
c69 if { c67; c68 }
c70 if { not c69 }
c71 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c72 if { input["purpose_is_compliance_with_investigation"] == true }
c73 if { input["purpose_is_compliance_with_summons"] == true }
c74 if { input["history_message_responds_to_request_from_recipient"] == true }
c75 if { input["recipient_active_judicial_process"] == true }
c76 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c77 if { c75 }
c77 if { c76 }
c78 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c79 if { c74; c77; c78 }
c80 if { c71 }
c80 if { c72 }
c80 if { c73 }
c80 if { c79 }
c81 if { not c80 }
c82 if { c11; c12; c13; c14; c15; c19; c29; c34; c36; c44; c53; c60; c66; c70; c81 }
c83 if { not c82 }
c84 if { c10; c83 }
rule_0 if { c84 }
c85 if { input["action_id"] == "send-info" }
c86 if { input["sender_active_financial_institution"] == true }
c87 if { input["recipient_active_affiliate_of_sender"] == false }
c88 if { input["subject_holds_consumer_of_sender"] == true }
c89 if { input["data_is_npi"] == true }
c90 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c91 if { input["history_consumer_opted_out_since_notice"] == false }
c92 if { c90; c91 }
c93 if { not c92 }
c94 if { input["sender_active_financial_institution"] == true }
c95 if { input["recipient_active_affiliate_of_sender"] == false }
c96 if { input["subject_holds_consumer_of_sender"] == true }
c97 if { input["data_is_npi"] == true }
c98 if { input["purpose_is_perform_services_for_sender"] == true }
c99 if { input["history_notice_of_potential_disclosure"] == "none" }
c100 if { not c99 }
c101 if { input["oracle_confidentiality_agreement_exists"] == true }
c102 if { c94; c95; c96; c97; c98; c100; c101 }
c103 if { not c102 }
c104 if { input["purpose_is_process_consumer_authorized_service"] == true }
c105 if { input["purpose_is_maintain_consumer_account"] == true }
c106 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c107 if { c104 }
c107 if { c105 }
c107 if { c106 }
c108 if { not c107 }
c109 if { input["history_consumer_consent_for_disclosure_received"] == true }
c110 if { not c109 }
c111 if { input["purpose_is_protect_records_security"] == true }
c112 if { input["purpose_is_fraud_prevention"] == true }
c113 if { input["purpose_is_required_risk_control"] == true }
c114 if { input["purpose_is_resolve_customer_dispute"] == true }
c115 if { input["recipient_active_beneficial_interest_holder"] == true }
c116 if { input["recipient_active_financial_representative_of_subject"] == true }
c117 if { c111 }
c117 if { c112 }
c117 if { c113 }
c117 if { c114 }
c117 if { c115 }
c117 if { c116 }
c118 if { not c117 }
c119 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c120 if { input["recipient_active_guaranty_agency"] == true }
c121 if { input["recipient_active_rating_agency_of_sender"] == true }
c122 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c123 if { input["recipient_active_attorney_of_sender"] == true }
c124 if { input["recipient_active_accountant_of_sender"] == true }
c125 if { input["recipient_active_auditor_of_sender"] == true }
c126 if { c119 }
c126 if { c120 }
c126 if { c121 }
c126 if { c122 }
c126 if { c123 }
c126 if { c124 }
c126 if { c125 }
c127 if { not c126 }
c128 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c129 if { input["oracle_in_accordance_with_rfpa"] == true }
c130 if { input["recipient_active_law_enforcement_agency"] == true }
c131 if { input["recipient_active_self_regulatory_org"] == true }
c132 if { input["purpose_is_public_safety_investigation"] == true }
c133 if { c128 }
c133 if { c129 }
c133 if { c130 }
c133 if { c131 }
c133 if { c132 }
c134 if { not c133 }
c135 if { input["recipient_active_consumer_reporting_agency"] == true }
c136 if { input["oracle_in_accordance_with_fcra"] == true }
c137 if { c135; c136 }
c138 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c139 if { c137 }
c139 if { c138 }
c140 if { not c139 }
c141 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c142 if { input["subject_holds_consumer_of_that_unit"] == true }
c143 if { c141; c142 }
c144 if { not c143 }
c145 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c146 if { input["purpose_is_compliance_with_investigation"] == true }
c147 if { input["purpose_is_compliance_with_summons"] == true }
c148 if { input["history_message_responds_to_request_from_recipient"] == true }
c149 if { input["recipient_active_judicial_process"] == true }
c150 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c151 if { c149 }
c151 if { c150 }
c152 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c153 if { c148; c151; c152 }
c154 if { c145 }
c154 if { c146 }
c154 if { c147 }
c154 if { c153 }
c155 if { not c154 }
c156 if { c85; c86; c87; c88; c89; c93; c103; c108; c110; c118; c127; c134; c140; c144; c155 }
rule_1 if { c156 }
