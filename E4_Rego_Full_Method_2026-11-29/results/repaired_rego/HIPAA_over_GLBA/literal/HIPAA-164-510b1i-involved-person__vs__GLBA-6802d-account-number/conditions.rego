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
c15 if { input["data_is_account_number"] == true }
c16 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c17 if { input["recipient_active_consumer_reporting_agency"] == false }
c18 if { c11; c12; c13; c14; c15; c16; c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_covered_entity"] == true }
c21 if { input["recipient_active_family_member_of_subject"] == true }
c22 if { input["recipient_active_relative_of_subject"] == true }
c23 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c24 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c25 if { c21 }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { input["data_is_phi"] == true }
c27 if { input["oracle_relevant_to_recipient_involvement"] == true }
c28 if { c19; c20; c25; c26; c27 }
c29 if { not c28 }
c30 if { c18; c29 }
rule_1 if { c30 }
