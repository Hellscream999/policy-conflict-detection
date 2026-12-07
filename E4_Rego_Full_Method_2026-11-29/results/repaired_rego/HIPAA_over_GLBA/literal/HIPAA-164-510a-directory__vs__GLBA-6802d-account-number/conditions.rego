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
c25 if { input["data_is_account_number"] == true }
c26 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c27 if { input["recipient_active_consumer_reporting_agency"] == false }
c28 if { c21; c22; c23; c24; c25; c26; c27 }
c29 if { input["action_id"] == "send-info" }
c30 if { input["sender_active_covered_entity"] == true }
c31 if { input["recipient_active_clergy"] == true }
c32 if { input["data_is_religious_affiliation"] == true }
c33 if { not c32 }
c34 if { input["history_directory_request_by_name_from_recipient"] == true }
c35 if { c33; c34 }
c36 if { c31 }
c36 if { c35 }
c37 if { input["data_is_directory_information"] == true }
c38 if { input["purpose_is_directory"] == true }
c39 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c40 if { input["subject_holds_incapacitated"] == true }
c41 if { input["subject_holds_emergency_treatment"] == true }
c42 if { c40 }
c42 if { c41 }
c43 if { input["oracle_consistent_with_prior_preference"] == true }
c44 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c45 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c46 if { c42; c43; c44; c45 }
c47 if { c39 }
c47 if { c46 }
c48 if { c29; c30; c36; c37; c38; c47 }
c49 if { not c48 }
c50 if { c28; c49 }
rule_1 if { c50 }
