package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_health_plan"] == true }
c3 if { input["sender_active_government_public_benefits_program"] == true }
c4 if { input["recipient_active_government_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c7 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c8 if { c1; c2; c3; c4; c5; c6; c7 }
c9 if { input["action_id"] == "send-info" }
c10 if { input["sender_active_financial_institution"] == true }
c11 if { input["recipient_active_affiliate_of_sender"] == false }
c12 if { input["subject_holds_consumer_of_sender"] == true }
c13 if { input["data_is_npi"] == true }
c14 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c15 if { not c14 }
c16 if { input["purpose_is_process_consumer_authorized_service"] == true }
c17 if { input["purpose_is_maintain_consumer_account"] == true }
c18 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c19 if { c16 }
c19 if { c17 }
c19 if { c18 }
c20 if { not c19 }
c21 if { input["history_consumer_consent_for_disclosure_received"] == true }
c22 if { not c21 }
c23 if { input["purpose_is_protect_records_security"] == true }
c24 if { input["purpose_is_fraud_prevention"] == true }
c25 if { input["purpose_is_required_risk_control"] == true }
c26 if { input["purpose_is_resolve_customer_dispute"] == true }
c27 if { input["recipient_active_beneficial_interest_holder"] == true }
c28 if { input["recipient_active_financial_representative_of_subject"] == true }
c29 if { c23 }
c29 if { c24 }
c29 if { c25 }
c29 if { c26 }
c29 if { c27 }
c29 if { c28 }
c30 if { not c29 }
c31 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c32 if { input["recipient_active_guaranty_agency"] == true }
c33 if { input["recipient_active_rating_agency_of_sender"] == true }
c34 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c35 if { input["recipient_active_attorney_of_sender"] == true }
c36 if { input["recipient_active_accountant_of_sender"] == true }
c37 if { input["recipient_active_auditor_of_sender"] == true }
c38 if { c31 }
c38 if { c32 }
c38 if { c33 }
c38 if { c34 }
c38 if { c35 }
c38 if { c36 }
c38 if { c37 }
c39 if { not c38 }
c40 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c41 if { input["oracle_in_accordance_with_rfpa"] == true }
c42 if { input["recipient_active_law_enforcement_agency"] == true }
c43 if { input["recipient_active_self_regulatory_org"] == true }
c44 if { input["purpose_is_public_safety_investigation"] == true }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["recipient_active_consumer_reporting_agency"] == true }
c48 if { input["oracle_in_accordance_with_fcra"] == true }
c49 if { c47; c48 }
c50 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c54 if { input["subject_holds_consumer_of_that_unit"] == true }
c55 if { c53; c54 }
c56 if { not c55 }
c57 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c58 if { input["purpose_is_compliance_with_investigation"] == true }
c59 if { input["purpose_is_compliance_with_summons"] == true }
c60 if { input["history_message_responds_to_request_from_recipient"] == true }
c61 if { input["recipient_active_judicial_process"] == true }
c62 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c63 if { c61 }
c63 if { c62 }
c64 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c65 if { c60; c63; c64 }
c66 if { c57 }
c66 if { c58 }
c66 if { c59 }
c66 if { c65 }
c67 if { not c66 }
c68 if { c9; c10; c11; c12; c13; c15; c20; c22; c30; c39; c46; c52; c56; c67 }
c69 if { not c68 }
c70 if { c8; c69 }
rule_0 if { c70 }
c71 if { input["action_id"] == "send-info" }
c72 if { input["sender_active_financial_institution"] == true }
c73 if { input["recipient_active_affiliate_of_sender"] == false }
c74 if { input["subject_holds_consumer_of_sender"] == true }
c75 if { input["data_is_npi"] == true }
c76 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c77 if { not c76 }
c78 if { input["purpose_is_process_consumer_authorized_service"] == true }
c79 if { input["purpose_is_maintain_consumer_account"] == true }
c80 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c81 if { c78 }
c81 if { c79 }
c81 if { c80 }
c82 if { not c81 }
c83 if { input["history_consumer_consent_for_disclosure_received"] == true }
c84 if { not c83 }
c85 if { input["purpose_is_protect_records_security"] == true }
c86 if { input["purpose_is_fraud_prevention"] == true }
c87 if { input["purpose_is_required_risk_control"] == true }
c88 if { input["purpose_is_resolve_customer_dispute"] == true }
c89 if { input["recipient_active_beneficial_interest_holder"] == true }
c90 if { input["recipient_active_financial_representative_of_subject"] == true }
c91 if { c85 }
c91 if { c86 }
c91 if { c87 }
c91 if { c88 }
c91 if { c89 }
c91 if { c90 }
c92 if { not c91 }
c93 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c94 if { input["recipient_active_guaranty_agency"] == true }
c95 if { input["recipient_active_rating_agency_of_sender"] == true }
c96 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c97 if { input["recipient_active_attorney_of_sender"] == true }
c98 if { input["recipient_active_accountant_of_sender"] == true }
c99 if { input["recipient_active_auditor_of_sender"] == true }
c100 if { c93 }
c100 if { c94 }
c100 if { c95 }
c100 if { c96 }
c100 if { c97 }
c100 if { c98 }
c100 if { c99 }
c101 if { not c100 }
c102 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c103 if { input["oracle_in_accordance_with_rfpa"] == true }
c104 if { input["recipient_active_law_enforcement_agency"] == true }
c105 if { input["recipient_active_self_regulatory_org"] == true }
c106 if { input["purpose_is_public_safety_investigation"] == true }
c107 if { c102 }
c107 if { c103 }
c107 if { c104 }
c107 if { c105 }
c107 if { c106 }
c108 if { not c107 }
c109 if { input["recipient_active_consumer_reporting_agency"] == true }
c110 if { input["oracle_in_accordance_with_fcra"] == true }
c111 if { c109; c110 }
c112 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c113 if { c111 }
c113 if { c112 }
c114 if { not c113 }
c115 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c116 if { input["subject_holds_consumer_of_that_unit"] == true }
c117 if { c115; c116 }
c118 if { not c117 }
c119 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c120 if { input["purpose_is_compliance_with_investigation"] == true }
c121 if { input["purpose_is_compliance_with_summons"] == true }
c122 if { input["history_message_responds_to_request_from_recipient"] == true }
c123 if { input["recipient_active_judicial_process"] == true }
c124 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c125 if { c123 }
c125 if { c124 }
c126 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c127 if { c122; c125; c126 }
c128 if { c119 }
c128 if { c120 }
c128 if { c121 }
c128 if { c127 }
c129 if { not c128 }
c130 if { c71; c72; c73; c74; c75; c77; c82; c84; c92; c101; c108; c114; c118; c129 }
rule_1 if { c130 }
