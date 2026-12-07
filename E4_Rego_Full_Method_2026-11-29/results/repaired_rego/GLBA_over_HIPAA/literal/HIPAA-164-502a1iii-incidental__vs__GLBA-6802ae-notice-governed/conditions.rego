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
c9 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c10 if { not c9 }
c11 if { input["purpose_is_process_consumer_authorized_service"] == true }
c12 if { input["purpose_is_maintain_consumer_account"] == true }
c13 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c14 if { c11 }
c14 if { c12 }
c14 if { c13 }
c15 if { not c14 }
c16 if { input["history_consumer_consent_for_disclosure_received"] == true }
c17 if { not c16 }
c18 if { input["purpose_is_protect_records_security"] == true }
c19 if { input["purpose_is_fraud_prevention"] == true }
c20 if { input["purpose_is_required_risk_control"] == true }
c21 if { input["purpose_is_resolve_customer_dispute"] == true }
c22 if { input["recipient_active_beneficial_interest_holder"] == true }
c23 if { input["recipient_active_financial_representative_of_subject"] == true }
c24 if { c18 }
c24 if { c19 }
c24 if { c20 }
c24 if { c21 }
c24 if { c22 }
c24 if { c23 }
c25 if { not c24 }
c26 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c27 if { input["recipient_active_guaranty_agency"] == true }
c28 if { input["recipient_active_rating_agency_of_sender"] == true }
c29 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c30 if { input["recipient_active_attorney_of_sender"] == true }
c31 if { input["recipient_active_accountant_of_sender"] == true }
c32 if { input["recipient_active_auditor_of_sender"] == true }
c33 if { c26 }
c33 if { c27 }
c33 if { c28 }
c33 if { c29 }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { not c33 }
c35 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c36 if { input["oracle_in_accordance_with_rfpa"] == true }
c37 if { input["recipient_active_law_enforcement_agency"] == true }
c38 if { input["recipient_active_self_regulatory_org"] == true }
c39 if { input["purpose_is_public_safety_investigation"] == true }
c40 if { c35 }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["recipient_active_consumer_reporting_agency"] == true }
c43 if { input["oracle_in_accordance_with_fcra"] == true }
c44 if { c42; c43 }
c45 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c49 if { input["subject_holds_consumer_of_that_unit"] == true }
c50 if { c48; c49 }
c51 if { not c50 }
c52 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c53 if { input["purpose_is_compliance_with_investigation"] == true }
c54 if { input["purpose_is_compliance_with_summons"] == true }
c55 if { input["history_message_responds_to_request_from_recipient"] == true }
c56 if { input["recipient_active_judicial_process"] == true }
c57 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c58 if { c56 }
c58 if { c57 }
c59 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c60 if { c55; c58; c59 }
c61 if { c52 }
c61 if { c53 }
c61 if { c54 }
c61 if { c60 }
c62 if { not c61 }
c63 if { c4; c5; c6; c7; c8; c10; c15; c17; c25; c34; c41; c47; c51; c62 }
c64 if { not c63 }
c65 if { c3; c64 }
rule_0 if { c65 }
c66 if { input["action_id"] == "send-info" }
c67 if { input["sender_active_financial_institution"] == true }
c68 if { input["recipient_active_affiliate_of_sender"] == false }
c69 if { input["subject_holds_consumer_of_sender"] == true }
c70 if { input["data_is_npi"] == true }
c71 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c72 if { not c71 }
c73 if { input["purpose_is_process_consumer_authorized_service"] == true }
c74 if { input["purpose_is_maintain_consumer_account"] == true }
c75 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c76 if { c73 }
c76 if { c74 }
c76 if { c75 }
c77 if { not c76 }
c78 if { input["history_consumer_consent_for_disclosure_received"] == true }
c79 if { not c78 }
c80 if { input["purpose_is_protect_records_security"] == true }
c81 if { input["purpose_is_fraud_prevention"] == true }
c82 if { input["purpose_is_required_risk_control"] == true }
c83 if { input["purpose_is_resolve_customer_dispute"] == true }
c84 if { input["recipient_active_beneficial_interest_holder"] == true }
c85 if { input["recipient_active_financial_representative_of_subject"] == true }
c86 if { c80 }
c86 if { c81 }
c86 if { c82 }
c86 if { c83 }
c86 if { c84 }
c86 if { c85 }
c87 if { not c86 }
c88 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c89 if { input["recipient_active_guaranty_agency"] == true }
c90 if { input["recipient_active_rating_agency_of_sender"] == true }
c91 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c92 if { input["recipient_active_attorney_of_sender"] == true }
c93 if { input["recipient_active_accountant_of_sender"] == true }
c94 if { input["recipient_active_auditor_of_sender"] == true }
c95 if { c88 }
c95 if { c89 }
c95 if { c90 }
c95 if { c91 }
c95 if { c92 }
c95 if { c93 }
c95 if { c94 }
c96 if { not c95 }
c97 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c98 if { input["oracle_in_accordance_with_rfpa"] == true }
c99 if { input["recipient_active_law_enforcement_agency"] == true }
c100 if { input["recipient_active_self_regulatory_org"] == true }
c101 if { input["purpose_is_public_safety_investigation"] == true }
c102 if { c97 }
c102 if { c98 }
c102 if { c99 }
c102 if { c100 }
c102 if { c101 }
c103 if { not c102 }
c104 if { input["recipient_active_consumer_reporting_agency"] == true }
c105 if { input["oracle_in_accordance_with_fcra"] == true }
c106 if { c104; c105 }
c107 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c108 if { c106 }
c108 if { c107 }
c109 if { not c108 }
c110 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c111 if { input["subject_holds_consumer_of_that_unit"] == true }
c112 if { c110; c111 }
c113 if { not c112 }
c114 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c115 if { input["purpose_is_compliance_with_investigation"] == true }
c116 if { input["purpose_is_compliance_with_summons"] == true }
c117 if { input["history_message_responds_to_request_from_recipient"] == true }
c118 if { input["recipient_active_judicial_process"] == true }
c119 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c120 if { c118 }
c120 if { c119 }
c121 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c122 if { c117; c120; c121 }
c123 if { c114 }
c123 if { c115 }
c123 if { c116 }
c123 if { c122 }
c124 if { not c123 }
c125 if { c66; c67; c68; c69; c70; c72; c77; c79; c87; c96; c103; c109; c113; c124 }
rule_1 if { c125 }
