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
rule_0 if { c42 }
c43 if { input["action_id"] == "send-info" }
c44 if { input["sender_active_financial_institution"] == true }
c45 if { input["recipient_active_affiliate_of_sender"] == false }
c46 if { input["subject_holds_consumer_of_sender"] == true }
c47 if { input["data_is_account_number"] == true }
c48 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c49 if { input["recipient_active_consumer_reporting_agency"] == false }
c50 if { c43; c44; c45; c46; c47; c48; c49 }
c51 if { input["action_id"] == "send-info" }
c52 if { input["sender_active_covered_entity"] == true }
c53 if { input["recipient_active_clergy"] == true }
c54 if { input["data_is_religious_affiliation"] == true }
c55 if { not c54 }
c56 if { input["history_directory_request_by_name_from_recipient"] == true }
c57 if { c55; c56 }
c58 if { c53 }
c58 if { c57 }
c59 if { input["data_is_directory_information"] == true }
c60 if { input["purpose_is_directory"] == true }
c61 if { input["history_opportunity_to_object_164_510a_given_no_objection_since"] == true }
c62 if { input["subject_holds_incapacitated"] == true }
c63 if { input["subject_holds_emergency_treatment"] == true }
c64 if { c62 }
c64 if { c63 }
c65 if { input["oracle_consistent_with_prior_preference"] == true }
c66 if { input["oracle_believes_in_best_interest_164_510a3ib"] == true }
c67 if { input["history_opportunity_to_object_164_510a_given_once_practicable"] == true }
c68 if { c64; c65; c66; c67 }
c69 if { c61 }
c69 if { c68 }
c70 if { c51; c52; c58; c59; c60; c69 }
c71 if { not c70 }
c72 if { c50; c71 }
rule_1 if { c72 }
