package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_health_plan"] == true }
c3 if { input["sender_active_government_public_benefits_program"] == true }
c4 if { input["recipient_active_government_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c7 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c8 if { c1; c2; c3; c4; c5; c6; c7 }
rule_0 if { c8 }
c9 if { input["action_id"] == "send-info" }
c10 if { input["sender_active_financial_institution"] == true }
c11 if { input["recipient_active_affiliate_of_sender"] == false }
c12 if { input["subject_holds_consumer_of_sender"] == true }
c13 if { input["data_is_npi"] == true }
c14 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c15 if { input["history_consumer_opted_out_since_notice"] == false }
c16 if { c14; c15 }
c17 if { not c16 }
c18 if { c9; c10; c11; c12; c13; c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_health_plan"] == true }
c21 if { input["sender_active_government_public_benefits_program"] == true }
c22 if { input["recipient_active_government_public_benefits_program"] == true }
c23 if { input["data_is_phi"] == true }
c24 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c25 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c26 if { c19; c20; c21; c22; c23; c24; c25 }
c27 if { not c26 }
c28 if { c18; c27 }
rule_1 if { c28 }
