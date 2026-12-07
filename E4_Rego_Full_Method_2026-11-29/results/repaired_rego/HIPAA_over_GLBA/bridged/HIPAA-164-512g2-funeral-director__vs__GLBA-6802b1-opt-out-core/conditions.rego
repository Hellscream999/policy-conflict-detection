package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_funeral_director"] == true }
c3 if { input["subject_holds_deceased"] == true }
c4 if { input["history_subject_dies_within_reasonable_time"] == true }
c5 if { input["oracle_early_disclosure_necessary"] == true }
c6 if { c4; c5 }
c7 if { c3 }
c7 if { c6 }
c8 if { input["data_is_phi"] == true }
c9 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c10 if { input["oracle_necessary_for_duties"] == true }
c11 if { c0; c1; c2; c7; c8; c9; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_active_funeral_director"] == true }
c18 if { input["subject_holds_deceased"] == true }
c19 if { input["history_subject_dies_within_reasonable_time"] == true }
c20 if { input["oracle_early_disclosure_necessary"] == true }
c21 if { c19; c20 }
c22 if { c18 }
c22 if { c21 }
c23 if { input["data_is_phi"] == true }
c24 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c25 if { input["oracle_necessary_for_duties"] == true }
c26 if { c15; c16; c17; c22; c23; c24; c25 }
rule_0 if { c26 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c33 if { input["history_consumer_opted_out_since_notice"] == false }
c34 if { c32; c33 }
c35 if { not c34 }
c36 if { c27; c28; c29; c30; c31; c35 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_covered_entity"] == true }
c39 if { input["recipient_active_funeral_director"] == true }
c40 if { input["subject_holds_deceased"] == true }
c41 if { input["history_subject_dies_within_reasonable_time"] == true }
c42 if { input["oracle_early_disclosure_necessary"] == true }
c43 if { c41; c42 }
c44 if { c40 }
c44 if { c43 }
c45 if { input["data_is_phi"] == true }
c46 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c47 if { input["oracle_necessary_for_duties"] == true }
c48 if { c37; c38; c39; c44; c45; c46; c47 }
c49 if { not c48 }
c50 if { c36; c49 }
rule_1 if { c50 }
