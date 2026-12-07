package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_correctional_institution"] == true }
c4 if { input["recipient_active_law_enforcement_official"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c7 if { input["data_is_phi"] == true }
c8 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c9 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c10 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c11 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c12 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c13 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c14 if { c1; c2; c5; c6; c7; c8; c9; c10; c11; c12; c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_financial_institution"] == true }
c17 if { input["recipient_active_affiliate_of_sender"] == false }
c18 if { input["subject_holds_consumer_of_sender"] == true }
c19 if { input["data_is_npi"] == true }
c20 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c21 if { input["history_consumer_opted_out_since_notice"] == false }
c22 if { c20; c21 }
c23 if { not c22 }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["purpose_is_perform_services_for_sender"] == true }
c29 if { input["history_notice_of_potential_disclosure"] == "none" }
c30 if { not c29 }
c31 if { input["oracle_confidentiality_agreement_exists"] == true }
c32 if { c24; c25; c26; c27; c28; c30; c31 }
c33 if { not c32 }
c34 if { input["purpose_is_process_consumer_authorized_service"] == true }
c35 if { input["purpose_is_maintain_consumer_account"] == true }
c36 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c37 if { c34 }
c37 if { c35 }
c37 if { c36 }
c38 if { not c37 }
c39 if { input["history_consumer_consent_for_disclosure_received"] == true }
c40 if { not c39 }
c41 if { input["purpose_is_protect_records_security"] == true }
c42 if { input["purpose_is_fraud_prevention"] == true }
c43 if { input["purpose_is_required_risk_control"] == true }
c44 if { input["purpose_is_resolve_customer_dispute"] == true }
c45 if { input["recipient_active_beneficial_interest_holder"] == true }
c46 if { input["recipient_active_financial_representative_of_subject"] == true }
c47 if { c41 }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c50 if { input["recipient_active_guaranty_agency"] == true }
c51 if { input["recipient_active_rating_agency_of_sender"] == true }
c52 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c53 if { input["recipient_active_attorney_of_sender"] == true }
c54 if { input["recipient_active_accountant_of_sender"] == true }
c55 if { input["recipient_active_auditor_of_sender"] == true }
c56 if { c49 }
c56 if { c50 }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c59 if { input["oracle_in_accordance_with_rfpa"] == true }
c60 if { input["recipient_active_law_enforcement_agency"] == true }
c61 if { input["recipient_active_self_regulatory_org"] == true }
c62 if { input["purpose_is_public_safety_investigation"] == true }
c63 if { c58 }
c63 if { c59 }
c63 if { c60 }
c63 if { c61 }
c63 if { c62 }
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
c86 if { c15; c16; c17; c18; c19; c23; c33; c38; c40; c48; c57; c64; c70; c74; c85 }
c87 if { not c86 }
c88 if { c14; c87 }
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
c137 if { c132 }
c137 if { c133 }
c137 if { c134 }
c137 if { c135 }
c137 if { c136 }
c138 if { not c137 }
c139 if { input["recipient_active_consumer_reporting_agency"] == true }
c140 if { input["oracle_in_accordance_with_fcra"] == true }
c141 if { c139; c140 }
c142 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c143 if { c141 }
c143 if { c142 }
c144 if { not c143 }
c145 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c146 if { input["subject_holds_consumer_of_that_unit"] == true }
c147 if { c145; c146 }
c148 if { not c147 }
c149 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c150 if { input["purpose_is_compliance_with_investigation"] == true }
c151 if { input["purpose_is_compliance_with_summons"] == true }
c152 if { input["history_message_responds_to_request_from_recipient"] == true }
c153 if { input["recipient_active_judicial_process"] == true }
c154 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c155 if { c153 }
c155 if { c154 }
c156 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c157 if { c152; c155; c156 }
c158 if { c149 }
c158 if { c150 }
c158 if { c151 }
c158 if { c157 }
c159 if { not c158 }
c160 if { c89; c90; c91; c92; c93; c97; c107; c112; c114; c122; c131; c138; c144; c148; c159 }
rule_1 if { c160 }
