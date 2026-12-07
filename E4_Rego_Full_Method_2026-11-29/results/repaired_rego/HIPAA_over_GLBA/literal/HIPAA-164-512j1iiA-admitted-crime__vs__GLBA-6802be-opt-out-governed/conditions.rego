package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c6 if { input["oracle_consistent_with_applicable_law"] == true }
c7 if { input["history_admission_of_crime_received_from_subject"] == true }
c8 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c9 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c10 if { not c9 }
c11 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c12 if { not c11 }
c13 if { input["data_is_from_subject_admission_statement"] == true }
c14 if { input["data_is_name_and_address"] == true }
c15 if { input["data_is_date_and_place_of_birth"] == true }
c16 if { input["data_is_social_security_number"] == true }
c17 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c18 if { input["data_is_type_of_injury"] == true }
c19 if { input["data_is_date_and_time_of_treatment"] == true }
c20 if { input["data_is_date_and_time_of_death"] == true }
c21 if { input["data_is_distinguishing_physical_characteristics"] == true }
c22 if { c13 }
c22 if { c14 }
c22 if { c15 }
c22 if { c16 }
c22 if { c17 }
c22 if { c18 }
c22 if { c19 }
c22 if { c20 }
c22 if { c21 }
c23 if { c1; c2; c3; c4; c5; c6; c7; c8; c10; c12; c22 }
rule_0 if { c23 }
c24 if { input["action_id"] == "send-info" }
c25 if { input["sender_active_financial_institution"] == true }
c26 if { input["recipient_active_affiliate_of_sender"] == false }
c27 if { input["subject_holds_consumer_of_sender"] == true }
c28 if { input["data_is_npi"] == true }
c29 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c30 if { input["history_consumer_opted_out_since_notice"] == false }
c31 if { c29; c30 }
c32 if { not c31 }
c33 if { input["sender_active_financial_institution"] == true }
c34 if { input["recipient_active_affiliate_of_sender"] == false }
c35 if { input["subject_holds_consumer_of_sender"] == true }
c36 if { input["data_is_npi"] == true }
c37 if { input["purpose_is_perform_services_for_sender"] == true }
c38 if { input["history_notice_of_potential_disclosure"] == "none" }
c39 if { not c38 }
c40 if { input["oracle_confidentiality_agreement_exists"] == true }
c41 if { c33; c34; c35; c36; c37; c39; c40 }
c42 if { not c41 }
c43 if { input["purpose_is_process_consumer_authorized_service"] == true }
c44 if { input["purpose_is_maintain_consumer_account"] == true }
c45 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["history_consumer_consent_for_disclosure_received"] == true }
c49 if { not c48 }
c50 if { input["purpose_is_protect_records_security"] == true }
c51 if { input["purpose_is_fraud_prevention"] == true }
c52 if { input["purpose_is_required_risk_control"] == true }
c53 if { input["purpose_is_resolve_customer_dispute"] == true }
c54 if { input["recipient_active_beneficial_interest_holder"] == true }
c55 if { input["recipient_active_financial_representative_of_subject"] == true }
c56 if { c50 }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c59 if { input["recipient_active_guaranty_agency"] == true }
c60 if { input["recipient_active_rating_agency_of_sender"] == true }
c61 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c62 if { input["recipient_active_attorney_of_sender"] == true }
c63 if { input["recipient_active_accountant_of_sender"] == true }
c64 if { input["recipient_active_auditor_of_sender"] == true }
c65 if { c58 }
c65 if { c59 }
c65 if { c60 }
c65 if { c61 }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c68 if { input["oracle_in_accordance_with_rfpa"] == true }
c69 if { input["recipient_active_law_enforcement_agency"] == true }
c70 if { input["recipient_active_self_regulatory_org"] == true }
c71 if { input["purpose_is_public_safety_investigation"] == true }
c72 if { c67 }
c72 if { c68 }
c72 if { c69 }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["recipient_active_consumer_reporting_agency"] == true }
c75 if { input["oracle_in_accordance_with_fcra"] == true }
c76 if { c74; c75 }
c77 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c81 if { input["subject_holds_consumer_of_that_unit"] == true }
c82 if { c80; c81 }
c83 if { not c82 }
c84 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c85 if { input["purpose_is_compliance_with_investigation"] == true }
c86 if { input["purpose_is_compliance_with_summons"] == true }
c87 if { input["history_message_responds_to_request_from_recipient"] == true }
c88 if { input["recipient_active_judicial_process"] == true }
c89 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c90 if { c88 }
c90 if { c89 }
c91 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c92 if { c87; c90; c91 }
c93 if { c84 }
c93 if { c85 }
c93 if { c86 }
c93 if { c92 }
c94 if { not c93 }
c95 if { c24; c25; c26; c27; c28; c32; c42; c47; c49; c57; c66; c73; c79; c83; c94 }
c96 if { input["action_id"] == "send-info" }
c97 if { input["sender_active_covered_entity"] == true }
c98 if { input["recipient_active_law_enforcement_official"] == true }
c99 if { input["data_is_phi"] == true }
c100 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c101 if { input["oracle_consistent_with_applicable_law"] == true }
c102 if { input["history_admission_of_crime_received_from_subject"] == true }
c103 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c104 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c105 if { not c104 }
c106 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c107 if { not c106 }
c108 if { input["data_is_from_subject_admission_statement"] == true }
c109 if { input["data_is_name_and_address"] == true }
c110 if { input["data_is_date_and_place_of_birth"] == true }
c111 if { input["data_is_social_security_number"] == true }
c112 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c113 if { input["data_is_type_of_injury"] == true }
c114 if { input["data_is_date_and_time_of_treatment"] == true }
c115 if { input["data_is_date_and_time_of_death"] == true }
c116 if { input["data_is_distinguishing_physical_characteristics"] == true }
c117 if { c108 }
c117 if { c109 }
c117 if { c110 }
c117 if { c111 }
c117 if { c112 }
c117 if { c113 }
c117 if { c114 }
c117 if { c115 }
c117 if { c116 }
c118 if { c96; c97; c98; c99; c100; c101; c102; c103; c105; c107; c117 }
c119 if { not c118 }
c120 if { c95; c119 }
rule_1 if { c120 }
