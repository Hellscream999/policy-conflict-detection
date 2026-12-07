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
c17 if { input["data_is_npi"] == true }
c18 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c19 if { input["history_consumer_opted_out_since_notice"] == false }
c20 if { c18; c19 }
c21 if { not c20 }
c22 if { c13; c14; c15; c16; c17; c21 }
c23 if { not c22 }
c24 if { c12; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c31 if { input["history_consumer_opted_out_since_notice"] == false }
c32 if { c30; c31 }
c33 if { not c32 }
c34 if { c25; c26; c27; c28; c29; c33 }
rule_1 if { c34 }
