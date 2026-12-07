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
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { c47; c48; c52 }
c54 if { not c53 }
c55 if { input["recipient_active_consumer_reporting_agency"] == true }
c56 if { input["oracle_in_accordance_with_fcra"] == true }
c57 if { c55; c56 }
c58 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c62 if { input["subject_holds_consumer_of_that_unit"] == true }
c63 if { c61; c62 }
c64 if { not c63 }
c65 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c66 if { input["purpose_is_compliance_with_investigation"] == true }
c67 if { input["purpose_is_compliance_with_summons"] == true }
c68 if { input["history_message_responds_to_request_from_recipient"] == true }
c69 if { input["recipient_active_judicial_process"] == true }
c70 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c71 if { c69 }
c71 if { c70 }
c72 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c73 if { c68; c71; c72 }
c74 if { c65 }
c74 if { c66 }
c74 if { c67 }
c74 if { c73 }
c75 if { not c74 }
c76 if { c4; c5; c6; c7; c8; c12; c22; c27; c29; c37; c46; c54; c60; c64; c75 }
c77 if { not c76 }
c78 if { c3; c77 }
rule_0 if { c78 }
c79 if { input["action_id"] == "send-info" }
c80 if { input["sender_active_financial_institution"] == true }
c81 if { input["recipient_active_affiliate_of_sender"] == false }
c82 if { input["subject_holds_consumer_of_sender"] == true }
c83 if { input["data_is_npi"] == true }
c84 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c85 if { input["history_consumer_opted_out_since_notice"] == false }
c86 if { c84; c85 }
c87 if { not c86 }
c88 if { input["sender_active_financial_institution"] == true }
c89 if { input["recipient_active_affiliate_of_sender"] == false }
c90 if { input["subject_holds_consumer_of_sender"] == true }
c91 if { input["data_is_npi"] == true }
c92 if { input["purpose_is_perform_services_for_sender"] == true }
c93 if { input["history_notice_of_potential_disclosure"] == "none" }
c94 if { not c93 }
c95 if { input["oracle_confidentiality_agreement_exists"] == true }
c96 if { c88; c89; c90; c91; c92; c94; c95 }
c97 if { not c96 }
c98 if { input["purpose_is_process_consumer_authorized_service"] == true }
c99 if { input["purpose_is_maintain_consumer_account"] == true }
c100 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c101 if { c98 }
c101 if { c99 }
c101 if { c100 }
c102 if { not c101 }
c103 if { input["history_consumer_consent_for_disclosure_received"] == true }
c104 if { not c103 }
c105 if { input["purpose_is_protect_records_security"] == true }
c106 if { input["purpose_is_fraud_prevention"] == true }
c107 if { input["purpose_is_required_risk_control"] == true }
c108 if { input["purpose_is_resolve_customer_dispute"] == true }
c109 if { input["recipient_active_beneficial_interest_holder"] == true }
c110 if { input["recipient_active_financial_representative_of_subject"] == true }
c111 if { c105 }
c111 if { c106 }
c111 if { c107 }
c111 if { c108 }
c111 if { c109 }
c111 if { c110 }
c112 if { not c111 }
c113 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c114 if { input["recipient_active_guaranty_agency"] == true }
c115 if { input["recipient_active_rating_agency_of_sender"] == true }
c116 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c117 if { input["recipient_active_attorney_of_sender"] == true }
c118 if { input["recipient_active_accountant_of_sender"] == true }
c119 if { input["recipient_active_auditor_of_sender"] == true }
c120 if { c113 }
c120 if { c114 }
c120 if { c115 }
c120 if { c116 }
c120 if { c117 }
c120 if { c118 }
c120 if { c119 }
c121 if { not c120 }
c122 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c123 if { input["oracle_in_accordance_with_rfpa"] == true }
c124 if { input["recipient_active_law_enforcement_agency"] == true }
c125 if { input["recipient_active_self_regulatory_org"] == true }
c126 if { input["purpose_is_public_safety_investigation"] == true }
c127 if { c124 }
c127 if { c125 }
c127 if { c126 }
c128 if { c122; c123; c127 }
c129 if { not c128 }
c130 if { input["recipient_active_consumer_reporting_agency"] == true }
c131 if { input["oracle_in_accordance_with_fcra"] == true }
c132 if { c130; c131 }
c133 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c134 if { c132 }
c134 if { c133 }
c135 if { not c134 }
c136 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c137 if { input["subject_holds_consumer_of_that_unit"] == true }
c138 if { c136; c137 }
c139 if { not c138 }
c140 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c141 if { input["purpose_is_compliance_with_investigation"] == true }
c142 if { input["purpose_is_compliance_with_summons"] == true }
c143 if { input["history_message_responds_to_request_from_recipient"] == true }
c144 if { input["recipient_active_judicial_process"] == true }
c145 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c146 if { c144 }
c146 if { c145 }
c147 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c148 if { c143; c146; c147 }
c149 if { c140 }
c149 if { c141 }
c149 if { c142 }
c149 if { c148 }
c150 if { not c149 }
c151 if { c79; c80; c81; c82; c83; c87; c97; c102; c104; c112; c121; c129; c135; c139; c150 }
rule_1 if { c151 }
