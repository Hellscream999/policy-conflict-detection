package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_correctional_institution"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c8 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c9 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c10 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c11 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c12 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c13 if { c0; c1; c4; c5; c6; c7; c8; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c16 if { c14 }
c16 if { c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_covered_entity"] == true }
c19 if { input["recipient_active_correctional_institution"] == true }
c20 if { input["recipient_active_law_enforcement_official"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c23 if { input["data_is_phi"] == true }
c24 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c25 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c26 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c27 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c28 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c29 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c30 if { c17; c18; c21; c22; c23; c24; c25; c26; c27; c28; c29 }
rule_0 if { c30 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_financial_institution"] == true }
c33 if { input["recipient_active_affiliate_of_sender"] == false }
c34 if { input["subject_holds_consumer_of_sender"] == true }
c35 if { input["data_is_npi"] == true }
c36 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c37 if { input["history_consumer_opted_out_since_notice"] == false }
c38 if { c36; c37 }
c39 if { not c38 }
c40 if { c31; c32; c33; c34; c35; c39 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_covered_entity"] == true }
c43 if { input["recipient_active_correctional_institution"] == true }
c44 if { input["recipient_active_law_enforcement_official"] == true }
c45 if { c43 }
c45 if { c44 }
c46 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c47 if { input["data_is_phi"] == true }
c48 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c49 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c50 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c51 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c52 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c53 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c54 if { c41; c42; c45; c46; c47; c48; c49; c50; c51; c52; c53 }
c55 if { not c54 }
c56 if { c40; c55 }
rule_1 if { c56 }
