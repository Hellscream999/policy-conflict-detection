package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_family_member_of_subject"] == true }
c4 if { input["recipient_active_personal_representative_of_subject"] == true }
c5 if { input["recipient_active_responsible_for_care_of_subject"] == true }
c6 if { c3 }
c6 if { c4 }
c6 if { c5 }
c7 if { input["data_is_location_condition_or_death"] == true }
c8 if { input["purpose_is_notification_164_510b"] == true }
c9 if { c6; c7; c8 }
c10 if { input["data_is_phi"] == true }
c11 if { input["purpose_is_assist_notification_164_510b"] == true }
c12 if { c10; c11 }
c13 if { c9 }
c13 if { c12 }
c14 if { c1; c2; c13 }
rule_0 if { c14 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_financial_institution"] == true }
c17 if { input["recipient_active_affiliate_of_sender"] == false }
c18 if { input["subject_holds_consumer_of_sender"] == true }
c19 if { input["data_is_npi"] == true }
c20 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c21 if { input["history_consumer_opted_out_since_notice"] == false }
c22 if { c20; c21 }
c23 if { not c22 }
c24 if { c15; c16; c17; c18; c19; c23 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_covered_entity"] == true }
c27 if { input["recipient_active_family_member_of_subject"] == true }
c28 if { input["recipient_active_personal_representative_of_subject"] == true }
c29 if { input["recipient_active_responsible_for_care_of_subject"] == true }
c30 if { c27 }
c30 if { c28 }
c30 if { c29 }
c31 if { input["data_is_location_condition_or_death"] == true }
c32 if { input["purpose_is_notification_164_510b"] == true }
c33 if { c30; c31; c32 }
c34 if { input["data_is_phi"] == true }
c35 if { input["purpose_is_assist_notification_164_510b"] == true }
c36 if { c34; c35 }
c37 if { c33 }
c37 if { c36 }
c38 if { c25; c26; c37 }
c39 if { not c38 }
c40 if { c24; c39 }
rule_1 if { c40 }
