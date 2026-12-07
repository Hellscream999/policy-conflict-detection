package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_parent_of_subject"] == true }
c4 if { input["recipient_active_guardian_of_subject"] == true }
c5 if { input["recipient_active_in_loco_parentis_of_subject"] == true }
c6 if { c3 }
c6 if { c4 }
c6 if { c5 }
c7 if { input["data_is_phi"] == true }
c8 if { input["oracle_permitted_by_other_law"] == true }
c9 if { c1; c2; c6; c7; c8 }
rule_0 if { c9 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_financial_institution"] == true }
c12 if { input["recipient_active_affiliate_of_sender"] == false }
c13 if { input["subject_holds_consumer_of_sender"] == true }
c14 if { input["data_is_npi"] == true }
c15 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c16 if { input["history_consumer_opted_out_since_notice"] == false }
c17 if { c15; c16 }
c18 if { not c17 }
c19 if { c10; c11; c12; c13; c14; c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_covered_entity"] == true }
c22 if { input["recipient_active_parent_of_subject"] == true }
c23 if { input["recipient_active_guardian_of_subject"] == true }
c24 if { input["recipient_active_in_loco_parentis_of_subject"] == true }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { input["data_is_phi"] == true }
c27 if { input["oracle_permitted_by_other_law"] == true }
c28 if { c20; c21; c25; c26; c27 }
c29 if { not c28 }
c30 if { c19; c29 }
rule_1 if { c30 }
