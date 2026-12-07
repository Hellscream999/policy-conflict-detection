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
rule_0 if { c9 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_financial_institution"] == true }
c12 if { input["recipient_active_affiliate_of_sender"] == false }
c13 if { input["subject_holds_consumer_of_sender"] == true }
c14 if { input["data_is_account_number"] == true }
c15 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c16 if { input["recipient_active_consumer_reporting_agency"] == false }
c17 if { c10; c11; c12; c13; c14; c15; c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c22 if { input["history_lawful_process_received_from_recipient"] == true }
c23 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c24 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { c18; c19; c20; c21; c22; c25 }
c27 if { not c26 }
c28 if { c17; c27 }
rule_1 if { c28 }
