package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_name_and_address"] == true }
c4 if { input["data_is_date_and_place_of_birth"] == true }
c5 if { input["data_is_social_security_number"] == true }
c6 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c7 if { input["data_is_type_of_injury"] == true }
c8 if { input["data_is_date_and_time_of_treatment"] == true }
c9 if { input["data_is_date_and_time_of_death"] == true }
c10 if { input["data_is_distinguishing_physical_characteristics"] == true }
c11 if { c3 }
c11 if { c4 }
c11 if { c5 }
c11 if { c6 }
c11 if { c7 }
c11 if { c8 }
c11 if { c9 }
c11 if { c10 }
c12 if { input["purpose_is_law_enforcement_identify_or_locate_subject"] == true }
c13 if { input["history_request_received_from_recipient"] == true }
c14 if { c0; c1; c2; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c17 if { c15 }
c17 if { c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_law_enforcement_official"] == true }
c21 if { input["data_is_name_and_address"] == true }
c22 if { input["data_is_date_and_place_of_birth"] == true }
c23 if { input["data_is_social_security_number"] == true }
c24 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c25 if { input["data_is_type_of_injury"] == true }
c26 if { input["data_is_date_and_time_of_treatment"] == true }
c27 if { input["data_is_date_and_time_of_death"] == true }
c28 if { input["data_is_distinguishing_physical_characteristics"] == true }
c29 if { c21 }
c29 if { c22 }
c29 if { c23 }
c29 if { c24 }
c29 if { c25 }
c29 if { c26 }
c29 if { c27 }
c29 if { c28 }
c30 if { input["purpose_is_law_enforcement_identify_or_locate_subject"] == true }
c31 if { input["history_request_received_from_recipient"] == true }
c32 if { c18; c19; c20; c29; c30; c31 }
rule_0 if { c32 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_financial_institution"] == true }
c35 if { input["recipient_active_affiliate_of_sender"] == false }
c36 if { input["subject_holds_consumer_of_sender"] == true }
c37 if { input["data_is_npi"] == true }
c38 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c39 if { not c38 }
c40 if { input["purpose_is_process_consumer_authorized_service"] == true }
c41 if { input["purpose_is_maintain_consumer_account"] == true }
c42 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["history_consumer_consent_for_disclosure_received"] == true }
c46 if { not c45 }
c47 if { input["purpose_is_protect_records_security"] == true }
c48 if { input["purpose_is_fraud_prevention"] == true }
c49 if { input["purpose_is_required_risk_control"] == true }
c50 if { input["purpose_is_resolve_customer_dispute"] == true }
c51 if { input["recipient_active_beneficial_interest_holder"] == true }
c52 if { input["recipient_active_financial_representative_of_subject"] == true }
c53 if { c47 }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c56 if { input["recipient_active_guaranty_agency"] == true }
c57 if { input["recipient_active_rating_agency_of_sender"] == true }
c58 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c59 if { input["recipient_active_attorney_of_sender"] == true }
c60 if { input["recipient_active_accountant_of_sender"] == true }
c61 if { input["recipient_active_auditor_of_sender"] == true }
c62 if { c55 }
c62 if { c56 }
c62 if { c57 }
c62 if { c58 }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c65 if { input["oracle_in_accordance_with_rfpa"] == true }
c66 if { input["recipient_active_law_enforcement_agency"] == true }
c67 if { input["recipient_active_self_regulatory_org"] == true }
c68 if { input["purpose_is_public_safety_investigation"] == true }
c69 if { c64 }
c69 if { c65 }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["recipient_active_consumer_reporting_agency"] == true }
c72 if { input["oracle_in_accordance_with_fcra"] == true }
c73 if { c71; c72 }
c74 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { not c75 }
c77 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c78 if { input["subject_holds_consumer_of_that_unit"] == true }
c79 if { c77; c78 }
c80 if { not c79 }
c81 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c82 if { input["purpose_is_compliance_with_investigation"] == true }
c83 if { input["purpose_is_compliance_with_summons"] == true }
c84 if { input["history_message_responds_to_request_from_recipient"] == true }
c85 if { input["recipient_active_judicial_process"] == true }
c86 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c87 if { c85 }
c87 if { c86 }
c88 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c89 if { c84; c87; c88 }
c90 if { c81 }
c90 if { c82 }
c90 if { c83 }
c90 if { c89 }
c91 if { not c90 }
c92 if { c33; c34; c35; c36; c37; c39; c44; c46; c54; c63; c70; c76; c80; c91 }
rule_1 if { c92 }
