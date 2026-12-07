package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_family_member_of_subject"] == true }
c4 if { input["recipient_active_relative_of_subject"] == true }
c5 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c6 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c7 if { c3 }
c7 if { c4 }
c7 if { c5 }
c7 if { c6 }
c8 if { input["data_is_phi"] == true }
c9 if { input["oracle_relevant_to_recipient_involvement"] == true }
c10 if { c1; c2; c7; c8; c9 }
rule_0 if { c10 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_npi"] == true }
c16 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c17 if { input["history_consumer_opted_out_since_notice"] == false }
c18 if { c16; c17 }
c19 if { not c18 }
c20 if { c11; c12; c13; c14; c15; c19 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_covered_entity"] == true }
c23 if { input["recipient_active_family_member_of_subject"] == true }
c24 if { input["recipient_active_relative_of_subject"] == true }
c25 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c26 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c27 if { c23 }
c27 if { c24 }
c27 if { c25 }
c27 if { c26 }
c28 if { input["data_is_phi"] == true }
c29 if { input["oracle_relevant_to_recipient_involvement"] == true }
c30 if { c21; c22; c27; c28; c29 }
c31 if { not c30 }
c32 if { c20; c31 }
rule_1 if { c32 }
