package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_law_enforcement"] == true }
c6 if { input["oracle_in_compliance_with_court_order"] == true }
c7 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c8 if { input["oracle_in_compliance_with_administrative_request"] == true }
c9 if { input["oracle_minimum_necessary"] == true }
c10 if { input["oracle_deidentified_information_not_sufficient"] == true }
c11 if { c8; c9; c10 }
c12 if { c6 }
c12 if { c7 }
c12 if { c11 }
c13 if { c1; c2; c3; c4; c5; c12 }
rule_0 if { c13 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_financial_institution"] == true }
c16 if { input["recipient_active_affiliate_of_sender"] == false }
c17 if { input["subject_holds_consumer_of_sender"] == true }
c18 if { input["data_is_npi"] == true }
c19 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c20 if { input["history_consumer_opted_out_since_notice"] == false }
c21 if { c19; c20 }
c22 if { not c21 }
c23 if { c14; c15; c16; c17; c18; c22 }
c24 if { input["action_id"] == "send-info" }
c25 if { input["sender_active_covered_entity"] == true }
c26 if { input["recipient_active_law_enforcement_official"] == true }
c27 if { input["data_is_phi"] == true }
c28 if { input["purpose_is_law_enforcement"] == true }
c29 if { input["oracle_in_compliance_with_court_order"] == true }
c30 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c31 if { input["oracle_in_compliance_with_administrative_request"] == true }
c32 if { input["oracle_minimum_necessary"] == true }
c33 if { input["oracle_deidentified_information_not_sufficient"] == true }
c34 if { c31; c32; c33 }
c35 if { c29 }
c35 if { c30 }
c35 if { c34 }
c36 if { c24; c25; c26; c27; c28; c35 }
c37 if { not c36 }
c38 if { c23; c37 }
rule_1 if { c38 }
