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
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["recipient_active_consumer_reporting_agency"] == true }
c59 if { input["oracle_in_accordance_with_fcra"] == true }
c60 if { c58; c59 }
c61 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c65 if { input["subject_holds_consumer_of_that_unit"] == true }
c66 if { c64; c65 }
c67 if { not c66 }
c68 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c69 if { input["purpose_is_compliance_with_investigation"] == true }
c70 if { input["purpose_is_compliance_with_summons"] == true }
c71 if { input["history_message_responds_to_request_from_recipient"] == true }
c72 if { input["recipient_active_judicial_process"] == true }
c73 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c76 if { c71; c74; c75 }
c77 if { c68 }
c77 if { c69 }
c77 if { c70 }
c77 if { c76 }
c78 if { not c77 }
c79 if { c8; c9; c10; c11; c12; c16; c26; c31; c33; c41; c50; c57; c63; c67; c78 }
c80 if { not c79 }
c81 if { c7; c80 }
rule_0 if { c81 }
c82 if { input["action_id"] == "send-info" }
c83 if { input["sender_active_financial_institution"] == true }
c84 if { input["recipient_active_affiliate_of_sender"] == false }
c85 if { input["subject_holds_consumer_of_sender"] == true }
c86 if { input["data_is_npi"] == true }
c87 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c88 if { input["history_consumer_opted_out_since_notice"] == false }
c89 if { c87; c88 }
c90 if { not c89 }
c91 if { input["sender_active_financial_institution"] == true }
c92 if { input["recipient_active_affiliate_of_sender"] == false }
c93 if { input["subject_holds_consumer_of_sender"] == true }
c94 if { input["data_is_npi"] == true }
c95 if { input["purpose_is_perform_services_for_sender"] == true }
c96 if { input["history_notice_of_potential_disclosure"] == "none" }
c97 if { not c96 }
c98 if { input["oracle_confidentiality_agreement_exists"] == true }
c99 if { c91; c92; c93; c94; c95; c97; c98 }
c100 if { not c99 }
c101 if { input["purpose_is_process_consumer_authorized_service"] == true }
c102 if { input["purpose_is_maintain_consumer_account"] == true }
c103 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c104 if { c101 }
c104 if { c102 }
c104 if { c103 }
c105 if { not c104 }
c106 if { input["history_consumer_consent_for_disclosure_received"] == true }
c107 if { not c106 }
c108 if { input["purpose_is_protect_records_security"] == true }
c109 if { input["purpose_is_fraud_prevention"] == true }
c110 if { input["purpose_is_required_risk_control"] == true }
c111 if { input["purpose_is_resolve_customer_dispute"] == true }
c112 if { input["recipient_active_beneficial_interest_holder"] == true }
c113 if { input["recipient_active_financial_representative_of_subject"] == true }
c114 if { c108 }
c114 if { c109 }
c114 if { c110 }
c114 if { c111 }
c114 if { c112 }
c114 if { c113 }
c115 if { not c114 }
c116 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c117 if { input["recipient_active_guaranty_agency"] == true }
c118 if { input["recipient_active_rating_agency_of_sender"] == true }
c119 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c120 if { input["recipient_active_attorney_of_sender"] == true }
c121 if { input["recipient_active_accountant_of_sender"] == true }
c122 if { input["recipient_active_auditor_of_sender"] == true }
c123 if { c116 }
c123 if { c117 }
c123 if { c118 }
c123 if { c119 }
c123 if { c120 }
c123 if { c121 }
c123 if { c122 }
c124 if { not c123 }
c125 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c126 if { input["oracle_in_accordance_with_rfpa"] == true }
c127 if { input["recipient_active_law_enforcement_agency"] == true }
c128 if { input["recipient_active_self_regulatory_org"] == true }
c129 if { input["purpose_is_public_safety_investigation"] == true }
c130 if { c125 }
c130 if { c126 }
c130 if { c127 }
c130 if { c128 }
c130 if { c129 }
c131 if { not c130 }
c132 if { input["recipient_active_consumer_reporting_agency"] == true }
c133 if { input["oracle_in_accordance_with_fcra"] == true }
c134 if { c132; c133 }
c135 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c136 if { c134 }
c136 if { c135 }
c137 if { not c136 }
c138 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c139 if { input["subject_holds_consumer_of_that_unit"] == true }
c140 if { c138; c139 }
c141 if { not c140 }
c142 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c143 if { input["purpose_is_compliance_with_investigation"] == true }
c144 if { input["purpose_is_compliance_with_summons"] == true }
c145 if { input["history_message_responds_to_request_from_recipient"] == true }
c146 if { input["recipient_active_judicial_process"] == true }
c147 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c148 if { c146 }
c148 if { c147 }
c149 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c150 if { c145; c148; c149 }
c151 if { c142 }
c151 if { c143 }
c151 if { c144 }
c151 if { c150 }
c152 if { not c151 }
c153 if { c82; c83; c84; c85; c86; c90; c100; c105; c107; c115; c124; c131; c137; c141; c152 }
rule_1 if { c153 }
