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
c38 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c39 if { input["history_consumer_opted_out_since_notice"] == false }
c40 if { c38; c39 }
c41 if { not c40 }
c42 if { c33; c34; c35; c36; c37; c41 }
c43 if { input["action_id"] == "send-info" }
c44 if { input["sender_active_covered_entity"] == true }
c45 if { input["recipient_active_law_enforcement_official"] == true }
c46 if { input["data_is_name_and_address"] == true }
c47 if { input["data_is_date_and_place_of_birth"] == true }
c48 if { input["data_is_social_security_number"] == true }
c49 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c50 if { input["data_is_type_of_injury"] == true }
c51 if { input["data_is_date_and_time_of_treatment"] == true }
c52 if { input["data_is_date_and_time_of_death"] == true }
c53 if { input["data_is_distinguishing_physical_characteristics"] == true }
c54 if { c46 }
c54 if { c47 }
c54 if { c48 }
c54 if { c49 }
c54 if { c50 }
c54 if { c51 }
c54 if { c52 }
c54 if { c53 }
c55 if { input["purpose_is_law_enforcement_identify_or_locate_subject"] == true }
c56 if { input["history_request_received_from_recipient"] == true }
c57 if { c43; c44; c45; c54; c55; c56 }
c58 if { not c57 }
c59 if { c42; c58 }
rule_1 if { c59 }
