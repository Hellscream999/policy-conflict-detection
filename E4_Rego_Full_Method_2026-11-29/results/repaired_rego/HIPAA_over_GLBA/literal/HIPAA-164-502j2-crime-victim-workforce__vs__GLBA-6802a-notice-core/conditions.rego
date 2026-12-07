package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c3 if { input["sender_active_victim_of_crime"] == true }
c4 if { input["recipient_active_law_enforcement_official"] == true }
c5 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c6 if { input["data_is_info_164_512f2i"] == true }
c7 if { c1; c2; c3; c4; c5; c6 }
rule_0 if { c7 }
c8 if { input["action_id"] == "send-info" }
c9 if { input["sender_active_financial_institution"] == true }
c10 if { input["recipient_active_affiliate_of_sender"] == false }
c11 if { input["subject_holds_consumer_of_sender"] == true }
c12 if { input["data_is_npi"] == true }
c13 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c14 if { not c13 }
c15 if { c8; c9; c10; c11; c12; c14 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c18 if { input["sender_active_victim_of_crime"] == true }
c19 if { input["recipient_active_law_enforcement_official"] == true }
c20 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c21 if { input["data_is_info_164_512f2i"] == true }
c22 if { c16; c17; c18; c19; c20; c21 }
c23 if { not c22 }
c24 if { c15; c23 }
rule_1 if { c24 }
