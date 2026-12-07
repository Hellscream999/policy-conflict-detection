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
c11 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c12 if { not c11 }
c13 if { input["purpose_is_process_consumer_authorized_service"] == true }
c14 if { input["purpose_is_maintain_consumer_account"] == true }
c15 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c16 if { c13 }
c16 if { c14 }
c16 if { c15 }
c17 if { not c16 }
c18 if { input["history_consumer_consent_for_disclosure_received"] == true }
c19 if { not c18 }
c20 if { input["purpose_is_protect_records_security"] == true }
c21 if { input["purpose_is_fraud_prevention"] == true }
c22 if { input["purpose_is_required_risk_control"] == true }
c23 if { input["purpose_is_resolve_customer_dispute"] == true }
c24 if { input["recipient_active_beneficial_interest_holder"] == true }
c25 if { input["recipient_active_financial_representative_of_subject"] == true }
c26 if { c20 }
c26 if { c21 }
c26 if { c22 }
c26 if { c23 }
c26 if { c24 }
c26 if { c25 }
c27 if { not c26 }
c28 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c29 if { input["recipient_active_guaranty_agency"] == true }
c30 if { input["recipient_active_rating_agency_of_sender"] == true }
c31 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c32 if { input["recipient_active_attorney_of_sender"] == true }
c33 if { input["recipient_active_accountant_of_sender"] == true }
c34 if { input["recipient_active_auditor_of_sender"] == true }
c35 if { c28 }
c35 if { c29 }
c35 if { c30 }
c35 if { c31 }
c35 if { c32 }
c35 if { c33 }
c35 if { c34 }
c36 if { not c35 }
c37 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c38 if { input["oracle_in_accordance_with_rfpa"] == true }
c39 if { input["recipient_active_law_enforcement_agency"] == true }
c40 if { input["recipient_active_self_regulatory_org"] == true }
c41 if { input["purpose_is_public_safety_investigation"] == true }
c42 if { c37 }
c42 if { c38 }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { not c42 }
c44 if { input["recipient_active_consumer_reporting_agency"] == true }
c45 if { input["oracle_in_accordance_with_fcra"] == true }
c46 if { c44; c45 }
c47 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c48 if { c46 }
c48 if { c47 }
c49 if { not c48 }
c50 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c51 if { input["subject_holds_consumer_of_that_unit"] == true }
c52 if { c50; c51 }
c53 if { not c52 }
c54 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c55 if { input["purpose_is_compliance_with_investigation"] == true }
c56 if { input["purpose_is_compliance_with_summons"] == true }
c57 if { input["history_message_responds_to_request_from_recipient"] == true }
c58 if { input["recipient_active_judicial_process"] == true }
c59 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c60 if { c58 }
c60 if { c59 }
c61 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c62 if { c57; c60; c61 }
c63 if { c54 }
c63 if { c55 }
c63 if { c56 }
c63 if { c62 }
c64 if { not c63 }
c65 if { c6; c7; c8; c9; c10; c12; c17; c19; c27; c36; c43; c49; c53; c64 }
c66 if { not c65 }
c67 if { c5; c66 }
rule_0 if { c67 }
c68 if { input["action_id"] == "send-info" }
c69 if { input["sender_active_financial_institution"] == true }
c70 if { input["recipient_active_affiliate_of_sender"] == false }
c71 if { input["subject_holds_consumer_of_sender"] == true }
c72 if { input["data_is_npi"] == true }
c73 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c74 if { not c73 }
c75 if { input["purpose_is_process_consumer_authorized_service"] == true }
c76 if { input["purpose_is_maintain_consumer_account"] == true }
c77 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c78 if { c75 }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["history_consumer_consent_for_disclosure_received"] == true }
c81 if { not c80 }
c82 if { input["purpose_is_protect_records_security"] == true }
c83 if { input["purpose_is_fraud_prevention"] == true }
c84 if { input["purpose_is_required_risk_control"] == true }
c85 if { input["purpose_is_resolve_customer_dispute"] == true }
c86 if { input["recipient_active_beneficial_interest_holder"] == true }
c87 if { input["recipient_active_financial_representative_of_subject"] == true }
c88 if { c82 }
c88 if { c83 }
c88 if { c84 }
c88 if { c85 }
c88 if { c86 }
c88 if { c87 }
c89 if { not c88 }
c90 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c91 if { input["recipient_active_guaranty_agency"] == true }
c92 if { input["recipient_active_rating_agency_of_sender"] == true }
c93 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c94 if { input["recipient_active_attorney_of_sender"] == true }
c95 if { input["recipient_active_accountant_of_sender"] == true }
c96 if { input["recipient_active_auditor_of_sender"] == true }
c97 if { c90 }
c97 if { c91 }
c97 if { c92 }
c97 if { c93 }
c97 if { c94 }
c97 if { c95 }
c97 if { c96 }
c98 if { not c97 }
c99 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c100 if { input["oracle_in_accordance_with_rfpa"] == true }
c101 if { input["recipient_active_law_enforcement_agency"] == true }
c102 if { input["recipient_active_self_regulatory_org"] == true }
c103 if { input["purpose_is_public_safety_investigation"] == true }
c104 if { c99 }
c104 if { c100 }
c104 if { c101 }
c104 if { c102 }
c104 if { c103 }
c105 if { not c104 }
c106 if { input["recipient_active_consumer_reporting_agency"] == true }
c107 if { input["oracle_in_accordance_with_fcra"] == true }
c108 if { c106; c107 }
c109 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c110 if { c108 }
c110 if { c109 }
c111 if { not c110 }
c112 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c113 if { input["subject_holds_consumer_of_that_unit"] == true }
c114 if { c112; c113 }
c115 if { not c114 }
c116 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c117 if { input["purpose_is_compliance_with_investigation"] == true }
c118 if { input["purpose_is_compliance_with_summons"] == true }
c119 if { input["history_message_responds_to_request_from_recipient"] == true }
c120 if { input["recipient_active_judicial_process"] == true }
c121 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c122 if { c120 }
c122 if { c121 }
c123 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c124 if { c119; c122; c123 }
c125 if { c116 }
c125 if { c117 }
c125 if { c118 }
c125 if { c124 }
c126 if { not c125 }
c127 if { c68; c69; c70; c71; c72; c74; c79; c81; c89; c98; c105; c111; c115; c126 }
rule_1 if { c127 }
