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
c33 if { c24; c25; c26; c27; c28; c32 }
c34 if { input["action_id"] == "send-info" }
c35 if { input["sender_active_covered_entity"] == true }
c36 if { input["recipient_active_law_enforcement_official"] == true }
c37 if { input["data_is_phi"] == true }
c38 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c39 if { input["oracle_consistent_with_applicable_law"] == true }
c40 if { input["history_admission_of_crime_received_from_subject"] == true }
c41 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c42 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c43 if { not c42 }
c44 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c45 if { not c44 }
c46 if { input["data_is_from_subject_admission_statement"] == true }
c47 if { input["data_is_name_and_address"] == true }
c48 if { input["data_is_date_and_place_of_birth"] == true }
c49 if { input["data_is_social_security_number"] == true }
c50 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c51 if { input["data_is_type_of_injury"] == true }
c52 if { input["data_is_date_and_time_of_treatment"] == true }
c53 if { input["data_is_date_and_time_of_death"] == true }
c54 if { input["data_is_distinguishing_physical_characteristics"] == true }
c55 if { c46 }
c55 if { c47 }
c55 if { c48 }
c55 if { c49 }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { c34; c35; c36; c37; c38; c39; c40; c41; c43; c45; c55 }
c57 if { not c56 }
c58 if { c33; c57 }
rule_1 if { c58 }
