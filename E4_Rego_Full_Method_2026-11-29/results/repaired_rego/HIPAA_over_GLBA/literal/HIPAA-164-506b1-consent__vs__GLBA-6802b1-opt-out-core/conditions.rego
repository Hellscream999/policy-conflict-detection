package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["oracle_obtained_consent_164_506b"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_treatment"] == true }
c6 if { input["purpose_is_payment"] == true }
c7 if { input["purpose_is_healthcare_operations"] == true }
c8 if { c5 }
c8 if { c6 }
c8 if { c7 }
c9 if { c1; c2; c3; c4; c8 }
rule_0 if { c9 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_financial_institution"] == true }
c12 if { input["recipient_active_affiliate_of_sender"] == false }
c13 if { input["subject_holds_consumer_of_sender"] == true }
c14 if { input["data_is_npi"] == true }
c15 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c16 if { input["history_consumer_opted_out_since_notice"] == false }
c17 if { c15; c16 }
c18 if { not c17 }
c19 if { c10; c11; c12; c13; c14; c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_covered_entity"] == true }
c22 if { input["oracle_obtained_consent_164_506b"] == true }
c23 if { input["data_is_phi"] == true }
c24 if { input["purpose_is_treatment"] == true }
c25 if { input["purpose_is_payment"] == true }
c26 if { input["purpose_is_healthcare_operations"] == true }
c27 if { c24 }
c27 if { c25 }
c27 if { c26 }
c28 if { c20; c21; c22; c23; c27 }
c29 if { not c28 }
c30 if { c19; c29 }
rule_1 if { c30 }
