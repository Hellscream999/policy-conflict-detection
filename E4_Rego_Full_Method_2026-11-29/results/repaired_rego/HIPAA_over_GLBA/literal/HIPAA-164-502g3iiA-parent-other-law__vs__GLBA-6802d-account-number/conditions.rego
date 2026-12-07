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
c14 if { input["data_is_account_number"] == true }
c15 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c16 if { input["recipient_active_consumer_reporting_agency"] == false }
c17 if { c10; c11; c12; c13; c14; c15; c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_parent_of_subject"] == true }
c21 if { input["recipient_active_guardian_of_subject"] == true }
c22 if { input["recipient_active_in_loco_parentis_of_subject"] == true }
c23 if { c20 }
c23 if { c21 }
c23 if { c22 }
c24 if { input["data_is_phi"] == true }
c25 if { input["oracle_permitted_by_other_law"] == true }
c26 if { c18; c19; c23; c24; c25 }
c27 if { not c26 }
c28 if { c17; c27 }
rule_1 if { c28 }
