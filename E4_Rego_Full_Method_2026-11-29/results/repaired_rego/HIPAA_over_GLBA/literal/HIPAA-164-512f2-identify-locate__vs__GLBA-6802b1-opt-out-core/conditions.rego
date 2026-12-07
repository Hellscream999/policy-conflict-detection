package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_name_and_address"] == true }
c5 if { input["data_is_date_and_place_of_birth"] == true }
c6 if { input["data_is_social_security_number"] == true }
c7 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c8 if { input["data_is_type_of_injury"] == true }
c9 if { input["data_is_date_and_time_of_treatment"] == true }
c10 if { input["data_is_date_and_time_of_death"] == true }
c11 if { input["data_is_distinguishing_physical_characteristics"] == true }
c12 if { c4 }
c12 if { c5 }
c12 if { c6 }
c12 if { c7 }
c12 if { c8 }
c12 if { c9 }
c12 if { c10 }
c12 if { c11 }
c13 if { input["purpose_is_law_enforcement_identify_or_locate_subject"] == true }
c14 if { input["history_request_received_from_recipient"] == true }
c15 if { c1; c2; c3; c12; c13; c14 }
rule_0 if { c15 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_npi"] == true }
c21 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c22 if { input["history_consumer_opted_out_since_notice"] == false }
c23 if { c21; c22 }
c24 if { not c23 }
c25 if { c16; c17; c18; c19; c20; c24 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_covered_entity"] == true }
c28 if { input["recipient_active_law_enforcement_official"] == true }
c29 if { input["data_is_name_and_address"] == true }
c30 if { input["data_is_date_and_place_of_birth"] == true }
c31 if { input["data_is_social_security_number"] == true }
c32 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c33 if { input["data_is_type_of_injury"] == true }
c34 if { input["data_is_date_and_time_of_treatment"] == true }
c35 if { input["data_is_date_and_time_of_death"] == true }
c36 if { input["data_is_distinguishing_physical_characteristics"] == true }
c37 if { c29 }
c37 if { c30 }
c37 if { c31 }
c37 if { c32 }
c37 if { c33 }
c37 if { c34 }
c37 if { c35 }
c37 if { c36 }
c38 if { input["purpose_is_law_enforcement_identify_or_locate_subject"] == true }
c39 if { input["history_request_received_from_recipient"] == true }
c40 if { c26; c27; c28; c37; c38; c39 }
c41 if { not c40 }
c42 if { c25; c41 }
rule_1 if { c42 }
