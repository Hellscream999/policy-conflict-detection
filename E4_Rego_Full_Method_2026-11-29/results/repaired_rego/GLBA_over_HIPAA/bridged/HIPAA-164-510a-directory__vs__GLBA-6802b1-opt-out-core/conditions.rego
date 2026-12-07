package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_clergy"] == true }
c3 if { input["data_is_religious_affiliation"] == true }
c4 if { not c3 }
c5 if { input["history_directory_request_by_name_from_recipient"] == true }
c6 if { c4; c5 }
c7 if { c2 }
c7 if { c6 }
c8 if { input["data_is_directory_information"] == true }
c9 if { input["purpose_is_directory"] == true }
c10 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c11 if { input["subject_holds_incapacitated"] == true }
c12 if { input["subject_holds_emergency_treatment"] == true }
c13 if { c11 }
c13 if { c12 }
c14 if { input["oracle_consistent_with_prior_preference"] == true }
c15 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c16 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c17 if { c13; c14; c15; c16 }
c18 if { c10 }
c18 if { c17 }
c19 if { c0; c1; c7; c8; c9; c18 }
c20 if { not c19 }
c21 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c22 if { c20 }
c22 if { c21 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_covered_entity"] == true }
c25 if { input["recipient_active_clergy"] == true }
c26 if { input["data_is_religious_affiliation"] == true }
c27 if { not c26 }
c28 if { input["history_directory_request_by_name_from_recipient"] == true }
c29 if { c27; c28 }
c30 if { c25 }
c30 if { c29 }
c31 if { input["data_is_directory_information"] == true }
c32 if { input["purpose_is_directory"] == true }
c33 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c34 if { input["subject_holds_incapacitated"] == true }
c35 if { input["subject_holds_emergency_treatment"] == true }
c36 if { c34 }
c36 if { c35 }
c37 if { input["oracle_consistent_with_prior_preference"] == true }
c38 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c39 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c40 if { c36; c37; c38; c39 }
c41 if { c33 }
c41 if { c40 }
c42 if { c23; c24; c30; c31; c32; c41 }
c43 if { input["action_id"] == "send-info" }
c44 if { input["sender_active_financial_institution"] == true }
c45 if { input["recipient_active_affiliate_of_sender"] == false }
c46 if { input["subject_holds_consumer_of_sender"] == true }
c47 if { input["data_is_npi"] == true }
c48 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c49 if { input["history_consumer_opted_out_since_notice"] == false }
c50 if { c48; c49 }
c51 if { not c50 }
c52 if { c43; c44; c45; c46; c47; c51 }
c53 if { not c52 }
c54 if { c42; c53 }
rule_0 if { c54 }
c55 if { input["action_id"] == "send-info" }
c56 if { input["sender_active_financial_institution"] == true }
c57 if { input["recipient_active_affiliate_of_sender"] == false }
c58 if { input["subject_holds_consumer_of_sender"] == true }
c59 if { input["data_is_npi"] == true }
c60 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c61 if { input["history_consumer_opted_out_since_notice"] == false }
c62 if { c60; c61 }
c63 if { not c62 }
c64 if { c55; c56; c57; c58; c59; c63 }
rule_1 if { c64 }
