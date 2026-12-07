package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_organ_procurement_organization"] == true }
c4 if { input["recipient_active_organ_eye_tissue_banking_or_transplant"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_facilitate_organ_eye_tissue_donation"] == true }
c8 if { c1; c2; c5; c6; c7 }
rule_0 if { c8 }
c9 if { input["action_id"] == "send-info" }
c10 if { input["sender_active_financial_institution"] == true }
c11 if { input["recipient_active_affiliate_of_sender"] == false }
c12 if { input["subject_holds_consumer_of_sender"] == true }
c13 if { input["data_is_npi"] == true }
c14 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c15 if { input["history_consumer_opted_out_since_notice"] == false }
c16 if { c14; c15 }
c17 if { not c16 }
c18 if { c9; c10; c11; c12; c13; c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_covered_entity"] == true }
c21 if { input["recipient_active_organ_procurement_organization"] == true }
c22 if { input["recipient_active_organ_eye_tissue_banking_or_transplant"] == true }
c23 if { c21 }
c23 if { c22 }
c24 if { input["data_is_phi"] == true }
c25 if { input["purpose_is_facilitate_organ_eye_tissue_donation"] == true }
c26 if { c19; c20; c23; c24; c25 }
c27 if { not c26 }
c28 if { c18; c27 }
rule_1 if { c28 }
