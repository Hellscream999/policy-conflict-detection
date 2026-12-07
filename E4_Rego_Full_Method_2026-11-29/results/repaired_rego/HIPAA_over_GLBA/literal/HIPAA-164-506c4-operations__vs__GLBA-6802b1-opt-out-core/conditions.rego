package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c6 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c7 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c8 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c9 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { c1; c2; c3; c4; c5; c6; c10 }
rule_0 if { c11 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_npi"] == true }
c17 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c18 if { input["history_consumer_opted_out_since_notice"] == false }
c19 if { c17; c18 }
c20 if { not c19 }
c21 if { c12; c13; c14; c15; c16; c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_covered_entity"] == true }
c24 if { input["recipient_active_covered_entity"] == true }
c25 if { input["data_is_phi"] == true }
c26 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c27 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c28 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c29 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c30 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c31 if { c28 }
c31 if { c29 }
c31 if { c30 }
c32 if { c22; c23; c24; c25; c26; c27; c31 }
c33 if { not c32 }
c34 if { c21; c33 }
rule_1 if { c34 }
