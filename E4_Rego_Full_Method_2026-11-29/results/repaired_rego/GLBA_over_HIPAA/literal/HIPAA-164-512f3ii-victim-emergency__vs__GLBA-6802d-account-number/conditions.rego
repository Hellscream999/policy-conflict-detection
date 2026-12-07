package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["subject_holds_victim_of_crime"] == true }
c5 if { input["subject_holds_suspected_victim_of_crime"] == true }
c6 if { c4 }
c6 if { c5 }
c7 if { input["data_is_phi"] == true }
c8 if { input["purpose_is_law_enforcement"] == true }
c9 if { input["history_request_received_from_recipient"] == true }
c10 if { input["subject_holds_emergency_circumstance"] == true }
c11 if { input["oracle_recipient_represents_needed_to_determine_crime"] == true }
c12 if { input["oracle_recipient_represents_not_used_against_victim"] == true }
c13 if { input["oracle_recipient_represents_activity_hurt_by_waiting"] == true }
c14 if { input["oracle_believes_in_best_interest_of_subject"] == true }
c15 if { c1; c2; c3; c6; c7; c8; c9; c10; c11; c12; c13; c14 }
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
