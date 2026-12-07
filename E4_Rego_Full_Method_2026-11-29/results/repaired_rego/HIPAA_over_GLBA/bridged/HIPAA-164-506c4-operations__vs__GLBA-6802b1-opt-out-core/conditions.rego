package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c5 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c6 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c7 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c8 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c9 if { c6 }
c9 if { c7 }
c9 if { c8 }
c10 if { c0; c1; c2; c3; c4; c5; c9 }
c11 if { not c10 }
c12 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c13 if { c11 }
c13 if { c12 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_covered_entity"] == true }
c16 if { input["recipient_active_covered_entity"] == true }
c17 if { input["data_is_phi"] == true }
c18 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c19 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c20 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c21 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c22 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c23 if { c20 }
c23 if { c21 }
c23 if { c22 }
c24 if { c14; c15; c16; c17; c18; c19; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c31 if { input["history_consumer_opted_out_since_notice"] == false }
c32 if { c30; c31 }
c33 if { not c32 }
c34 if { c25; c26; c27; c28; c29; c33 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_covered_entity"] == true }
c37 if { input["recipient_active_covered_entity"] == true }
c38 if { input["data_is_phi"] == true }
c39 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c40 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c41 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c42 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c43 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c44 if { c41 }
c44 if { c42 }
c44 if { c43 }
c45 if { c35; c36; c37; c38; c39; c40; c44 }
c46 if { not c45 }
c47 if { c34; c46 }
rule_1 if { c47 }
