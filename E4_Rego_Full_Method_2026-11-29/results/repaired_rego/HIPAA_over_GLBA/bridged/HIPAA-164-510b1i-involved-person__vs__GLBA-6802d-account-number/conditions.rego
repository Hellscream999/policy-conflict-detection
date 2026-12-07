package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_family_member_of_subject"] == true }
c3 if { input["recipient_active_relative_of_subject"] == true }
c4 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c5 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c6 if { c2 }
c6 if { c3 }
c6 if { c4 }
c6 if { c5 }
c7 if { input["data_is_phi"] == true }
c8 if { input["oracle_relevant_to_recipient_involvement"] == true }
c9 if { c0; c1; c6; c7; c8 }
c10 if { not c9 }
c11 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c12 if { c10 }
c12 if { c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_covered_entity"] == true }
c15 if { input["recipient_active_family_member_of_subject"] == true }
c16 if { input["recipient_active_relative_of_subject"] == true }
c17 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c18 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c19 if { c15 }
c19 if { c16 }
c19 if { c17 }
c19 if { c18 }
c20 if { input["data_is_phi"] == true }
c21 if { input["oracle_relevant_to_recipient_involvement"] == true }
c22 if { c13; c14; c19; c20; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_account_number"] == true }
c28 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c29 if { input["recipient_active_consumer_reporting_agency"] == false }
c30 if { c23; c24; c25; c26; c27; c28; c29 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["recipient_active_family_member_of_subject"] == true }
c34 if { input["recipient_active_relative_of_subject"] == true }
c35 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c36 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c37 if { c33 }
c37 if { c34 }
c37 if { c35 }
c37 if { c36 }
c38 if { input["data_is_phi"] == true }
c39 if { input["oracle_relevant_to_recipient_involvement"] == true }
c40 if { c31; c32; c37; c38; c39 }
c41 if { not c40 }
c42 if { c30; c41 }
rule_1 if { c42 }
