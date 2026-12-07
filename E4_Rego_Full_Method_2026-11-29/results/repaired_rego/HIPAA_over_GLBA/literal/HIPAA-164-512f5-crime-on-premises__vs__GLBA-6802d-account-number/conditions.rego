package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_report_possible_crime_on_premises_of_sender"] == true }
c6 if { input["oracle_believes_evidence_of_crime_on_premises"] == true }
c7 if { c1; c2; c3; c4; c5; c6 }
rule_0 if { c7 }
c8 if { input["action_id"] == "send-info" }
c9 if { input["sender_active_financial_institution"] == true }
c10 if { input["recipient_active_affiliate_of_sender"] == false }
c11 if { input["subject_holds_consumer_of_sender"] == true }
c12 if { input["data_is_account_number"] == true }
c13 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c14 if { input["recipient_active_consumer_reporting_agency"] == false }
c15 if { c8; c9; c10; c11; c12; c13; c14 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_covered_entity"] == true }
c18 if { input["recipient_active_law_enforcement_official"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_report_possible_crime_on_premises_of_sender"] == true }
c21 if { input["oracle_believes_evidence_of_crime_on_premises"] == true }
c22 if { c16; c17; c18; c19; c20; c21 }
c23 if { not c22 }
c24 if { c15; c23 }
rule_1 if { c24 }
