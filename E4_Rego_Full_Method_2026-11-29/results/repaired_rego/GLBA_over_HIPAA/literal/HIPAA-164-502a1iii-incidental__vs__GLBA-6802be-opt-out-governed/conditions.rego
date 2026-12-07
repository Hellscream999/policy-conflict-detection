package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c3 if { c1; c2 }
c4 if { input["action_id"] == "send-info" }
c5 if { input["sender_active_financial_institution"] == true }
c6 if { input["recipient_active_affiliate_of_sender"] == false }
c7 if { input["subject_holds_consumer_of_sender"] == true }
c8 if { input["data_is_npi"] == true }
c9 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c10 if { input["history_consumer_opted_out_since_notice"] == false }
c11 if { c9; c10 }
c12 if { not c11 }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_npi"] == true }
c17 if { input["purpose_is_perform_services_for_sender"] == true }
c18 if { input["history_notice_of_potential_disclosure"] == "none" }
c19 if { not c18 }
c20 if { input["oracle_confidentiality_agreement_exists"] == true }
c21 if { c13; c14; c15; c16; c17; c19; c20 }
c22 if { not c21 }
c23 if { input["purpose_is_process_consumer_authorized_service"] == true }
c24 if { input["purpose_is_maintain_consumer_account"] == true }
c25 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c26 if { c23 }
c26 if { c24 }
c26 if { c25 }
c27 if { not c26 }
c28 if { input["history_consumer_consent_for_disclosure_received"] == true }
c29 if { not c28 }
c30 if { input["purpose_is_protect_records_security"] == true }
c31 if { input["purpose_is_fraud_prevention"] == true }
c32 if { input["purpose_is_required_risk_control"] == true }
c33 if { input["purpose_is_resolve_customer_dispute"] == true }
c34 if { input["recipient_active_beneficial_interest_holder"] == true }
c35 if { input["recipient_active_financial_representative_of_subject"] == true }
c36 if { c30 }
c36 if { c31 }
c36 if { c32 }
c36 if { c33 }
c36 if { c34 }
c36 if { c35 }
c37 if { not c36 }
c38 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c39 if { input["recipient_active_guaranty_agency"] == true }
c40 if { input["recipient_active_rating_agency_of_sender"] == true }
c41 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c42 if { input["recipient_active_attorney_of_sender"] == true }
c43 if { input["recipient_active_accountant_of_sender"] == true }
c44 if { input["recipient_active_auditor_of_sender"] == true }
c45 if { c38 }
c45 if { c39 }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c48 if { input["oracle_in_accordance_with_rfpa"] == true }
c49 if { input["recipient_active_law_enforcement_agency"] == true }
c50 if { input["recipient_active_self_regulatory_org"] == true }
c51 if { input["purpose_is_public_safety_investigation"] == true }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["recipient_active_consumer_reporting_agency"] == true }
c55 if { input["oracle_in_accordance_with_fcra"] == true }
c56 if { c54; c55 }
c57 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c61 if { input["subject_holds_consumer_of_that_unit"] == true }
c62 if { c60; c61 }
c63 if { not c62 }
c64 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c65 if { input["purpose_is_compliance_with_investigation"] == true }
c66 if { input["purpose_is_compliance_with_summons"] == true }
c67 if { input["history_message_responds_to_request_from_recipient"] == true }
c68 if { input["recipient_active_judicial_process"] == true }
c69 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c70 if { c68 }
c70 if { c69 }
c71 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c72 if { c67; c70; c71 }
c73 if { c64 }
c73 if { c65 }
c73 if { c66 }
c73 if { c72 }
c74 if { not c73 }
c75 if { c4; c5; c6; c7; c8; c12; c22; c27; c29; c37; c46; c53; c59; c63; c74 }
c76 if { not c75 }
c77 if { c3; c76 }
rule_0 if { c77 }
c78 if { input["action_id"] == "send-info" }
c79 if { input["sender_active_financial_institution"] == true }
c80 if { input["recipient_active_affiliate_of_sender"] == false }
c81 if { input["subject_holds_consumer_of_sender"] == true }
c82 if { input["data_is_npi"] == true }
c83 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c84 if { input["history_consumer_opted_out_since_notice"] == false }
c85 if { c83; c84 }
c86 if { not c85 }
c87 if { input["sender_active_financial_institution"] == true }
c88 if { input["recipient_active_affiliate_of_sender"] == false }
c89 if { input["subject_holds_consumer_of_sender"] == true }
c90 if { input["data_is_npi"] == true }
c91 if { input["purpose_is_perform_services_for_sender"] == true }
c92 if { input["history_notice_of_potential_disclosure"] == "none" }
c93 if { not c92 }
c94 if { input["oracle_confidentiality_agreement_exists"] == true }
c95 if { c87; c88; c89; c90; c91; c93; c94 }
c96 if { not c95 }
c97 if { input["purpose_is_process_consumer_authorized_service"] == true }
c98 if { input["purpose_is_maintain_consumer_account"] == true }
c99 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c100 if { c97 }
c100 if { c98 }
c100 if { c99 }
c101 if { not c100 }
c102 if { input["history_consumer_consent_for_disclosure_received"] == true }
c103 if { not c102 }
c104 if { input["purpose_is_protect_records_security"] == true }
c105 if { input["purpose_is_fraud_prevention"] == true }
c106 if { input["purpose_is_required_risk_control"] == true }
c107 if { input["purpose_is_resolve_customer_dispute"] == true }
c108 if { input["recipient_active_beneficial_interest_holder"] == true }
c109 if { input["recipient_active_financial_representative_of_subject"] == true }
c110 if { c104 }
c110 if { c105 }
c110 if { c106 }
c110 if { c107 }
c110 if { c108 }
c110 if { c109 }
c111 if { not c110 }
c112 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c113 if { input["recipient_active_guaranty_agency"] == true }
c114 if { input["recipient_active_rating_agency_of_sender"] == true }
c115 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c116 if { input["recipient_active_attorney_of_sender"] == true }
c117 if { input["recipient_active_accountant_of_sender"] == true }
c118 if { input["recipient_active_auditor_of_sender"] == true }
c119 if { c112 }
c119 if { c113 }
c119 if { c114 }
c119 if { c115 }
c119 if { c116 }
c119 if { c117 }
c119 if { c118 }
c120 if { not c119 }
c121 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c122 if { input["oracle_in_accordance_with_rfpa"] == true }
c123 if { input["recipient_active_law_enforcement_agency"] == true }
c124 if { input["recipient_active_self_regulatory_org"] == true }
c125 if { input["purpose_is_public_safety_investigation"] == true }
c126 if { c121 }
c126 if { c122 }
c126 if { c123 }
c126 if { c124 }
c126 if { c125 }
c127 if { not c126 }
c128 if { input["recipient_active_consumer_reporting_agency"] == true }
c129 if { input["oracle_in_accordance_with_fcra"] == true }
c130 if { c128; c129 }
c131 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c132 if { c130 }
c132 if { c131 }
c133 if { not c132 }
c134 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c135 if { input["subject_holds_consumer_of_that_unit"] == true }
c136 if { c134; c135 }
c137 if { not c136 }
c138 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c139 if { input["purpose_is_compliance_with_investigation"] == true }
c140 if { input["purpose_is_compliance_with_summons"] == true }
c141 if { input["history_message_responds_to_request_from_recipient"] == true }
c142 if { input["recipient_active_judicial_process"] == true }
c143 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c144 if { c142 }
c144 if { c143 }
c145 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c146 if { c141; c144; c145 }
c147 if { c138 }
c147 if { c139 }
c147 if { c140 }
c147 if { c146 }
c148 if { not c147 }
c149 if { c78; c79; c80; c81; c82; c86; c96; c101; c103; c111; c120; c127; c133; c137; c148 }
rule_1 if { c149 }
