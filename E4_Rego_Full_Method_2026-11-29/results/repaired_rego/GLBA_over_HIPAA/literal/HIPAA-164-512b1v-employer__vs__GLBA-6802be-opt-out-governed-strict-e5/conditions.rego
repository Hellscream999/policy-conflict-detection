package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_provider"] == true }
c3 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c4 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c5 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c6 if { c3 }
c6 if { c4 }
c6 if { c5 }
c7 if { input["recipient_active_employer"] == true }
c8 if { input["subject_holds_workforce_member_of_recipient"] == true }
c9 if { input["data_is_workplace_injury_findings"] == true }
c10 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c11 if { c9; c10 }
c12 if { input["data_is_medical_surveillance_findings"] == true }
c13 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c14 if { c12; c13 }
c15 if { c11 }
c15 if { c14 }
c16 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c17 if { c1; c2; c6; c7; c8; c15; c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_financial_institution"] == true }
c20 if { input["recipient_active_affiliate_of_sender"] == false }
c21 if { input["subject_holds_consumer_of_sender"] == true }
c22 if { input["data_is_npi"] == true }
c23 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c24 if { input["history_consumer_opted_out_since_notice"] == false }
c25 if { c23; c24 }
c26 if { not c25 }
c27 if { input["sender_active_financial_institution"] == true }
c28 if { input["recipient_active_affiliate_of_sender"] == false }
c29 if { input["subject_holds_consumer_of_sender"] == true }
c30 if { input["data_is_npi"] == true }
c31 if { input["purpose_is_perform_services_for_sender"] == true }
c32 if { input["history_notice_of_potential_disclosure"] == "none" }
c33 if { not c32 }
c34 if { input["oracle_confidentiality_agreement_exists"] == true }
c35 if { c27; c28; c29; c30; c31; c33; c34 }
c36 if { not c35 }
c37 if { input["purpose_is_process_consumer_authorized_service"] == true }
c38 if { input["purpose_is_maintain_consumer_account"] == true }
c39 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["history_consumer_consent_for_disclosure_received"] == true }
c43 if { not c42 }
c44 if { input["purpose_is_protect_records_security"] == true }
c45 if { input["purpose_is_fraud_prevention"] == true }
c46 if { input["purpose_is_required_risk_control"] == true }
c47 if { input["purpose_is_resolve_customer_dispute"] == true }
c48 if { input["recipient_active_beneficial_interest_holder"] == true }
c49 if { input["recipient_active_financial_representative_of_subject"] == true }
c50 if { c44 }
c50 if { c45 }
c50 if { c46 }
c50 if { c47 }
c50 if { c48 }
c50 if { c49 }
c51 if { not c50 }
c52 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c53 if { input["recipient_active_guaranty_agency"] == true }
c54 if { input["recipient_active_rating_agency_of_sender"] == true }
c55 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c56 if { input["recipient_active_attorney_of_sender"] == true }
c57 if { input["recipient_active_accountant_of_sender"] == true }
c58 if { input["recipient_active_auditor_of_sender"] == true }
c59 if { c52 }
c59 if { c53 }
c59 if { c54 }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c62 if { input["oracle_in_accordance_with_rfpa"] == true }
c63 if { input["recipient_active_law_enforcement_agency"] == true }
c64 if { input["recipient_active_self_regulatory_org"] == true }
c65 if { input["purpose_is_public_safety_investigation"] == true }
c66 if { c63 }
c66 if { c64 }
c66 if { c65 }
c67 if { c61; c62; c66 }
c68 if { not c67 }
c69 if { input["recipient_active_consumer_reporting_agency"] == true }
c70 if { input["oracle_in_accordance_with_fcra"] == true }
c71 if { c69; c70 }
c72 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c73 if { c71 }
c73 if { c72 }
c74 if { not c73 }
c75 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c76 if { input["subject_holds_consumer_of_that_unit"] == true }
c77 if { c75; c76 }
c78 if { not c77 }
c79 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c80 if { input["purpose_is_compliance_with_investigation"] == true }
c81 if { input["purpose_is_compliance_with_summons"] == true }
c82 if { input["history_message_responds_to_request_from_recipient"] == true }
c83 if { input["recipient_active_judicial_process"] == true }
c84 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c85 if { c83 }
c85 if { c84 }
c86 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c87 if { c82; c85; c86 }
c88 if { c79 }
c88 if { c80 }
c88 if { c81 }
c88 if { c87 }
c89 if { not c88 }
c90 if { c18; c19; c20; c21; c22; c26; c36; c41; c43; c51; c60; c68; c74; c78; c89 }
c91 if { not c90 }
c92 if { c17; c91 }
rule_0 if { c92 }
c93 if { input["action_id"] == "send-info" }
c94 if { input["sender_active_financial_institution"] == true }
c95 if { input["recipient_active_affiliate_of_sender"] == false }
c96 if { input["subject_holds_consumer_of_sender"] == true }
c97 if { input["data_is_npi"] == true }
c98 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c99 if { input["history_consumer_opted_out_since_notice"] == false }
c100 if { c98; c99 }
c101 if { not c100 }
c102 if { input["sender_active_financial_institution"] == true }
c103 if { input["recipient_active_affiliate_of_sender"] == false }
c104 if { input["subject_holds_consumer_of_sender"] == true }
c105 if { input["data_is_npi"] == true }
c106 if { input["purpose_is_perform_services_for_sender"] == true }
c107 if { input["history_notice_of_potential_disclosure"] == "none" }
c108 if { not c107 }
c109 if { input["oracle_confidentiality_agreement_exists"] == true }
c110 if { c102; c103; c104; c105; c106; c108; c109 }
c111 if { not c110 }
c112 if { input["purpose_is_process_consumer_authorized_service"] == true }
c113 if { input["purpose_is_maintain_consumer_account"] == true }
c114 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c115 if { c112 }
c115 if { c113 }
c115 if { c114 }
c116 if { not c115 }
c117 if { input["history_consumer_consent_for_disclosure_received"] == true }
c118 if { not c117 }
c119 if { input["purpose_is_protect_records_security"] == true }
c120 if { input["purpose_is_fraud_prevention"] == true }
c121 if { input["purpose_is_required_risk_control"] == true }
c122 if { input["purpose_is_resolve_customer_dispute"] == true }
c123 if { input["recipient_active_beneficial_interest_holder"] == true }
c124 if { input["recipient_active_financial_representative_of_subject"] == true }
c125 if { c119 }
c125 if { c120 }
c125 if { c121 }
c125 if { c122 }
c125 if { c123 }
c125 if { c124 }
c126 if { not c125 }
c127 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c128 if { input["recipient_active_guaranty_agency"] == true }
c129 if { input["recipient_active_rating_agency_of_sender"] == true }
c130 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c131 if { input["recipient_active_attorney_of_sender"] == true }
c132 if { input["recipient_active_accountant_of_sender"] == true }
c133 if { input["recipient_active_auditor_of_sender"] == true }
c134 if { c127 }
c134 if { c128 }
c134 if { c129 }
c134 if { c130 }
c134 if { c131 }
c134 if { c132 }
c134 if { c133 }
c135 if { not c134 }
c136 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c137 if { input["oracle_in_accordance_with_rfpa"] == true }
c138 if { input["recipient_active_law_enforcement_agency"] == true }
c139 if { input["recipient_active_self_regulatory_org"] == true }
c140 if { input["purpose_is_public_safety_investigation"] == true }
c141 if { c138 }
c141 if { c139 }
c141 if { c140 }
c142 if { c136; c137; c141 }
c143 if { not c142 }
c144 if { input["recipient_active_consumer_reporting_agency"] == true }
c145 if { input["oracle_in_accordance_with_fcra"] == true }
c146 if { c144; c145 }
c147 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c148 if { c146 }
c148 if { c147 }
c149 if { not c148 }
c150 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c151 if { input["subject_holds_consumer_of_that_unit"] == true }
c152 if { c150; c151 }
c153 if { not c152 }
c154 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c155 if { input["purpose_is_compliance_with_investigation"] == true }
c156 if { input["purpose_is_compliance_with_summons"] == true }
c157 if { input["history_message_responds_to_request_from_recipient"] == true }
c158 if { input["recipient_active_judicial_process"] == true }
c159 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c160 if { c158 }
c160 if { c159 }
c161 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c162 if { c157; c160; c161 }
c163 if { c154 }
c163 if { c155 }
c163 if { c156 }
c163 if { c162 }
c164 if { not c163 }
c165 if { c93; c94; c95; c96; c97; c101; c111; c116; c118; c126; c135; c143; c149; c153; c164 }
rule_1 if { c165 }
