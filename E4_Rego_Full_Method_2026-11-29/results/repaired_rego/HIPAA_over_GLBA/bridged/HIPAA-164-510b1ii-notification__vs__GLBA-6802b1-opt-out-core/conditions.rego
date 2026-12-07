package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_family_member_of_subject"] == true }
c3 if { input["recipient_active_personal_representative_of_subject"] == true }
c4 if { input["recipient_active_responsible_for_care_of_subject"] == true }
c5 if { c2 }
c5 if { c3 }
c5 if { c4 }
c6 if { input["data_is_location_condition_or_death"] == true }
c7 if { input["purpose_is_notification_164_510b"] == true }
c8 if { c5; c6; c7 }
c9 if { input["data_is_phi"] == true }
c10 if { input["purpose_is_assist_notification_164_510b"] == true }
c11 if { c9; c10 }
c12 if { c8 }
c12 if { c11 }
c13 if { c0; c1; c12 }
c14 if { not c13 }
c15 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c16 if { c14 }
c16 if { c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_covered_entity"] == true }
c19 if { input["recipient_active_family_member_of_subject"] == true }
c20 if { input["recipient_active_personal_representative_of_subject"] == true }
c21 if { input["recipient_active_responsible_for_care_of_subject"] == true }
c22 if { c19 }
c22 if { c20 }
c22 if { c21 }
c23 if { input["data_is_location_condition_or_death"] == true }
c24 if { input["purpose_is_notification_164_510b"] == true }
c25 if { c22; c23; c24 }
c26 if { input["data_is_phi"] == true }
c27 if { input["purpose_is_assist_notification_164_510b"] == true }
c28 if { c26; c27 }
c29 if { c25 }
c29 if { c28 }
c30 if { c17; c18; c29 }
rule_0 if { c30 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_financial_institution"] == true }
c33 if { input["recipient_active_affiliate_of_sender"] == false }
c34 if { input["subject_holds_consumer_of_sender"] == true }
c35 if { input["data_is_npi"] == true }
c36 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c37 if { input["history_consumer_opted_out_since_notice"] == false }
c38 if { c36; c37 }
c39 if { not c38 }
c40 if { c31; c32; c33; c34; c35; c39 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_covered_entity"] == true }
c43 if { input["recipient_active_family_member_of_subject"] == true }
c44 if { input["recipient_active_personal_representative_of_subject"] == true }
c45 if { input["recipient_active_responsible_for_care_of_subject"] == true }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { input["data_is_location_condition_or_death"] == true }
c48 if { input["purpose_is_notification_164_510b"] == true }
c49 if { c46; c47; c48 }
c50 if { input["data_is_phi"] == true }
c51 if { input["purpose_is_assist_notification_164_510b"] == true }
c52 if { c50; c51 }
c53 if { c49 }
c53 if { c52 }
c54 if { c41; c42; c53 }
c55 if { not c54 }
c56 if { c40; c55 }
rule_1 if { c56 }
