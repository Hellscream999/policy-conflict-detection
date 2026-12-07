package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c2 if { input["sender_active_victim_of_crime"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c5 if { input["data_is_info_164_512f2i"] == true }
c6 if { c0; c1; c2; c3; c4; c5 }
c7 if { not c6 }
c8 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c12 if { input["sender_active_victim_of_crime"] == true }
c13 if { input["recipient_active_law_enforcement_official"] == true }
c14 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c15 if { input["data_is_info_164_512f2i"] == true }
c16 if { c10; c11; c12; c13; c14; c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_financial_institution"] == true }
c19 if { input["recipient_active_affiliate_of_sender"] == false }
c20 if { input["subject_holds_consumer_of_sender"] == true }
c21 if { input["data_is_npi"] == true }
c22 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c23 if { input["history_consumer_opted_out_since_notice"] == false }
c24 if { c22; c23 }
c25 if { not c24 }
c26 if { c17; c18; c19; c20; c21; c25 }
c27 if { not c26 }
c28 if { c16; c27 }
rule_0 if { c28 }
c29 if { input["action_id"] == "send-info" }
c30 if { input["sender_active_financial_institution"] == true }
c31 if { input["recipient_active_affiliate_of_sender"] == false }
c32 if { input["subject_holds_consumer_of_sender"] == true }
c33 if { input["data_is_npi"] == true }
c34 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c35 if { input["history_consumer_opted_out_since_notice"] == false }
c36 if { c34; c35 }
c37 if { not c36 }
c38 if { c29; c30; c31; c32; c33; c37 }
rule_1 if { c38 }
