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
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_account_number"] == true }
c17 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c18 if { input["recipient_active_consumer_reporting_agency"] == false }
c19 if { c12; c13; c14; c15; c16; c17; c18 }
c20 if { not c19 }
c21 if { c11; c20 }
rule_0 if { c21 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_financial_institution"] == true }
c24 if { input["recipient_active_affiliate_of_sender"] == false }
c25 if { input["subject_holds_consumer_of_sender"] == true }
c26 if { input["data_is_account_number"] == true }
c27 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c28 if { input["recipient_active_consumer_reporting_agency"] == false }
c29 if { c22; c23; c24; c25; c26; c27; c28 }
rule_1 if { c29 }
