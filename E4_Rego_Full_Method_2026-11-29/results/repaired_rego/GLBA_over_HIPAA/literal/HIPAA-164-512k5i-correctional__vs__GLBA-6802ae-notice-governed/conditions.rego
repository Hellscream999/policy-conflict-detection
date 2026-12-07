package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_correctional_institution"] == true }
c4 if { input["recipient_active_law_enforcement_official"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c7 if { input["data_is_phi"] == true }
c8 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c9 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c10 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c11 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c12 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c13 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c14 if { c1; c2; c5; c6; c7; c8; c9; c10; c11; c12; c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_financial_institution"] == true }
c17 if { input["recipient_active_affiliate_of_sender"] == false }
c18 if { input["subject_holds_consumer_of_sender"] == true }
c19 if { input["data_is_npi"] == true }
c20 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c21 if { not c20 }
c22 if { input["purpose_is_process_consumer_authorized_service"] == true }
c23 if { input["purpose_is_maintain_consumer_account"] == true }
c24 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { not c25 }
c27 if { input["history_consumer_consent_for_disclosure_received"] == true }
c28 if { not c27 }
c29 if { input["purpose_is_protect_records_security"] == true }
c30 if { input["purpose_is_fraud_prevention"] == true }
c31 if { input["purpose_is_required_risk_control"] == true }
c32 if { input["purpose_is_resolve_customer_dispute"] == true }
c33 if { input["recipient_active_beneficial_interest_holder"] == true }
c34 if { input["recipient_active_financial_representative_of_subject"] == true }
c35 if { c29 }
c35 if { c30 }
c35 if { c31 }
c35 if { c32 }
c35 if { c33 }
c35 if { c34 }
c36 if { not c35 }
c37 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c38 if { input["recipient_active_guaranty_agency"] == true }
c39 if { input["recipient_active_rating_agency_of_sender"] == true }
c40 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c41 if { input["recipient_active_attorney_of_sender"] == true }
c42 if { input["recipient_active_accountant_of_sender"] == true }
c43 if { input["recipient_active_auditor_of_sender"] == true }
c44 if { c37 }
c44 if { c38 }
c44 if { c39 }
c44 if { c40 }
c44 if { c41 }
c44 if { c42 }
c44 if { c43 }
c45 if { not c44 }
c46 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c47 if { input["oracle_in_accordance_with_rfpa"] == true }
c48 if { input["recipient_active_law_enforcement_agency"] == true }
c49 if { input["recipient_active_self_regulatory_org"] == true }
c50 if { input["purpose_is_public_safety_investigation"] == true }
c51 if { c46 }
c51 if { c47 }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["recipient_active_consumer_reporting_agency"] == true }
c54 if { input["oracle_in_accordance_with_fcra"] == true }
c55 if { c53; c54 }
c56 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c60 if { input["subject_holds_consumer_of_that_unit"] == true }
c61 if { c59; c60 }
c62 if { not c61 }
c63 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c64 if { input["purpose_is_compliance_with_investigation"] == true }
c65 if { input["purpose_is_compliance_with_summons"] == true }
c66 if { input["history_message_responds_to_request_from_recipient"] == true }
c67 if { input["recipient_active_judicial_process"] == true }
c68 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c69 if { c67 }
c69 if { c68 }
c70 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c71 if { c66; c69; c70 }
c72 if { c63 }
c72 if { c64 }
c72 if { c65 }
c72 if { c71 }
c73 if { not c72 }
c74 if { c15; c16; c17; c18; c19; c21; c26; c28; c36; c45; c52; c58; c62; c73 }
c75 if { not c74 }
c76 if { c14; c75 }
rule_0 if { c76 }
c77 if { input["action_id"] == "send-info" }
c78 if { input["sender_active_financial_institution"] == true }
c79 if { input["recipient_active_affiliate_of_sender"] == false }
c80 if { input["subject_holds_consumer_of_sender"] == true }
c81 if { input["data_is_npi"] == true }
c82 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c83 if { not c82 }
c84 if { input["purpose_is_process_consumer_authorized_service"] == true }
c85 if { input["purpose_is_maintain_consumer_account"] == true }
c86 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c87 if { c84 }
c87 if { c85 }
c87 if { c86 }
c88 if { not c87 }
c89 if { input["history_consumer_consent_for_disclosure_received"] == true }
c90 if { not c89 }
c91 if { input["purpose_is_protect_records_security"] == true }
c92 if { input["purpose_is_fraud_prevention"] == true }
c93 if { input["purpose_is_required_risk_control"] == true }
c94 if { input["purpose_is_resolve_customer_dispute"] == true }
c95 if { input["recipient_active_beneficial_interest_holder"] == true }
c96 if { input["recipient_active_financial_representative_of_subject"] == true }
c97 if { c91 }
c97 if { c92 }
c97 if { c93 }
c97 if { c94 }
c97 if { c95 }
c97 if { c96 }
c98 if { not c97 }
c99 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c100 if { input["recipient_active_guaranty_agency"] == true }
c101 if { input["recipient_active_rating_agency_of_sender"] == true }
c102 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c103 if { input["recipient_active_attorney_of_sender"] == true }
c104 if { input["recipient_active_accountant_of_sender"] == true }
c105 if { input["recipient_active_auditor_of_sender"] == true }
c106 if { c99 }
c106 if { c100 }
c106 if { c101 }
c106 if { c102 }
c106 if { c103 }
c106 if { c104 }
c106 if { c105 }
c107 if { not c106 }
c108 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c109 if { input["oracle_in_accordance_with_rfpa"] == true }
c110 if { input["recipient_active_law_enforcement_agency"] == true }
c111 if { input["recipient_active_self_regulatory_org"] == true }
c112 if { input["purpose_is_public_safety_investigation"] == true }
c113 if { c108 }
c113 if { c109 }
c113 if { c110 }
c113 if { c111 }
c113 if { c112 }
c114 if { not c113 }
c115 if { input["recipient_active_consumer_reporting_agency"] == true }
c116 if { input["oracle_in_accordance_with_fcra"] == true }
c117 if { c115; c116 }
c118 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c119 if { c117 }
c119 if { c118 }
c120 if { not c119 }
c121 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c122 if { input["subject_holds_consumer_of_that_unit"] == true }
c123 if { c121; c122 }
c124 if { not c123 }
c125 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c126 if { input["purpose_is_compliance_with_investigation"] == true }
c127 if { input["purpose_is_compliance_with_summons"] == true }
c128 if { input["history_message_responds_to_request_from_recipient"] == true }
c129 if { input["recipient_active_judicial_process"] == true }
c130 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c131 if { c129 }
c131 if { c130 }
c132 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c133 if { c128; c131; c132 }
c134 if { c125 }
c134 if { c126 }
c134 if { c127 }
c134 if { c133 }
c135 if { not c134 }
c136 if { c77; c78; c79; c80; c81; c83; c88; c90; c98; c107; c114; c120; c124; c135 }
rule_1 if { c136 }
