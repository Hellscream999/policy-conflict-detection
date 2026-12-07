package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c2 if { c0; c1 }
c3 if { not c2 }
c4 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["action_id"] == "send-info" }
c7 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c8 if { c6; c7 }
c9 if { input["action_id"] == "send-info" }
c10 if { input["sender_active_financial_institution"] == true }
c11 if { input["recipient_active_affiliate_of_sender"] == false }
c12 if { input["subject_holds_consumer_of_sender"] == true }
c13 if { input["data_is_account_number"] == true }
c14 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c15 if { input["recipient_active_consumer_reporting_agency"] == false }
c16 if { c9; c10; c11; c12; c13; c14; c15 }
c17 if { not c16 }
c18 if { c8; c17 }
rule_0 if { c18 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_financial_institution"] == true }
c21 if { input["recipient_active_affiliate_of_sender"] == false }
c22 if { input["subject_holds_consumer_of_sender"] == true }
c23 if { input["data_is_account_number"] == true }
c24 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c25 if { input["recipient_active_consumer_reporting_agency"] == false }
c26 if { c19; c20; c21; c22; c23; c24; c25 }
rule_1 if { c26 }
