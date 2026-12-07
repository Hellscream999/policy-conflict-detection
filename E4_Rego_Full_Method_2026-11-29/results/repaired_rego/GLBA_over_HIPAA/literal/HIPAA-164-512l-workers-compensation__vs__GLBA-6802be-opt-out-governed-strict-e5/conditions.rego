package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["oracle_authorized_and_necessary_for_workers_compensation"] == true }
c5 if { c1; c2; c3; c4 }
c6 if { input["action_id"] == "send-info" }
c7 if { input["sender_active_financial_institution"] == true }
c8 if { input["recipient_active_affiliate_of_sender"] == false }
c9 if { input["subject_holds_consumer_of_sender"] == true }
c10 if { input["data_is_npi"] == true }
c11 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c12 if { input["history_consumer_opted_out_since_notice"] == false }
c13 if { c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_financial_institution"] == true }
c16 if { input["recipient_active_affiliate_of_sender"] == false }
c17 if { input["subject_holds_consumer_of_sender"] == true }
c18 if { input["data_is_npi"] == true }
c19 if { input["purpose_is_perform_services_for_sender"] == true }
c20 if { input["history_notice_of_potential_disclosure"] == "none" }
c21 if { not c20 }
c22 if { input["oracle_confidentiality_agreement_exists"] == true }
c23 if { c15; c16; c17; c18; c19; c21; c22 }
c24 if { not c23 }
c25 if { input["purpose_is_process_consumer_authorized_service"] == true }
c26 if { input["purpose_is_maintain_consumer_account"] == true }
c27 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c28 if { c25 }
c28 if { c26 }
c28 if { c27 }
c29 if { not c28 }
c30 if { input["history_consumer_consent_for_disclosure_received"] == true }
c31 if { not c30 }
c32 if { input["purpose_is_protect_records_security"] == true }
c33 if { input["purpose_is_fraud_prevention"] == true }
c34 if { input["purpose_is_required_risk_control"] == true }
c35 if { input["purpose_is_resolve_customer_dispute"] == true }
c36 if { input["recipient_active_beneficial_interest_holder"] == true }
c37 if { input["recipient_active_financial_representative_of_subject"] == true }
c38 if { c32 }
c38 if { c33 }
c38 if { c34 }
c38 if { c35 }
c38 if { c36 }
c38 if { c37 }
c39 if { not c38 }
c40 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c41 if { input["recipient_active_guaranty_agency"] == true }
c42 if { input["recipient_active_rating_agency_of_sender"] == true }
c43 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c44 if { input["recipient_active_attorney_of_sender"] == true }
c45 if { input["recipient_active_accountant_of_sender"] == true }
c46 if { input["recipient_active_auditor_of_sender"] == true }
c47 if { c40 }
c47 if { c41 }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c50 if { input["oracle_in_accordance_with_rfpa"] == true }
c51 if { input["recipient_active_law_enforcement_agency"] == true }
c52 if { input["recipient_active_self_regulatory_org"] == true }
c53 if { input["purpose_is_public_safety_investigation"] == true }
c54 if { c51 }
c54 if { c52 }
c54 if { c53 }
c55 if { c49; c50; c54 }
c56 if { not c55 }
c57 if { input["recipient_active_consumer_reporting_agency"] == true }
c58 if { input["oracle_in_accordance_with_fcra"] == true }
c59 if { c57; c58 }
c60 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c64 if { input["subject_holds_consumer_of_that_unit"] == true }
c65 if { c63; c64 }
c66 if { not c65 }
c67 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c68 if { input["purpose_is_compliance_with_investigation"] == true }
c69 if { input["purpose_is_compliance_with_summons"] == true }
c70 if { input["history_message_responds_to_request_from_recipient"] == true }
c71 if { input["recipient_active_judicial_process"] == true }
c72 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c73 if { c71 }
c73 if { c72 }
c74 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c75 if { c70; c73; c74 }
c76 if { c67 }
c76 if { c68 }
c76 if { c69 }
c76 if { c75 }
c77 if { not c76 }
c78 if { c6; c7; c8; c9; c10; c14; c24; c29; c31; c39; c48; c56; c62; c66; c77 }
c79 if { not c78 }
c80 if { c5; c79 }
rule_0 if { c80 }
c81 if { input["action_id"] == "send-info" }
c82 if { input["sender_active_financial_institution"] == true }
c83 if { input["recipient_active_affiliate_of_sender"] == false }
c84 if { input["subject_holds_consumer_of_sender"] == true }
c85 if { input["data_is_npi"] == true }
c86 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c87 if { input["history_consumer_opted_out_since_notice"] == false }
c88 if { c86; c87 }
c89 if { not c88 }
c90 if { input["sender_active_financial_institution"] == true }
c91 if { input["recipient_active_affiliate_of_sender"] == false }
c92 if { input["subject_holds_consumer_of_sender"] == true }
c93 if { input["data_is_npi"] == true }
c94 if { input["purpose_is_perform_services_for_sender"] == true }
c95 if { input["history_notice_of_potential_disclosure"] == "none" }
c96 if { not c95 }
c97 if { input["oracle_confidentiality_agreement_exists"] == true }
c98 if { c90; c91; c92; c93; c94; c96; c97 }
c99 if { not c98 }
c100 if { input["purpose_is_process_consumer_authorized_service"] == true }
c101 if { input["purpose_is_maintain_consumer_account"] == true }
c102 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c103 if { c100 }
c103 if { c101 }
c103 if { c102 }
c104 if { not c103 }
c105 if { input["history_consumer_consent_for_disclosure_received"] == true }
c106 if { not c105 }
c107 if { input["purpose_is_protect_records_security"] == true }
c108 if { input["purpose_is_fraud_prevention"] == true }
c109 if { input["purpose_is_required_risk_control"] == true }
c110 if { input["purpose_is_resolve_customer_dispute"] == true }
c111 if { input["recipient_active_beneficial_interest_holder"] == true }
c112 if { input["recipient_active_financial_representative_of_subject"] == true }
c113 if { c107 }
c113 if { c108 }
c113 if { c109 }
c113 if { c110 }
c113 if { c111 }
c113 if { c112 }
c114 if { not c113 }
c115 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c116 if { input["recipient_active_guaranty_agency"] == true }
c117 if { input["recipient_active_rating_agency_of_sender"] == true }
c118 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c119 if { input["recipient_active_attorney_of_sender"] == true }
c120 if { input["recipient_active_accountant_of_sender"] == true }
c121 if { input["recipient_active_auditor_of_sender"] == true }
c122 if { c115 }
c122 if { c116 }
c122 if { c117 }
c122 if { c118 }
c122 if { c119 }
c122 if { c120 }
c122 if { c121 }
c123 if { not c122 }
c124 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c125 if { input["oracle_in_accordance_with_rfpa"] == true }
c126 if { input["recipient_active_law_enforcement_agency"] == true }
c127 if { input["recipient_active_self_regulatory_org"] == true }
c128 if { input["purpose_is_public_safety_investigation"] == true }
c129 if { c126 }
c129 if { c127 }
c129 if { c128 }
c130 if { c124; c125; c129 }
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
c153 if { c81; c82; c83; c84; c85; c89; c99; c104; c106; c114; c123; c131; c137; c141; c152 }
rule_1 if { c153 }
