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
c33 if { input["data_is_account_number"] == true }
c34 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c35 if { input["recipient_active_consumer_reporting_agency"] == false }
c36 if { c29; c30; c31; c32; c33; c34; c35 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_covered_entity"] == true }
c39 if { input["recipient_active_law_enforcement_official"] == true }
c40 if { input["data_is_phi"] == true }
c41 if { input["purpose_is_law_enforcement"] == true }
c42 if { input["oracle_in_compliance_with_court_order"] == true }
c43 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c44 if { input["oracle_in_compliance_with_administrative_request"] == true }
c45 if { input["oracle_minimum_necessary"] == true }
c46 if { input["oracle_deidentified_information_not_sufficient"] == true }
c47 if { c44; c45; c46 }
c48 if { c42 }
c48 if { c43 }
c48 if { c47 }
c49 if { c37; c38; c39; c40; c41; c48 }
c50 if { not c49 }
c51 if { c36; c50 }
rule_1 if { c51 }
