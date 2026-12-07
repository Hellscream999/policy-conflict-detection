package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_provider"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_alert_law_enforcement_to_crime"] == true }
c6 if { input["oracle_providing_emergency_health_care_to_subject"] == true }
c7 if { input["oracle_appears_necessary_to_alert_law_enforcement"] == true }
c8 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c9 if { not c8 }
c10 if { c1; c2; c3; c4; c5; c6; c7; c9 }
rule_0 if { c10 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_account_number"] == true }
c16 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c17 if { input["recipient_active_consumer_reporting_agency"] == false }
c18 if { c11; c12; c13; c14; c15; c16; c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_provider"] == true }
c21 if { input["recipient_active_law_enforcement_official"] == true }
c22 if { input["data_is_phi"] == true }
c23 if { input["purpose_is_alert_law_enforcement_to_crime"] == true }
c24 if { input["oracle_providing_emergency_health_care_to_subject"] == true }
c25 if { input["oracle_appears_necessary_to_alert_law_enforcement"] == true }
c26 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c27 if { not c26 }
c28 if { c19; c20; c21; c22; c23; c24; c25; c27 }
c29 if { not c28 }
c30 if { c18; c29 }
rule_1 if { c30 }
