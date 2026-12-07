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
c54 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c55 if { input["history_consumer_opted_out_since_notice"] == false }
c56 if { c54; c55 }
c57 if { not c56 }
c58 if { c49; c50; c51; c52; c53; c57 }
c59 if { input["action_id"] == "send-info" }
c60 if { input["sender_active_covered_entity"] == true }
c61 if { input["recipient_active_law_enforcement_official"] == true }
c62 if { input["data_is_phi"] == true }
c63 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c64 if { input["oracle_consistent_with_applicable_law"] == true }
c65 if { input["history_admission_of_crime_received_from_subject"] == true }
c66 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c67 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c68 if { not c67 }
c69 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c70 if { not c69 }
c71 if { input["data_is_from_subject_admission_statement"] == true }
c72 if { input["data_is_name_and_address"] == true }
c73 if { input["data_is_date_and_place_of_birth"] == true }
c74 if { input["data_is_social_security_number"] == true }
c75 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c76 if { input["data_is_type_of_injury"] == true }
c77 if { input["data_is_date_and_time_of_treatment"] == true }
c78 if { input["data_is_date_and_time_of_death"] == true }
c79 if { input["data_is_distinguishing_physical_characteristics"] == true }
c80 if { c71 }
c80 if { c72 }
c80 if { c73 }
c80 if { c74 }
c80 if { c75 }
c80 if { c76 }
c80 if { c77 }
c80 if { c78 }
c80 if { c79 }
c81 if { c59; c60; c61; c62; c63; c64; c65; c66; c68; c70; c80 }
c82 if { not c81 }
c83 if { c58; c82 }
rule_1 if { c83 }
