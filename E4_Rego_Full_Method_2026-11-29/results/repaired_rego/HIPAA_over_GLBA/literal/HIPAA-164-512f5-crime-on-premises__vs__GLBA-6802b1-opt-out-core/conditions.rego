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
c12 if { input["data_is_npi"] == true }
c13 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c14 if { input["history_consumer_opted_out_since_notice"] == false }
c15 if { c13; c14 }
c16 if { not c15 }
c17 if { c8; c9; c10; c11; c12; c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_law_enforcement_official"] == true }
c21 if { input["data_is_phi"] == true }
c22 if { input["purpose_is_report_possible_crime_on_premises_of_sender"] == true }
c23 if { input["oracle_believes_evidence_of_crime_on_premises"] == true }
c24 if { c18; c19; c20; c21; c22; c23 }
c25 if { not c24 }
c26 if { c17; c25 }
rule_1 if { c26 }
