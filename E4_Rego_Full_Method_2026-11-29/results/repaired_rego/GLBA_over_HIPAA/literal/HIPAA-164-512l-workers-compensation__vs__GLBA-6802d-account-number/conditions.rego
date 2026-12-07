package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["oracle_authorized_and_necessary_for_workers_compensation"] == true }
c5 if { c1; c2; c3; c4 }
c6 if { input["action_id"] == "send-info" }
c7 if { input["sender_active_financial_institution"] == true }
c8 if { input["recipient_active_affiliate_of_sender"] == false }
c9 if { input["subject_holds_consumer_of_sender"] == true }
c10 if { input["data_is_account_number"] == true }
c11 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c12 if { input["recipient_active_consumer_reporting_agency"] == false }
c13 if { c6; c7; c8; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { c5; c14 }
rule_0 if { c15 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_account_number"] == true }
c21 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c22 if { input["recipient_active_consumer_reporting_agency"] == false }
c23 if { c16; c17; c18; c19; c20; c21; c22 }
rule_1 if { c23 }
