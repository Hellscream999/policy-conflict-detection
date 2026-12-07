package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c3 if { c1; c2 }
c4 if { input["action_id"] == "send-info" }
c5 if { input["sender_active_financial_institution"] == true }
c6 if { input["recipient_active_affiliate_of_sender"] == false }
c7 if { input["subject_holds_consumer_of_sender"] == true }
c8 if { input["data_is_account_number"] == true }
c9 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c10 if { input["recipient_active_consumer_reporting_agency"] == false }
c11 if { c4; c5; c6; c7; c8; c9; c10 }
c12 if { not c11 }
c13 if { c3; c12 }
rule_0 if { c13 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_financial_institution"] == true }
c16 if { input["recipient_active_affiliate_of_sender"] == false }
c17 if { input["subject_holds_consumer_of_sender"] == true }
c18 if { input["data_is_account_number"] == true }
c19 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c20 if { input["recipient_active_consumer_reporting_agency"] == false }
c21 if { c14; c15; c16; c17; c18; c19; c20 }
rule_1 if { c21 }
