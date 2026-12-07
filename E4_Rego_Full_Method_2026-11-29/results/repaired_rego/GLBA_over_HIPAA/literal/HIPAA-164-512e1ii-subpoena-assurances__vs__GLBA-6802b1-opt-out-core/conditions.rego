package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c5 if { input["history_lawful_process_received_from_recipient"] == true }
c6 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c7 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { c1; c2; c3; c4; c5; c8 }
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
c20 if { not c19 }
c21 if { c9; c20 }
rule_0 if { c21 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_financial_institution"] == true }
c24 if { input["recipient_active_affiliate_of_sender"] == false }
c25 if { input["subject_holds_consumer_of_sender"] == true }
c26 if { input["data_is_npi"] == true }
c27 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c28 if { input["history_consumer_opted_out_since_notice"] == false }
c29 if { c27; c28 }
c30 if { not c29 }
c31 if { c22; c23; c24; c25; c26; c30 }
rule_1 if { c31 }
