package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_law_enforcement"] == true }
c5 if { input["oracle_in_compliance_with_court_order"] == true }
c6 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c7 if { input["oracle_in_compliance_with_administrative_request"] == true }
c8 if { input["oracle_minimum_necessary"] == true }
c9 if { input["oracle_deidentified_information_not_sufficient"] == true }
c10 if { c7; c8; c9 }
c11 if { c5 }
c11 if { c6 }
c11 if { c10 }
c12 if { c0; c1; c2; c3; c4; c11 }
c13 if { not c12 }
c14 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c15 if { c13 }
c15 if { c14 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_covered_entity"] == true }
c18 if { input["recipient_active_law_enforcement_official"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_law_enforcement"] == true }
c21 if { input["oracle_in_compliance_with_court_order"] == true }
c22 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c23 if { input["oracle_in_compliance_with_administrative_request"] == true }
c24 if { input["oracle_minimum_necessary"] == true }
c25 if { input["oracle_deidentified_information_not_sufficient"] == true }
c26 if { c23; c24; c25 }
c27 if { c21 }
c27 if { c22 }
c27 if { c26 }
c28 if { c16; c17; c18; c19; c20; c27 }
rule_0 if { c28 }
c29 if { input["action_id"] == "send-info" }
c30 if { input["sender_active_financial_institution"] == true }
c31 if { input["recipient_active_affiliate_of_sender"] == false }
c32 if { input["subject_holds_consumer_of_sender"] == true }
c33 if { input["data_is_npi"] == true }
c34 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c35 if { input["history_consumer_opted_out_since_notice"] == false }
c36 if { c34; c35 }
c37 if { not c36 }
c38 if { c29; c30; c31; c32; c33; c37 }
c39 if { input["action_id"] == "send-info" }
c40 if { input["sender_active_covered_entity"] == true }
c41 if { input["recipient_active_law_enforcement_official"] == true }
c42 if { input["data_is_phi"] == true }
c43 if { input["purpose_is_law_enforcement"] == true }
c44 if { input["oracle_in_compliance_with_court_order"] == true }
c45 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c46 if { input["oracle_in_compliance_with_administrative_request"] == true }
c47 if { input["oracle_minimum_necessary"] == true }
c48 if { input["oracle_deidentified_information_not_sufficient"] == true }
c49 if { c46; c47; c48 }
c50 if { c44 }
c50 if { c45 }
c50 if { c49 }
c51 if { c39; c40; c41; c42; c43; c50 }
c52 if { not c51 }
c53 if { c38; c52 }
rule_1 if { c53 }
