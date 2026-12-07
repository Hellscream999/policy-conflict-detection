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
c18 if { input["data_is_account_number"] == true }
c19 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c20 if { input["recipient_active_consumer_reporting_agency"] == false }
c21 if { c14; c15; c16; c17; c18; c19; c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_covered_entity"] == true }
c24 if { input["recipient_active_law_enforcement_official"] == true }
c25 if { input["data_is_phi"] == true }
c26 if { input["purpose_is_law_enforcement"] == true }
c27 if { input["oracle_in_compliance_with_court_order"] == true }
c28 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c29 if { input["oracle_in_compliance_with_administrative_request"] == true }
c30 if { input["oracle_minimum_necessary"] == true }
c31 if { input["oracle_deidentified_information_not_sufficient"] == true }
c32 if { c29; c30; c31 }
c33 if { c27 }
c33 if { c28 }
c33 if { c32 }
c34 if { c22; c23; c24; c25; c26; c33 }
c35 if { not c34 }
c36 if { c21; c35 }
rule_1 if { c36 }
