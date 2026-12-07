package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_personal_representative_of_subject"] == true }
c3 if { input["recipient_is_subject"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["data_is_phi"] == true }
c6 if { c0; c1; c4; c5 }
c7 if { not c6 }
c8 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_covered_entity"] == true }
c12 if { input["recipient_active_personal_representative_of_subject"] == true }
c13 if { input["recipient_is_subject"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["data_is_phi"] == true }
c16 if { c10; c11; c14; c15 }
rule_0 if { c16 }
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
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_covered_entity"] == true }
c29 if { input["recipient_active_personal_representative_of_subject"] == true }
c30 if { input["recipient_is_subject"] == true }
c31 if { c29 }
c31 if { c30 }
c32 if { input["data_is_phi"] == true }
c33 if { c27; c28; c31; c32 }
c34 if { not c33 }
c35 if { c26; c34 }
rule_1 if { c35 }
