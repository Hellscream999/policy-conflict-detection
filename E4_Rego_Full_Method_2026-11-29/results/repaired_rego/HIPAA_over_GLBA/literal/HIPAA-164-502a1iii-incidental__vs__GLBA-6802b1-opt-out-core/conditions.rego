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
c8 if { input["data_is_npi"] == true }
c9 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c10 if { input["history_consumer_opted_out_since_notice"] == false }
c11 if { c9; c10 }
c12 if { not c11 }
c13 if { c4; c5; c6; c7; c8; c12 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["oracle_incident_to_permitted_use_or_disclosure"] == true }
c16 if { c14; c15 }
c17 if { not c16 }
c18 if { c13; c17 }
rule_1 if { c18 }
