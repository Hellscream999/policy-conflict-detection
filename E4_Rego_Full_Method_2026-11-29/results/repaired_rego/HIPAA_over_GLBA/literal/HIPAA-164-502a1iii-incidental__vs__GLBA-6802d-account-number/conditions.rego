package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c3 if { c1; c2 }
rule_0 if { c3 }
c4 if { input["action_id"] == "send-info" }
c5 if { input["sender_active_financial_institution"] == true }
c6 if { input["recipient_active_affiliate_of_sender"] == false }
c7 if { input["subject_holds_consumer_of_sender"] == true }
c8 if { input["data_is_account_number"] == true }
c9 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c10 if { input["recipient_active_consumer_reporting_agency"] == false }
c11 if { c4; c5; c6; c7; c8; c9; c10 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c14 if { c12; c13 }
c15 if { not c14 }
c16 if { c11; c15 }
rule_1 if { c16 }
