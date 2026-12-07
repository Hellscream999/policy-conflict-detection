package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c5 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c6 if { not c5 }
c7 if { input["oracle_subject_present_or_available"] == true }
c8 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c9 if { c7; c8 }
c10 if { not c9 }
c11 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c12 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c13 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c14 if { c10 }
c14 if { c11 }
c14 if { c12 }
c14 if { c13 }
c15 if { input["oracle_subject_present_or_available"] == true }
c16 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c17 if { c15; c16 }
c18 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c19 if { input["oracle_relevant_to_recipient_involvement"] == true }
c20 if { c18; c19 }
c21 if { c17 }
c21 if { c20 }
c22 if { c14; c21 }
c23 if { c6 }
c23 if { c22 }
c24 if { c0; c1; c2; c3; c4; c23 }
c25 if { not c24 }
c26 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c27 if { c25 }
c27 if { c26 }
c28 if { input["action_id"] == "send-info" }
c29 if { input["sender_active_covered_entity"] == true }
c30 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c31 if { input["data_is_phi"] == true }
c32 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c33 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c34 if { not c33 }
c35 if { input["oracle_subject_present_or_available"] == true }
c36 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c37 if { c35; c36 }
c38 if { not c37 }
c39 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c40 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c41 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c42 if { c38 }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { input["oracle_subject_present_or_available"] == true }
c44 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c45 if { c43; c44 }
c46 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c47 if { input["oracle_relevant_to_recipient_involvement"] == true }
c48 if { c46; c47 }
c49 if { c45 }
c49 if { c48 }
c50 if { c42; c49 }
c51 if { c34 }
c51 if { c50 }
c52 if { c28; c29; c30; c31; c32; c51 }
rule_0 if { c52 }
c53 if { input["action_id"] == "send-info" }
c54 if { input["sender_active_financial_institution"] == true }
c55 if { input["recipient_active_affiliate_of_sender"] == false }
c56 if { input["subject_holds_consumer_of_sender"] == true }
c57 if { input["data_is_npi"] == true }
c58 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c59 if { input["history_consumer_opted_out_since_notice"] == false }
c60 if { c58; c59 }
c61 if { not c60 }
c62 if { c53; c54; c55; c56; c57; c61 }
c63 if { input["action_id"] == "send-info" }
c64 if { input["sender_active_covered_entity"] == true }
c65 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c66 if { input["data_is_phi"] == true }
c67 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c68 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c69 if { not c68 }
c70 if { input["oracle_subject_present_or_available"] == true }
c71 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c72 if { c70; c71 }
c73 if { not c72 }
c74 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c75 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c76 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c77 if { c73 }
c77 if { c74 }
c77 if { c75 }
c77 if { c76 }
c78 if { input["oracle_subject_present_or_available"] == true }
c79 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c80 if { c78; c79 }
c81 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c82 if { input["oracle_relevant_to_recipient_involvement"] == true }
c83 if { c81; c82 }
c84 if { c80 }
c84 if { c83 }
c85 if { c77; c84 }
c86 if { c69 }
c86 if { c85 }
c87 if { c63; c64; c65; c66; c67; c86 }
c88 if { not c87 }
c89 if { c62; c88 }
rule_1 if { c89 }
