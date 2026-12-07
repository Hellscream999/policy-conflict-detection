package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["oracle_is_required_by_law"] == true }
c5 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c6 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c7 if { not c6 }
c8 if { c1; c2; c3; c4; c5; c7 }
rule_0 if { c8 }
c9 if { input["action_id"] == "send-info" }
c10 if { input["sender_active_financial_institution"] == true }
c11 if { input["recipient_active_affiliate_of_sender"] == false }
c12 if { input["subject_holds_consumer_of_sender"] == true }
c13 if { input["data_is_account_number"] == true }
c14 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c15 if { input["recipient_active_consumer_reporting_agency"] == false }
c16 if { c9; c10; c11; c12; c13; c14; c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_covered_entity"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["oracle_is_required_by_law"] == true }
c21 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c22 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c23 if { not c22 }
c24 if { c17; c18; c19; c20; c21; c23 }
c25 if { not c24 }
c26 if { c16; c25 }
rule_1 if { c26 }
