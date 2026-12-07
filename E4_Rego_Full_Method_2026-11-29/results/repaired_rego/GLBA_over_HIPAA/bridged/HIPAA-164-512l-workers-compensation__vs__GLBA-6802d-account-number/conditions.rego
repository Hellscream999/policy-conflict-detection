package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["data_is_phi"] == true }
c3 if { input["oracle_authorized_and_necessary_for_workers_compensation"] == true }
c4 if { c0; c1; c2; c3 }
c5 if { not c4 }
c6 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c7 if { c5 }
c7 if { c6 }
c8 if { input["action_id"] == "send-info" }
c9 if { input["sender_active_covered_entity"] == true }
c10 if { input["data_is_phi"] == true }
c11 if { input["oracle_authorized_and_necessary_for_workers_compensation"] == true }
c12 if { c8; c9; c10; c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_account_number"] == true }
c18 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c19 if { input["recipient_active_consumer_reporting_agency"] == false }
c20 if { c13; c14; c15; c16; c17; c18; c19 }
c21 if { not c20 }
c22 if { c12; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_account_number"] == true }
c28 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c29 if { input["recipient_active_consumer_reporting_agency"] == false }
c30 if { c23; c24; c25; c26; c27; c28; c29 }
rule_1 if { c30 }
