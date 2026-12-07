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
c10 if { input["history_agreement_received_from_subject"] == true }
c11 if { c1; c2; c3; c6; c7; c8; c9; c10 }
rule_0 if { c11 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_npi"] == true }
c17 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c18 if { input["history_consumer_opted_out_since_notice"] == false }
c19 if { c17; c18 }
c20 if { not c19 }
c21 if { c12; c13; c14; c15; c16; c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_covered_entity"] == true }
c24 if { input["recipient_active_law_enforcement_official"] == true }
c25 if { input["subject_holds_victim_of_crime"] == true }
c26 if { input["subject_holds_suspected_victim_of_crime"] == true }
c27 if { c25 }
c27 if { c26 }
c28 if { input["data_is_phi"] == true }
c29 if { input["purpose_is_law_enforcement"] == true }
c30 if { input["history_request_received_from_recipient"] == true }
c31 if { input["history_agreement_received_from_subject"] == true }
c32 if { c22; c23; c24; c27; c28; c29; c30; c31 }
c33 if { not c32 }
c34 if { c21; c33 }
rule_1 if { c34 }
