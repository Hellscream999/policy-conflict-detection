package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_clergy"] == true }
c4 if { input["data_is_religious_affiliation"] == true }
c5 if { not c4 }
c6 if { input["history_directory_request_by_name_from_recipient"] == true }
c7 if { c5; c6 }
c8 if { c3 }
c8 if { c7 }
c9 if { input["data_is_directory_information"] == true }
c10 if { input["purpose_is_directory"] == true }
c11 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c12 if { input["subject_holds_incapacitated"] == true }
c13 if { input["subject_holds_emergency_treatment"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["oracle_consistent_with_prior_preference"] == true }
c16 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c17 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c18 if { c14; c15; c16; c17 }
c19 if { c11 }
c19 if { c18 }
c20 if { c1; c2; c8; c9; c10; c19 }
rule_0 if { c20 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_financial_institution"] == true }
c23 if { input["recipient_active_affiliate_of_sender"] == false }
c24 if { input["subject_holds_consumer_of_sender"] == true }
c25 if { input["data_is_npi"] == true }
c26 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c27 if { input["history_consumer_opted_out_since_notice"] == false }
c28 if { c26; c27 }
c29 if { not c28 }
c30 if { c21; c22; c23; c24; c25; c29 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["recipient_active_clergy"] == true }
c34 if { input["data_is_religious_affiliation"] == true }
c35 if { not c34 }
c36 if { input["history_directory_request_by_name_from_recipient"] == true }
c37 if { c35; c36 }
c38 if { c33 }
c38 if { c37 }
c39 if { input["data_is_directory_information"] == true }
c40 if { input["purpose_is_directory"] == true }
c41 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c42 if { input["subject_holds_incapacitated"] == true }
c43 if { input["subject_holds_emergency_treatment"] == true }
c44 if { c42 }
c44 if { c43 }
c45 if { input["oracle_consistent_with_prior_preference"] == true }
c46 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c47 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c48 if { c44; c45; c46; c47 }
c49 if { c41 }
c49 if { c48 }
c50 if { c31; c32; c38; c39; c40; c49 }
c51 if { not c50 }
c52 if { c30; c51 }
rule_1 if { c52 }
