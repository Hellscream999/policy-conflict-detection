package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["subject_holds_victim_of_crime"] == true }
c4 if { input["subject_holds_suspected_victim_of_crime"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_law_enforcement"] == true }
c8 if { input["history_request_received_from_recipient"] == true }
c9 if { input["history_agreement_received_from_subject"] == true }
c10 if { c0; c1; c2; c5; c6; c7; c8; c9 }
c11 if { not c10 }
c12 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c13 if { c11 }
c13 if { c12 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_covered_entity"] == true }
c16 if { input["recipient_active_law_enforcement_official"] == true }
c17 if { input["subject_holds_victim_of_crime"] == true }
c18 if { input["subject_holds_suspected_victim_of_crime"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { input["data_is_phi"] == true }
c21 if { input["purpose_is_law_enforcement"] == true }
c22 if { input["history_request_received_from_recipient"] == true }
c23 if { input["history_agreement_received_from_subject"] == true }
c24 if { c14; c15; c16; c19; c20; c21; c22; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_account_number"] == true }
c30 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c31 if { input["recipient_active_consumer_reporting_agency"] == false }
c32 if { c25; c26; c27; c28; c29; c30; c31 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_covered_entity"] == true }
c35 if { input["recipient_active_law_enforcement_official"] == true }
c36 if { input["subject_holds_victim_of_crime"] == true }
c37 if { input["subject_holds_suspected_victim_of_crime"] == true }
c38 if { c36 }
c38 if { c37 }
c39 if { input["data_is_phi"] == true }
c40 if { input["purpose_is_law_enforcement"] == true }
c41 if { input["history_request_received_from_recipient"] == true }
c42 if { input["history_agreement_received_from_subject"] == true }
c43 if { c33; c34; c35; c38; c39; c40; c41; c42 }
c44 if { not c43 }
c45 if { c32; c44 }
rule_1 if { c45 }
