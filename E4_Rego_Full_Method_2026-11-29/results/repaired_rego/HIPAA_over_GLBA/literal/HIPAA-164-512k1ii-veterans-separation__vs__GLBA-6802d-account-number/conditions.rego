package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_belongs_component_of_dod_or_dot"] == true }
c4 if { input["recipient_active_dva"] == true }
c5 if { input["history_subject_was_armed_forces_member"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_eligibility_determination_for_veterans_benefits"] == true }
c8 if { c1; c2; c3; c4; c5; c6; c7 }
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
c19 if { input["sender_belongs_component_of_dod_or_dot"] == true }
c20 if { input["recipient_active_dva"] == true }
c21 if { input["history_subject_was_armed_forces_member"] == true }
c22 if { input["data_is_phi"] == true }
c23 if { input["purpose_is_eligibility_determination_for_veterans_benefits"] == true }
c24 if { c17; c18; c19; c20; c21; c22; c23 }
c25 if { not c24 }
c26 if { c16; c25 }
rule_1 if { c26 }
