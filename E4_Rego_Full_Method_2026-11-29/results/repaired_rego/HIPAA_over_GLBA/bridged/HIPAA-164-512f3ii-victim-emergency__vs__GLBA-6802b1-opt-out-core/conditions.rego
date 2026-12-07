package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["subject_holds_victim_of_crime"] == true }
c4 if { input["subject_holds_suspected_victim_of_crime"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_law_enforcement"] == true }
c8 if { input["history_request_received_from_recipient"] == true }
c9 if { input["subject_holds_emergency_circumstance"] == true }
c10 if { input["oracle_recipient_represents_needed_to_determine_crime"] == true }
c11 if { input["oracle_recipient_represents_not_used_against_victim"] == true }
c12 if { input["oracle_recipient_represents_activity_hurt_by_waiting"] == true }
c13 if { input["oracle_believes_in_best_interest_of_subject"] == true }
c14 if { c0; c1; c2; c5; c6; c7; c8; c9; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c17 if { c15 }
c17 if { c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_law_enforcement_official"] == true }
c21 if { input["subject_holds_victim_of_crime"] == true }
c22 if { input["subject_holds_suspected_victim_of_crime"] == true }
c23 if { c21 }
c23 if { c22 }
c24 if { input["data_is_phi"] == true }
c25 if { input["purpose_is_law_enforcement"] == true }
c26 if { input["history_request_received_from_recipient"] == true }
c27 if { input["subject_holds_emergency_circumstance"] == true }
c28 if { input["oracle_recipient_represents_needed_to_determine_crime"] == true }
c29 if { input["oracle_recipient_represents_not_used_against_victim"] == true }
c30 if { input["oracle_recipient_represents_activity_hurt_by_waiting"] == true }
c31 if { input["oracle_believes_in_best_interest_of_subject"] == true }
c32 if { c18; c19; c20; c23; c24; c25; c26; c27; c28; c29; c30; c31 }
rule_0 if { c32 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_financial_institution"] == true }
c35 if { input["recipient_active_affiliate_of_sender"] == false }
c36 if { input["subject_holds_consumer_of_sender"] == true }
c37 if { input["data_is_npi"] == true }
c38 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c39 if { input["history_consumer_opted_out_since_notice"] == false }
c40 if { c38; c39 }
c41 if { not c40 }
c42 if { c33; c34; c35; c36; c37; c41 }
c43 if { input["action_id"] == "send-info" }
c44 if { input["sender_active_covered_entity"] == true }
c45 if { input["recipient_active_law_enforcement_official"] == true }
c46 if { input["subject_holds_victim_of_crime"] == true }
c47 if { input["subject_holds_suspected_victim_of_crime"] == true }
c48 if { c46 }
c48 if { c47 }
c49 if { input["data_is_phi"] == true }
c50 if { input["purpose_is_law_enforcement"] == true }
c51 if { input["history_request_received_from_recipient"] == true }
c52 if { input["subject_holds_emergency_circumstance"] == true }
c53 if { input["oracle_recipient_represents_needed_to_determine_crime"] == true }
c54 if { input["oracle_recipient_represents_not_used_against_victim"] == true }
c55 if { input["oracle_recipient_represents_activity_hurt_by_waiting"] == true }
c56 if { input["oracle_believes_in_best_interest_of_subject"] == true }
c57 if { c43; c44; c45; c48; c49; c50; c51; c52; c53; c54; c55; c56 }
c58 if { not c57 }
c59 if { c42; c58 }
rule_1 if { c59 }
