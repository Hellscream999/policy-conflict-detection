package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_provider"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_alert_law_enforcement_to_crime"] == true }
c5 if { input["oracle_providing_emergency_health_care_to_subject"] == true }
c6 if { input["oracle_appears_necessary_to_alert_law_enforcement"] == true }
c7 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c8 if { not c7 }
c9 if { c0; c1; c2; c3; c4; c5; c6; c8 }
c10 if { not c9 }
c11 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c12 if { c10 }
c12 if { c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_provider"] == true }
c15 if { input["recipient_active_law_enforcement_official"] == true }
c16 if { input["data_is_phi"] == true }
c17 if { input["purpose_is_alert_law_enforcement_to_crime"] == true }
c18 if { input["oracle_providing_emergency_health_care_to_subject"] == true }
c19 if { input["oracle_appears_necessary_to_alert_law_enforcement"] == true }
c20 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c21 if { not c20 }
c22 if { c13; c14; c15; c16; c17; c18; c19; c21 }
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
c34 if { input["sender_active_provider"] == true }
c35 if { input["recipient_active_law_enforcement_official"] == true }
c36 if { input["data_is_phi"] == true }
c37 if { input["purpose_is_alert_law_enforcement_to_crime"] == true }
c38 if { input["oracle_providing_emergency_health_care_to_subject"] == true }
c39 if { input["oracle_appears_necessary_to_alert_law_enforcement"] == true }
c40 if { input["oracle_believes_emergency_from_abuse_neglect_domestic_violence"] == true }
c41 if { not c40 }
c42 if { c33; c34; c35; c36; c37; c38; c39; c41 }
c43 if { not c42 }
c44 if { c32; c43 }
rule_1 if { c44 }
