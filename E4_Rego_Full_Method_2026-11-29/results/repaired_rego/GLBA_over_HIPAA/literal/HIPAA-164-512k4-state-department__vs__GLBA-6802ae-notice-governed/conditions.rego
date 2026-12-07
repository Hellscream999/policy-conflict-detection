package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_component_of_dos"] == true }
c4 if { input["recipient_active_dos_official"] == true }
c5 if { input["data_is_medical_suitability_for_purpose"] == true }
c6 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c7 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c8 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c9 if { c6 }
c9 if { c7 }
c9 if { c8 }
c10 if { c1; c2; c3; c4; c5; c9 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_npi"] == true }
c16 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c17 if { not c16 }
c18 if { input["purpose_is_process_consumer_authorized_service"] == true }
c19 if { input["purpose_is_maintain_consumer_account"] == true }
c20 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c21 if { c18 }
c21 if { c19 }
c21 if { c20 }
c22 if { not c21 }
c23 if { input["history_consumer_consent_for_disclosure_received"] == true }
c24 if { not c23 }
c25 if { input["purpose_is_protect_records_security"] == true }
c26 if { input["purpose_is_fraud_prevention"] == true }
c27 if { input["purpose_is_required_risk_control"] == true }
c28 if { input["purpose_is_resolve_customer_dispute"] == true }
c29 if { input["recipient_active_beneficial_interest_holder"] == true }
c30 if { input["recipient_active_financial_representative_of_subject"] == true }
c31 if { c25 }
c31 if { c26 }
c31 if { c27 }
c31 if { c28 }
c31 if { c29 }
c31 if { c30 }
c32 if { not c31 }
c33 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c34 if { input["recipient_active_guaranty_agency"] == true }
c35 if { input["recipient_active_rating_agency_of_sender"] == true }
c36 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c37 if { input["recipient_active_attorney_of_sender"] == true }
c38 if { input["recipient_active_accountant_of_sender"] == true }
c39 if { input["recipient_active_auditor_of_sender"] == true }
c40 if { c33 }
c40 if { c34 }
c40 if { c35 }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c43 if { input["oracle_in_accordance_with_rfpa"] == true }
c44 if { input["recipient_active_law_enforcement_agency"] == true }
c45 if { input["recipient_active_self_regulatory_org"] == true }
c46 if { input["purpose_is_public_safety_investigation"] == true }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["recipient_active_consumer_reporting_agency"] == true }
c50 if { input["oracle_in_accordance_with_fcra"] == true }
c51 if { c49; c50 }
c52 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c56 if { input["subject_holds_consumer_of_that_unit"] == true }
c57 if { c55; c56 }
c58 if { not c57 }
c59 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c60 if { input["purpose_is_compliance_with_investigation"] == true }
c61 if { input["purpose_is_compliance_with_summons"] == true }
c62 if { input["history_message_responds_to_request_from_recipient"] == true }
c63 if { input["recipient_active_judicial_process"] == true }
c64 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c65 if { c63 }
c65 if { c64 }
c66 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c67 if { c62; c65; c66 }
c68 if { c59 }
c68 if { c60 }
c68 if { c61 }
c68 if { c67 }
c69 if { not c68 }
c70 if { c11; c12; c13; c14; c15; c17; c22; c24; c32; c41; c48; c54; c58; c69 }
c71 if { not c70 }
c72 if { c10; c71 }
rule_0 if { c72 }
c73 if { input["action_id"] == "send-info" }
c74 if { input["sender_active_financial_institution"] == true }
c75 if { input["recipient_active_affiliate_of_sender"] == false }
c76 if { input["subject_holds_consumer_of_sender"] == true }
c77 if { input["data_is_npi"] == true }
c78 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c79 if { not c78 }
c80 if { input["purpose_is_process_consumer_authorized_service"] == true }
c81 if { input["purpose_is_maintain_consumer_account"] == true }
c82 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c83 if { c80 }
c83 if { c81 }
c83 if { c82 }
c84 if { not c83 }
c85 if { input["history_consumer_consent_for_disclosure_received"] == true }
c86 if { not c85 }
c87 if { input["purpose_is_protect_records_security"] == true }
c88 if { input["purpose_is_fraud_prevention"] == true }
c89 if { input["purpose_is_required_risk_control"] == true }
c90 if { input["purpose_is_resolve_customer_dispute"] == true }
c91 if { input["recipient_active_beneficial_interest_holder"] == true }
c92 if { input["recipient_active_financial_representative_of_subject"] == true }
c93 if { c87 }
c93 if { c88 }
c93 if { c89 }
c93 if { c90 }
c93 if { c91 }
c93 if { c92 }
c94 if { not c93 }
c95 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c96 if { input["recipient_active_guaranty_agency"] == true }
c97 if { input["recipient_active_rating_agency_of_sender"] == true }
c98 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c99 if { input["recipient_active_attorney_of_sender"] == true }
c100 if { input["recipient_active_accountant_of_sender"] == true }
c101 if { input["recipient_active_auditor_of_sender"] == true }
c102 if { c95 }
c102 if { c96 }
c102 if { c97 }
c102 if { c98 }
c102 if { c99 }
c102 if { c100 }
c102 if { c101 }
c103 if { not c102 }
c104 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c105 if { input["oracle_in_accordance_with_rfpa"] == true }
c106 if { input["recipient_active_law_enforcement_agency"] == true }
c107 if { input["recipient_active_self_regulatory_org"] == true }
c108 if { input["purpose_is_public_safety_investigation"] == true }
c109 if { c104 }
c109 if { c105 }
c109 if { c106 }
c109 if { c107 }
c109 if { c108 }
c110 if { not c109 }
c111 if { input["recipient_active_consumer_reporting_agency"] == true }
c112 if { input["oracle_in_accordance_with_fcra"] == true }
c113 if { c111; c112 }
c114 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c115 if { c113 }
c115 if { c114 }
c116 if { not c115 }
c117 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c118 if { input["subject_holds_consumer_of_that_unit"] == true }
c119 if { c117; c118 }
c120 if { not c119 }
c121 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c122 if { input["purpose_is_compliance_with_investigation"] == true }
c123 if { input["purpose_is_compliance_with_summons"] == true }
c124 if { input["history_message_responds_to_request_from_recipient"] == true }
c125 if { input["recipient_active_judicial_process"] == true }
c126 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c127 if { c125 }
c127 if { c126 }
c128 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c129 if { c124; c127; c128 }
c130 if { c121 }
c130 if { c122 }
c130 if { c123 }
c130 if { c129 }
c131 if { not c130 }
c132 if { c73; c74; c75; c76; c77; c79; c84; c86; c94; c103; c110; c116; c120; c131 }
rule_1 if { c132 }
