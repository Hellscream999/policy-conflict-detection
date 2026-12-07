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
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_account_number"] == true }
c21 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c22 if { input["recipient_active_consumer_reporting_agency"] == false }
c23 if { c16; c17; c18; c19; c20; c21; c22 }
c24 if { not c23 }
c25 if { c15; c24 }
rule_0 if { c25 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_financial_institution"] == true }
c28 if { input["recipient_active_affiliate_of_sender"] == false }
c29 if { input["subject_holds_consumer_of_sender"] == true }
c30 if { input["data_is_account_number"] == true }
c31 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c32 if { input["recipient_active_consumer_reporting_agency"] == false }
c33 if { c26; c27; c28; c29; c30; c31; c32 }
rule_1 if { c33 }
