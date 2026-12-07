package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["data_is_limited_data_set_164_514e2"] == true }
c5 if { input["purpose_is_research"] == true }
c6 if { input["purpose_is_public_health"] == true }
c7 if { input["purpose_is_healthcare_operations"] == true }
c8 if { c5 }
c8 if { c6 }
c8 if { c7 }
c9 if { input["history_limited_data_use_agreement_received_from_recipient"] == true }
c10 if { c1; c2; c3; c4; c8; c9 }
rule_0 if { c10 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_npi"] == true }
c16 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c17 if { input["history_consumer_opted_out_since_notice"] == false }
c18 if { c16; c17 }
c19 if { not c18 }
c20 if { c11; c12; c13; c14; c15; c19 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_covered_entity"] == true }
c23 if { input["data_is_phi"] == true }
c24 if { input["data_is_limited_data_set_164_514e2"] == true }
c25 if { input["purpose_is_research"] == true }
c26 if { input["purpose_is_public_health"] == true }
c27 if { input["purpose_is_healthcare_operations"] == true }
c28 if { c25 }
c28 if { c26 }
c28 if { c27 }
c29 if { input["history_limited_data_use_agreement_received_from_recipient"] == true }
c30 if { c21; c22; c23; c24; c28; c29 }
c31 if { not c30 }
c32 if { c20; c31 }
rule_1 if { c32 }
