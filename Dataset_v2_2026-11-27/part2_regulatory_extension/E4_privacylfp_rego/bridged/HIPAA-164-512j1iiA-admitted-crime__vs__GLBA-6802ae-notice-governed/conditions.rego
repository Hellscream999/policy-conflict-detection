package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c5 if { input["oracle_consistent_with_applicable_law"] == true }
c6 if { input["history_admission_of_crime_received_from_subject"] == true }
c7 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c8 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c9 if { not c8 }
c10 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c11 if { not c10 }
c12 if { input["data_is_from_subject_admission_statement"] == true }
c13 if { input["data_is_name_and_address"] == true }
c14 if { input["data_is_date_and_place_of_birth"] == true }
c15 if { input["data_is_social_security_number"] == true }
c16 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c17 if { input["data_is_type_of_injury"] == true }
c18 if { input["data_is_date_and_time_of_treatment"] == true }
c19 if { input["data_is_date_and_time_of_death"] == true }
c20 if { input["data_is_distinguishing_physical_characteristics"] == true }
c21 if { c12 }
c21 if { c13 }
c21 if { c14 }
c21 if { c15 }
c21 if { c16 }
c21 if { c17 }
c21 if { c18 }
c21 if { c19 }
c21 if { c20 }
c22 if { c0; c1; c2; c3; c4; c5; c6; c7; c9; c11; c21 }
c23 if { not c22 }
c24 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_covered_entity"] == true }
c28 if { input["recipient_active_law_enforcement_official"] == true }
c29 if { input["data_is_phi"] == true }
c30 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c31 if { input["oracle_consistent_with_applicable_law"] == true }
c32 if { input["history_admission_of_crime_received_from_subject"] == true }
c33 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c34 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c35 if { not c34 }
c36 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c37 if { not c36 }
c38 if { input["data_is_from_subject_admission_statement"] == true }
c39 if { input["data_is_name_and_address"] == true }
c40 if { input["data_is_date_and_place_of_birth"] == true }
c41 if { input["data_is_social_security_number"] == true }
c42 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c43 if { input["data_is_type_of_injury"] == true }
c44 if { input["data_is_date_and_time_of_treatment"] == true }
c45 if { input["data_is_date_and_time_of_death"] == true }
c46 if { input["data_is_distinguishing_physical_characteristics"] == true }
c47 if { c38 }
c47 if { c39 }
c47 if { c40 }
c47 if { c41 }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { c26; c27; c28; c29; c30; c31; c32; c33; c35; c37; c47 }
rule_0 if { c48 }
c49 if { input["action_id"] == "send-info" }
c50 if { input["sender_active_financial_institution"] == true }
c51 if { input["recipient_active_affiliate_of_sender"] == false }
c52 if { input["subject_holds_consumer_of_sender"] == true }
c53 if { input["data_is_npi"] == true }
c54 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c55 if { not c54 }
c56 if { input["purpose_is_process_consumer_authorized_service"] == true }
c57 if { input["purpose_is_maintain_consumer_account"] == true }
c58 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["history_consumer_consent_for_disclosure_received"] == true }
c62 if { not c61 }
c63 if { input["purpose_is_protect_records_security"] == true }
c64 if { input["purpose_is_fraud_prevention"] == true }
c65 if { input["purpose_is_required_risk_control"] == true }
c66 if { input["purpose_is_resolve_customer_dispute"] == true }
c67 if { input["recipient_active_beneficial_interest_holder"] == true }
c68 if { input["recipient_active_financial_representative_of_subject"] == true }
c69 if { c63 }
c69 if { c64 }
c69 if { c65 }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c72 if { input["recipient_active_guaranty_agency"] == true }
c73 if { input["recipient_active_rating_agency_of_sender"] == true }
c74 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c75 if { input["recipient_active_attorney_of_sender"] == true }
c76 if { input["recipient_active_accountant_of_sender"] == true }
c77 if { input["recipient_active_auditor_of_sender"] == true }
c78 if { c71 }
c78 if { c72 }
c78 if { c73 }
c78 if { c74 }
c78 if { c75 }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c81 if { input["oracle_in_accordance_with_rfpa"] == true }
c82 if { input["recipient_active_law_enforcement_agency"] == true }
c83 if { input["recipient_active_self_regulatory_org"] == true }
c84 if { input["purpose_is_public_safety_investigation"] == true }
c85 if { c80 }
c85 if { c81 }
c85 if { c82 }
c85 if { c83 }
c85 if { c84 }
c86 if { not c85 }
c87 if { input["recipient_active_consumer_reporting_agency"] == true }
c88 if { input["oracle_in_accordance_with_fcra"] == true }
c89 if { c87; c88 }
c90 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c91 if { c89 }
c91 if { c90 }
c92 if { not c91 }
c93 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c94 if { input["subject_holds_consumer_of_that_unit"] == true }
c95 if { c93; c94 }
c96 if { not c95 }
c97 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c98 if { input["purpose_is_compliance_with_investigation"] == true }
c99 if { input["purpose_is_compliance_with_summons"] == true }
c100 if { input["history_message_responds_to_request_from_recipient"] == true }
c101 if { input["recipient_active_judicial_process"] == true }
c102 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c103 if { c101 }
c103 if { c102 }
c104 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c105 if { c100; c103; c104 }
c106 if { c97 }
c106 if { c98 }
c106 if { c99 }
c106 if { c105 }
c107 if { not c106 }
c108 if { c49; c50; c51; c52; c53; c55; c60; c62; c70; c79; c86; c92; c96; c107 }
rule_1 if { c108 }
