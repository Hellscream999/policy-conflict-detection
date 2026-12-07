package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_component_of_dos"] == true }
c3 if { input["recipient_active_dos_official"] == true }
c4 if { input["data_is_medical_suitability_for_purpose"] == true }
c5 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c6 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c7 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c8 if { c5 }
c8 if { c6 }
c8 if { c7 }
c9 if { c0; c1; c2; c3; c4; c8 }
c10 if { not c9 }
c11 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c12 if { c10 }
c12 if { c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_covered_entity"] == true }
c15 if { input["sender_active_component_of_dos"] == true }
c16 if { input["recipient_active_dos_official"] == true }
c17 if { input["data_is_medical_suitability_for_purpose"] == true }
c18 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c19 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c20 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c21 if { c18 }
c21 if { c19 }
c21 if { c20 }
c22 if { c13; c14; c15; c16; c17; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c29 if { not c28 }
c30 if { input["purpose_is_process_consumer_authorized_service"] == true }
c31 if { input["purpose_is_maintain_consumer_account"] == true }
c32 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { not c33 }
c35 if { input["history_consumer_consent_for_disclosure_received"] == true }
c36 if { not c35 }
c37 if { input["purpose_is_protect_records_security"] == true }
c38 if { input["purpose_is_fraud_prevention"] == true }
c39 if { input["purpose_is_required_risk_control"] == true }
c40 if { input["purpose_is_resolve_customer_dispute"] == true }
c41 if { input["recipient_active_beneficial_interest_holder"] == true }
c42 if { input["recipient_active_financial_representative_of_subject"] == true }
c43 if { c37 }
c43 if { c38 }
c43 if { c39 }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c46 if { input["recipient_active_guaranty_agency"] == true }
c47 if { input["recipient_active_rating_agency_of_sender"] == true }
c48 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c49 if { input["recipient_active_attorney_of_sender"] == true }
c50 if { input["recipient_active_accountant_of_sender"] == true }
c51 if { input["recipient_active_auditor_of_sender"] == true }
c52 if { c45 }
c52 if { c46 }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c55 if { input["oracle_in_accordance_with_rfpa"] == true }
c56 if { input["recipient_active_law_enforcement_agency"] == true }
c57 if { input["recipient_active_self_regulatory_org"] == true }
c58 if { input["purpose_is_public_safety_investigation"] == true }
c59 if { c54 }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["recipient_active_consumer_reporting_agency"] == true }
c62 if { input["oracle_in_accordance_with_fcra"] == true }
c63 if { c61; c62 }
c64 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c68 if { input["subject_holds_consumer_of_that_unit"] == true }
c69 if { c67; c68 }
c70 if { not c69 }
c71 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c72 if { input["purpose_is_compliance_with_investigation"] == true }
c73 if { input["purpose_is_compliance_with_summons"] == true }
c74 if { input["history_message_responds_to_request_from_recipient"] == true }
c75 if { input["recipient_active_judicial_process"] == true }
c76 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c77 if { c75 }
c77 if { c76 }
c78 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c79 if { c74; c77; c78 }
c80 if { c71 }
c80 if { c72 }
c80 if { c73 }
c80 if { c79 }
c81 if { not c80 }
c82 if { c23; c24; c25; c26; c27; c29; c34; c36; c44; c53; c60; c66; c70; c81 }
rule_1 if { c82 }
