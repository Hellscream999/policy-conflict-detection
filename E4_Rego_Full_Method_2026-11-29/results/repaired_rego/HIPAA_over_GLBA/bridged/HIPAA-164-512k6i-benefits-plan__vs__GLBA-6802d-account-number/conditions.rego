package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_health_plan"] == true }
c2 if { input["sender_active_government_public_benefits_program"] == true }
c3 if { input["recipient_active_government_public_benefits_program"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c6 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c7 if { c0; c1; c2; c3; c4; c5; c6 }
c8 if { not c7 }
c9 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_health_plan"] == true }
c13 if { input["sender_active_government_public_benefits_program"] == true }
c14 if { input["recipient_active_government_public_benefits_program"] == true }
c15 if { input["data_is_phi"] == true }
c16 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c17 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c18 if { c11; c12; c13; c14; c15; c16; c17 }
rule_0 if { c18 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_financial_institution"] == true }
c21 if { input["recipient_active_affiliate_of_sender"] == false }
c22 if { input["subject_holds_consumer_of_sender"] == true }
c23 if { input["data_is_account_number"] == true }
c24 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c25 if { input["recipient_active_consumer_reporting_agency"] == false }
c26 if { c19; c20; c21; c22; c23; c24; c25 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_health_plan"] == true }
c29 if { input["sender_active_government_public_benefits_program"] == true }
c30 if { input["recipient_active_government_public_benefits_program"] == true }
c31 if { input["data_is_phi"] == true }
c32 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c33 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c34 if { c27; c28; c29; c30; c31; c32; c33 }
c35 if { not c34 }
c36 if { c26; c35 }
rule_1 if { c36 }
