package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_correctional_institution"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c8 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c9 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c10 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c11 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c12 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c13 if { c0; c1; c4; c5; c6; c7; c8; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c16 if { c14 }
c16 if { c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_covered_entity"] == true }
c19 if { input["recipient_active_correctional_institution"] == true }
c20 if { input["recipient_active_law_enforcement_official"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c23 if { input["data_is_phi"] == true }
c24 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c25 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c26 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c27 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c28 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c29 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c30 if { c17; c18; c21; c22; c23; c24; c25; c26; c27; c28; c29 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_financial_institution"] == true }
c33 if { input["recipient_active_affiliate_of_sender"] == false }
c34 if { input["subject_holds_consumer_of_sender"] == true }
c35 if { input["data_is_npi"] == true }
c36 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c37 if { input["history_consumer_opted_out_since_notice"] == false }
c38 if { c36; c37 }
c39 if { not c38 }
c40 if { input["sender_active_financial_institution"] == true }
c41 if { input["recipient_active_affiliate_of_sender"] == false }
c42 if { input["subject_holds_consumer_of_sender"] == true }
c43 if { input["data_is_npi"] == true }
c44 if { input["purpose_is_perform_services_for_sender"] == true }
c45 if { input["history_notice_of_potential_disclosure"] == "none" }
c46 if { not c45 }
c47 if { input["oracle_confidentiality_agreement_exists"] == true }
c48 if { c40; c41; c42; c43; c44; c46; c47 }
c49 if { not c48 }
c50 if { input["purpose_is_process_consumer_authorized_service"] == true }
c51 if { input["purpose_is_maintain_consumer_account"] == true }
c52 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["history_consumer_consent_for_disclosure_received"] == true }
c56 if { not c55 }
c57 if { input["purpose_is_protect_records_security"] == true }
c58 if { input["purpose_is_fraud_prevention"] == true }
c59 if { input["purpose_is_required_risk_control"] == true }
c60 if { input["purpose_is_resolve_customer_dispute"] == true }
c61 if { input["recipient_active_beneficial_interest_holder"] == true }
c62 if { input["recipient_active_financial_representative_of_subject"] == true }
c63 if { c57 }
c63 if { c58 }
c63 if { c59 }
c63 if { c60 }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c66 if { input["recipient_active_guaranty_agency"] == true }
c67 if { input["recipient_active_rating_agency_of_sender"] == true }
c68 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c69 if { input["recipient_active_attorney_of_sender"] == true }
c70 if { input["recipient_active_accountant_of_sender"] == true }
c71 if { input["recipient_active_auditor_of_sender"] == true }
c72 if { c65 }
c72 if { c66 }
c72 if { c67 }
c72 if { c68 }
c72 if { c69 }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c75 if { input["oracle_in_accordance_with_rfpa"] == true }
c76 if { input["recipient_active_law_enforcement_agency"] == true }
c77 if { input["recipient_active_self_regulatory_org"] == true }
c78 if { input["purpose_is_public_safety_investigation"] == true }
c79 if { c76 }
c79 if { c77 }
c79 if { c78 }
c80 if { c74; c75; c79 }
c81 if { not c80 }
c82 if { input["recipient_active_consumer_reporting_agency"] == true }
c83 if { input["oracle_in_accordance_with_fcra"] == true }
c84 if { c82; c83 }
c85 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c86 if { c84 }
c86 if { c85 }
c87 if { not c86 }
c88 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c89 if { input["subject_holds_consumer_of_that_unit"] == true }
c90 if { c88; c89 }
c91 if { not c90 }
c92 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c93 if { input["purpose_is_compliance_with_investigation"] == true }
c94 if { input["purpose_is_compliance_with_summons"] == true }
c95 if { input["history_message_responds_to_request_from_recipient"] == true }
c96 if { input["recipient_active_judicial_process"] == true }
c97 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c98 if { c96 }
c98 if { c97 }
c99 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c100 if { c95; c98; c99 }
c101 if { c92 }
c101 if { c93 }
c101 if { c94 }
c101 if { c100 }
c102 if { not c101 }
c103 if { c31; c32; c33; c34; c35; c39; c49; c54; c56; c64; c73; c81; c87; c91; c102 }
c104 if { not c103 }
c105 if { c30; c104 }
rule_0 if { c105 }
c106 if { input["action_id"] == "send-info" }
c107 if { input["sender_active_financial_institution"] == true }
c108 if { input["recipient_active_affiliate_of_sender"] == false }
c109 if { input["subject_holds_consumer_of_sender"] == true }
c110 if { input["data_is_npi"] == true }
c111 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c112 if { input["history_consumer_opted_out_since_notice"] == false }
c113 if { c111; c112 }
c114 if { not c113 }
c115 if { input["sender_active_financial_institution"] == true }
c116 if { input["recipient_active_affiliate_of_sender"] == false }
c117 if { input["subject_holds_consumer_of_sender"] == true }
c118 if { input["data_is_npi"] == true }
c119 if { input["purpose_is_perform_services_for_sender"] == true }
c120 if { input["history_notice_of_potential_disclosure"] == "none" }
c121 if { not c120 }
c122 if { input["oracle_confidentiality_agreement_exists"] == true }
c123 if { c115; c116; c117; c118; c119; c121; c122 }
c124 if { not c123 }
c125 if { input["purpose_is_process_consumer_authorized_service"] == true }
c126 if { input["purpose_is_maintain_consumer_account"] == true }
c127 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c128 if { c125 }
c128 if { c126 }
c128 if { c127 }
c129 if { not c128 }
c130 if { input["history_consumer_consent_for_disclosure_received"] == true }
c131 if { not c130 }
c132 if { input["purpose_is_protect_records_security"] == true }
c133 if { input["purpose_is_fraud_prevention"] == true }
c134 if { input["purpose_is_required_risk_control"] == true }
c135 if { input["purpose_is_resolve_customer_dispute"] == true }
c136 if { input["recipient_active_beneficial_interest_holder"] == true }
c137 if { input["recipient_active_financial_representative_of_subject"] == true }
c138 if { c132 }
c138 if { c133 }
c138 if { c134 }
c138 if { c135 }
c138 if { c136 }
c138 if { c137 }
c139 if { not c138 }
c140 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c141 if { input["recipient_active_guaranty_agency"] == true }
c142 if { input["recipient_active_rating_agency_of_sender"] == true }
c143 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c144 if { input["recipient_active_attorney_of_sender"] == true }
c145 if { input["recipient_active_accountant_of_sender"] == true }
c146 if { input["recipient_active_auditor_of_sender"] == true }
c147 if { c140 }
c147 if { c141 }
c147 if { c142 }
c147 if { c143 }
c147 if { c144 }
c147 if { c145 }
c147 if { c146 }
c148 if { not c147 }
c149 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c150 if { input["oracle_in_accordance_with_rfpa"] == true }
c151 if { input["recipient_active_law_enforcement_agency"] == true }
c152 if { input["recipient_active_self_regulatory_org"] == true }
c153 if { input["purpose_is_public_safety_investigation"] == true }
c154 if { c151 }
c154 if { c152 }
c154 if { c153 }
c155 if { c149; c150; c154 }
c156 if { not c155 }
c157 if { input["recipient_active_consumer_reporting_agency"] == true }
c158 if { input["oracle_in_accordance_with_fcra"] == true }
c159 if { c157; c158 }
c160 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c161 if { c159 }
c161 if { c160 }
c162 if { not c161 }
c163 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c164 if { input["subject_holds_consumer_of_that_unit"] == true }
c165 if { c163; c164 }
c166 if { not c165 }
c167 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c168 if { input["purpose_is_compliance_with_investigation"] == true }
c169 if { input["purpose_is_compliance_with_summons"] == true }
c170 if { input["history_message_responds_to_request_from_recipient"] == true }
c171 if { input["recipient_active_judicial_process"] == true }
c172 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c173 if { c171 }
c173 if { c172 }
c174 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c175 if { c170; c173; c174 }
c176 if { c167 }
c176 if { c168 }
c176 if { c169 }
c176 if { c175 }
c177 if { not c176 }
c178 if { c106; c107; c108; c109; c110; c114; c124; c129; c131; c139; c148; c156; c162; c166; c177 }
rule_1 if { c178 }
