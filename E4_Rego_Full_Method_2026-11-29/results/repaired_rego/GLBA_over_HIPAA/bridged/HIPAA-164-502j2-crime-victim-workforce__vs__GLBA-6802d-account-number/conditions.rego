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
c21 if { input["data_is_account_number"] == true }
c22 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c23 if { input["recipient_active_consumer_reporting_agency"] == false }
c24 if { c17; c18; c19; c20; c21; c22; c23 }
c25 if { not c24 }
c26 if { c16; c25 }
rule_0 if { c26 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_account_number"] == true }
c32 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c33 if { input["recipient_active_consumer_reporting_agency"] == false }
c34 if { c27; c28; c29; c30; c31; c32; c33 }
rule_1 if { c34 }
