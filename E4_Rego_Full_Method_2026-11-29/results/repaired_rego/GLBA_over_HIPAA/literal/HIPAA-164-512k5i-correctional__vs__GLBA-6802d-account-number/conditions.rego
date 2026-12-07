package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_correctional_institution"] == true }
c4 if { input["recipient_active_law_enforcement_official"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c7 if { input["data_is_phi"] == true }
c8 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c9 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c10 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c11 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c12 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c13 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c14 if { c1; c2; c5; c6; c7; c8; c9; c10; c11; c12; c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_financial_institution"] == true }
c17 if { input["recipient_active_affiliate_of_sender"] == false }
c18 if { input["subject_holds_consumer_of_sender"] == true }
c19 if { input["data_is_account_number"] == true }
c20 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c21 if { input["recipient_active_consumer_reporting_agency"] == false }
c22 if { c15; c16; c17; c18; c19; c20; c21 }
c23 if { not c22 }
c24 if { c14; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_account_number"] == true }
c30 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c31 if { input["recipient_active_consumer_reporting_agency"] == false }
c32 if { c25; c26; c27; c28; c29; c30; c31 }
rule_1 if { c32 }
