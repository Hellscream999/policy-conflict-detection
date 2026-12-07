package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["data_is_phi"] == true }
c3 if { input["data_is_limited_data_set_164_514e2"] == true }
c4 if { input["purpose_is_research"] == true }
c5 if { input["purpose_is_public_health"] == true }
c6 if { input["purpose_is_healthcare_operations"] == true }
c7 if { c4 }
c7 if { c5 }
c7 if { c6 }
c8 if { input["history_limited_data_use_agreement_received_from_recipient"] == true }
c9 if { c0; c1; c2; c3; c7; c8 }
c10 if { not c9 }
c11 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c12 if { c10 }
c12 if { c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_covered_entity"] == true }
c15 if { input["data_is_phi"] == true }
c16 if { input["data_is_limited_data_set_164_514e2"] == true }
c17 if { input["purpose_is_research"] == true }
c18 if { input["purpose_is_public_health"] == true }
c19 if { input["purpose_is_healthcare_operations"] == true }
c20 if { c17 }
c20 if { c18 }
c20 if { c19 }
c21 if { input["history_limited_data_use_agreement_received_from_recipient"] == true }
c22 if { c13; c14; c15; c16; c20; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c29 if { input["history_consumer_opted_out_since_notice"] == false }
c30 if { c28; c29 }
c31 if { not c30 }
c32 if { c23; c24; c25; c26; c27; c31 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_covered_entity"] == true }
c35 if { input["data_is_phi"] == true }
c36 if { input["data_is_limited_data_set_164_514e2"] == true }
c37 if { input["purpose_is_research"] == true }
c38 if { input["purpose_is_public_health"] == true }
c39 if { input["purpose_is_healthcare_operations"] == true }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { input["history_limited_data_use_agreement_received_from_recipient"] == true }
c42 if { c33; c34; c35; c36; c40; c41 }
c43 if { not c42 }
c44 if { c32; c43 }
rule_1 if { c44 }
