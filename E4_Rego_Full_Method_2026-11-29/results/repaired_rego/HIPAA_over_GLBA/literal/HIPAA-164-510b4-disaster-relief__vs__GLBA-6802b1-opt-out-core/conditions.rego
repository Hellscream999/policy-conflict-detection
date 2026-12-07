package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c6 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c7 if { not c6 }
c8 if { input["oracle_subject_present_or_available"] == true }
c9 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c10 if { c8; c9 }
c11 if { not c10 }
c12 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c13 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c14 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c15 if { c11 }
c15 if { c12 }
c15 if { c13 }
c15 if { c14 }
c16 if { input["oracle_subject_present_or_available"] == true }
c17 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c18 if { c16; c17 }
c19 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c20 if { input["oracle_relevant_to_recipient_involvement"] == true }
c21 if { c19; c20 }
c22 if { c18 }
c22 if { c21 }
c23 if { c15; c22 }
c24 if { c7 }
c24 if { c23 }
c25 if { c1; c2; c3; c4; c5; c24 }
rule_0 if { c25 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_financial_institution"] == true }
c28 if { input["recipient_active_affiliate_of_sender"] == false }
c29 if { input["subject_holds_consumer_of_sender"] == true }
c30 if { input["data_is_npi"] == true }
c31 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c32 if { input["history_consumer_opted_out_since_notice"] == false }
c33 if { c31; c32 }
c34 if { not c33 }
c35 if { c26; c27; c28; c29; c30; c34 }
c36 if { input["action_id"] == "send-info" }
c37 if { input["sender_active_covered_entity"] == true }
c38 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c39 if { input["data_is_phi"] == true }
c40 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c41 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c42 if { not c41 }
c43 if { input["oracle_subject_present_or_available"] == true }
c44 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c45 if { c43; c44 }
c46 if { not c45 }
c47 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c48 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c49 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c50 if { c46 }
c50 if { c47 }
c50 if { c48 }
c50 if { c49 }
c51 if { input["oracle_subject_present_or_available"] == true }
c52 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c53 if { c51; c52 }
c54 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c55 if { input["oracle_relevant_to_recipient_involvement"] == true }
c56 if { c54; c55 }
c57 if { c53 }
c57 if { c56 }
c58 if { c50; c57 }
c59 if { c42 }
c59 if { c58 }
c60 if { c36; c37; c38; c39; c40; c59 }
c61 if { not c60 }
c62 if { c35; c61 }
rule_1 if { c62 }
