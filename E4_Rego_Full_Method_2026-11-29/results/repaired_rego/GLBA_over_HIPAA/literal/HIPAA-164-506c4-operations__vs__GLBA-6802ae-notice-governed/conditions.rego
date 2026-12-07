package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c6 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c7 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c8 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c9 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { c1; c2; c3; c4; c5; c6; c10 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_npi"] == true }
c17 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c18 if { not c17 }
c19 if { input["purpose_is_process_consumer_authorized_service"] == true }
c20 if { input["purpose_is_maintain_consumer_account"] == true }
c21 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c22 if { c19 }
c22 if { c20 }
c22 if { c21 }
c23 if { not c22 }
c24 if { input["history_consumer_consent_for_disclosure_received"] == true }
c25 if { not c24 }
c26 if { input["purpose_is_protect_records_security"] == true }
c27 if { input["purpose_is_fraud_prevention"] == true }
c28 if { input["purpose_is_required_risk_control"] == true }
c29 if { input["purpose_is_resolve_customer_dispute"] == true }
c30 if { input["recipient_active_beneficial_interest_holder"] == true }
c31 if { input["recipient_active_financial_representative_of_subject"] == true }
c32 if { c26 }
c32 if { c27 }
c32 if { c28 }
c32 if { c29 }
c32 if { c30 }
c32 if { c31 }
c33 if { not c32 }
c34 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c35 if { input["recipient_active_guaranty_agency"] == true }
c36 if { input["recipient_active_rating_agency_of_sender"] == true }
c37 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c38 if { input["recipient_active_attorney_of_sender"] == true }
c39 if { input["recipient_active_accountant_of_sender"] == true }
c40 if { input["recipient_active_auditor_of_sender"] == true }
c41 if { c34 }
c41 if { c35 }
c41 if { c36 }
c41 if { c37 }
c41 if { c38 }
c41 if { c39 }
c41 if { c40 }
c42 if { not c41 }
c43 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c44 if { input["oracle_in_accordance_with_rfpa"] == true }
c45 if { input["recipient_active_law_enforcement_agency"] == true }
c46 if { input["recipient_active_self_regulatory_org"] == true }
c47 if { input["purpose_is_public_safety_investigation"] == true }
c48 if { c43 }
c48 if { c44 }
c48 if { c45 }
c48 if { c46 }
c48 if { c47 }
c49 if { not c48 }
c50 if { input["recipient_active_consumer_reporting_agency"] == true }
c51 if { input["oracle_in_accordance_with_fcra"] == true }
c52 if { c50; c51 }
c53 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c54 if { c52 }
c54 if { c53 }
c55 if { not c54 }
c56 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c57 if { input["subject_holds_consumer_of_that_unit"] == true }
c58 if { c56; c57 }
c59 if { not c58 }
c60 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c61 if { input["purpose_is_compliance_with_investigation"] == true }
c62 if { input["purpose_is_compliance_with_summons"] == true }
c63 if { input["history_message_responds_to_request_from_recipient"] == true }
c64 if { input["recipient_active_judicial_process"] == true }
c65 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c66 if { c64 }
c66 if { c65 }
c67 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c68 if { c63; c66; c67 }
c69 if { c60 }
c69 if { c61 }
c69 if { c62 }
c69 if { c68 }
c70 if { not c69 }
c71 if { c12; c13; c14; c15; c16; c18; c23; c25; c33; c42; c49; c55; c59; c70 }
c72 if { not c71 }
c73 if { c11; c72 }
rule_0 if { c73 }
c74 if { input["action_id"] == "send-info" }
c75 if { input["sender_active_financial_institution"] == true }
c76 if { input["recipient_active_affiliate_of_sender"] == false }
c77 if { input["subject_holds_consumer_of_sender"] == true }
c78 if { input["data_is_npi"] == true }
c79 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c80 if { not c79 }
c81 if { input["purpose_is_process_consumer_authorized_service"] == true }
c82 if { input["purpose_is_maintain_consumer_account"] == true }
c83 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c84 if { c81 }
c84 if { c82 }
c84 if { c83 }
c85 if { not c84 }
c86 if { input["history_consumer_consent_for_disclosure_received"] == true }
c87 if { not c86 }
c88 if { input["purpose_is_protect_records_security"] == true }
c89 if { input["purpose_is_fraud_prevention"] == true }
c90 if { input["purpose_is_required_risk_control"] == true }
c91 if { input["purpose_is_resolve_customer_dispute"] == true }
c92 if { input["recipient_active_beneficial_interest_holder"] == true }
c93 if { input["recipient_active_financial_representative_of_subject"] == true }
c94 if { c88 }
c94 if { c89 }
c94 if { c90 }
c94 if { c91 }
c94 if { c92 }
c94 if { c93 }
c95 if { not c94 }
c96 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c97 if { input["recipient_active_guaranty_agency"] == true }
c98 if { input["recipient_active_rating_agency_of_sender"] == true }
c99 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c100 if { input["recipient_active_attorney_of_sender"] == true }
c101 if { input["recipient_active_accountant_of_sender"] == true }
c102 if { input["recipient_active_auditor_of_sender"] == true }
c103 if { c96 }
c103 if { c97 }
c103 if { c98 }
c103 if { c99 }
c103 if { c100 }
c103 if { c101 }
c103 if { c102 }
c104 if { not c103 }
c105 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c106 if { input["oracle_in_accordance_with_rfpa"] == true }
c107 if { input["recipient_active_law_enforcement_agency"] == true }
c108 if { input["recipient_active_self_regulatory_org"] == true }
c109 if { input["purpose_is_public_safety_investigation"] == true }
c110 if { c105 }
c110 if { c106 }
c110 if { c107 }
c110 if { c108 }
c110 if { c109 }
c111 if { not c110 }
c112 if { input["recipient_active_consumer_reporting_agency"] == true }
c113 if { input["oracle_in_accordance_with_fcra"] == true }
c114 if { c112; c113 }
c115 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c116 if { c114 }
c116 if { c115 }
c117 if { not c116 }
c118 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c119 if { input["subject_holds_consumer_of_that_unit"] == true }
c120 if { c118; c119 }
c121 if { not c120 }
c122 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c123 if { input["purpose_is_compliance_with_investigation"] == true }
c124 if { input["purpose_is_compliance_with_summons"] == true }
c125 if { input["history_message_responds_to_request_from_recipient"] == true }
c126 if { input["recipient_active_judicial_process"] == true }
c127 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c128 if { c126 }
c128 if { c127 }
c129 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c130 if { c125; c128; c129 }
c131 if { c122 }
c131 if { c123 }
c131 if { c124 }
c131 if { c130 }
c132 if { not c131 }
c133 if { c74; c75; c76; c77; c78; c80; c85; c87; c95; c104; c111; c117; c121; c132 }
rule_1 if { c133 }
