package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["subject_holds_victim_of_crime"] == true }
c5 if { input["subject_holds_suspected_victim_of_crime"] == true }
c6 if { c4 }
c6 if { c5 }
c7 if { input["data_is_phi"] == true }
c8 if { input["purpose_is_law_enforcement"] == true }
c9 if { input["history_request_received_from_recipient"] == true }
c10 if { input["history_agreement_received_from_subject"] == true }
c11 if { c1; c2; c3; c6; c7; c8; c9; c10 }
rule_0 if { c11 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_account_number"] == true }
c17 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c18 if { input["recipient_active_consumer_reporting_agency"] == false }
c19 if { c12; c13; c14; c15; c16; c17; c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_covered_entity"] == true }
c22 if { input["recipient_active_law_enforcement_official"] == true }
c23 if { input["subject_holds_victim_of_crime"] == true }
c24 if { input["subject_holds_suspected_victim_of_crime"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { input["data_is_phi"] == true }
c27 if { input["purpose_is_law_enforcement"] == true }
c28 if { input["history_request_received_from_recipient"] == true }
c29 if { input["history_agreement_received_from_subject"] == true }
c30 if { c20; c21; c22; c25; c26; c27; c28; c29 }
c31 if { not c30 }
c32 if { c19; c31 }
rule_1 if { c32 }
