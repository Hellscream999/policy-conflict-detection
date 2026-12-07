package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_health_plan"] == true }
c2 if { input["sender_active_government_public_benefits_program"] == true }
c3 if { input["recipient_active_government_public_benefits_program"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c6 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c7 if { c0; c1; c2; c3; c4; c5; c6 }
c8 if { not c7 }
c9 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_health_plan"] == true }
c13 if { input["sender_active_government_public_benefits_program"] == true }
c14 if { input["recipient_active_government_public_benefits_program"] == true }
c15 if { input["data_is_phi"] == true }
c16 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c17 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c18 if { c11; c12; c13; c14; c15; c16; c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_financial_institution"] == true }
c21 if { input["recipient_active_affiliate_of_sender"] == false }
c22 if { input["subject_holds_consumer_of_sender"] == true }
c23 if { input["data_is_npi"] == true }
c24 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c25 if { input["history_consumer_opted_out_since_notice"] == false }
c26 if { c24; c25 }
c27 if { not c26 }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["purpose_is_perform_services_for_sender"] == true }
c33 if { input["history_notice_of_potential_disclosure"] == "none" }
c34 if { not c33 }
c35 if { input["oracle_confidentiality_agreement_exists"] == true }
c36 if { c28; c29; c30; c31; c32; c34; c35 }
c37 if { not c36 }
c38 if { input["purpose_is_process_consumer_authorized_service"] == true }
c39 if { input["purpose_is_maintain_consumer_account"] == true }
c40 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c41 if { c38 }
c41 if { c39 }
c41 if { c40 }
c42 if { not c41 }
c43 if { input["history_consumer_consent_for_disclosure_received"] == true }
c44 if { not c43 }
c45 if { input["purpose_is_protect_records_security"] == true }
c46 if { input["purpose_is_fraud_prevention"] == true }
c47 if { input["purpose_is_required_risk_control"] == true }
c48 if { input["purpose_is_resolve_customer_dispute"] == true }
c49 if { input["recipient_active_beneficial_interest_holder"] == true }
c50 if { input["recipient_active_financial_representative_of_subject"] == true }
c51 if { c45 }
c51 if { c46 }
c51 if { c47 }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c54 if { input["recipient_active_guaranty_agency"] == true }
c55 if { input["recipient_active_rating_agency_of_sender"] == true }
c56 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c57 if { input["recipient_active_attorney_of_sender"] == true }
c58 if { input["recipient_active_accountant_of_sender"] == true }
c59 if { input["recipient_active_auditor_of_sender"] == true }
c60 if { c53 }
c60 if { c54 }
c60 if { c55 }
c60 if { c56 }
c60 if { c57 }
c60 if { c58 }
c60 if { c59 }
c61 if { not c60 }
c62 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c63 if { input["oracle_in_accordance_with_rfpa"] == true }
c64 if { input["recipient_active_law_enforcement_agency"] == true }
c65 if { input["recipient_active_self_regulatory_org"] == true }
c66 if { input["purpose_is_public_safety_investigation"] == true }
c67 if { c64 }
c67 if { c65 }
c67 if { c66 }
c68 if { c62; c63; c67 }
c69 if { not c68 }
c70 if { input["recipient_active_consumer_reporting_agency"] == true }
c71 if { input["oracle_in_accordance_with_fcra"] == true }
c72 if { c70; c71 }
c73 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { not c74 }
c76 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c77 if { input["subject_holds_consumer_of_that_unit"] == true }
c78 if { c76; c77 }
c79 if { not c78 }
c80 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c81 if { input["purpose_is_compliance_with_investigation"] == true }
c82 if { input["purpose_is_compliance_with_summons"] == true }
c83 if { input["history_message_responds_to_request_from_recipient"] == true }
c84 if { input["recipient_active_judicial_process"] == true }
c85 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c86 if { c84 }
c86 if { c85 }
c87 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c88 if { c83; c86; c87 }
c89 if { c80 }
c89 if { c81 }
c89 if { c82 }
c89 if { c88 }
c90 if { not c89 }
c91 if { c19; c20; c21; c22; c23; c27; c37; c42; c44; c52; c61; c69; c75; c79; c90 }
c92 if { not c91 }
c93 if { c18; c92 }
rule_0 if { c93 }
c94 if { input["action_id"] == "send-info" }
c95 if { input["sender_active_financial_institution"] == true }
c96 if { input["recipient_active_affiliate_of_sender"] == false }
c97 if { input["subject_holds_consumer_of_sender"] == true }
c98 if { input["data_is_npi"] == true }
c99 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c100 if { input["history_consumer_opted_out_since_notice"] == false }
c101 if { c99; c100 }
c102 if { not c101 }
c103 if { input["sender_active_financial_institution"] == true }
c104 if { input["recipient_active_affiliate_of_sender"] == false }
c105 if { input["subject_holds_consumer_of_sender"] == true }
c106 if { input["data_is_npi"] == true }
c107 if { input["purpose_is_perform_services_for_sender"] == true }
c108 if { input["history_notice_of_potential_disclosure"] == "none" }
c109 if { not c108 }
c110 if { input["oracle_confidentiality_agreement_exists"] == true }
c111 if { c103; c104; c105; c106; c107; c109; c110 }
c112 if { not c111 }
c113 if { input["purpose_is_process_consumer_authorized_service"] == true }
c114 if { input["purpose_is_maintain_consumer_account"] == true }
c115 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c116 if { c113 }
c116 if { c114 }
c116 if { c115 }
c117 if { not c116 }
c118 if { input["history_consumer_consent_for_disclosure_received"] == true }
c119 if { not c118 }
c120 if { input["purpose_is_protect_records_security"] == true }
c121 if { input["purpose_is_fraud_prevention"] == true }
c122 if { input["purpose_is_required_risk_control"] == true }
c123 if { input["purpose_is_resolve_customer_dispute"] == true }
c124 if { input["recipient_active_beneficial_interest_holder"] == true }
c125 if { input["recipient_active_financial_representative_of_subject"] == true }
c126 if { c120 }
c126 if { c121 }
c126 if { c122 }
c126 if { c123 }
c126 if { c124 }
c126 if { c125 }
c127 if { not c126 }
c128 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c129 if { input["recipient_active_guaranty_agency"] == true }
c130 if { input["recipient_active_rating_agency_of_sender"] == true }
c131 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c132 if { input["recipient_active_attorney_of_sender"] == true }
c133 if { input["recipient_active_accountant_of_sender"] == true }
c134 if { input["recipient_active_auditor_of_sender"] == true }
c135 if { c128 }
c135 if { c129 }
c135 if { c130 }
c135 if { c131 }
c135 if { c132 }
c135 if { c133 }
c135 if { c134 }
c136 if { not c135 }
c137 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c138 if { input["oracle_in_accordance_with_rfpa"] == true }
c139 if { input["recipient_active_law_enforcement_agency"] == true }
c140 if { input["recipient_active_self_regulatory_org"] == true }
c141 if { input["purpose_is_public_safety_investigation"] == true }
c142 if { c139 }
c142 if { c140 }
c142 if { c141 }
c143 if { c137; c138; c142 }
c144 if { not c143 }
c145 if { input["recipient_active_consumer_reporting_agency"] == true }
c146 if { input["oracle_in_accordance_with_fcra"] == true }
c147 if { c145; c146 }
c148 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c149 if { c147 }
c149 if { c148 }
c150 if { not c149 }
c151 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c152 if { input["subject_holds_consumer_of_that_unit"] == true }
c153 if { c151; c152 }
c154 if { not c153 }
c155 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c156 if { input["purpose_is_compliance_with_investigation"] == true }
c157 if { input["purpose_is_compliance_with_summons"] == true }
c158 if { input["history_message_responds_to_request_from_recipient"] == true }
c159 if { input["recipient_active_judicial_process"] == true }
c160 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c161 if { c159 }
c161 if { c160 }
c162 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c163 if { c158; c161; c162 }
c164 if { c155 }
c164 if { c156 }
c164 if { c157 }
c164 if { c163 }
c165 if { not c164 }
c166 if { c94; c95; c96; c97; c98; c102; c112; c117; c119; c127; c136; c144; c150; c154; c165 }
rule_1 if { c166 }
