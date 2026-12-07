package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_component_of_dva"] == true }
c4 if { input["recipient_active_component_of_dva"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_eligibility_determination_for_veterans_benefits"] == true }
c7 if { input["purpose_is_provision_of_veterans_benefits"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { c1; c2; c3; c4; c5; c8 }
rule_0 if { c9 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_financial_institution"] == true }
c12 if { input["recipient_active_affiliate_of_sender"] == false }
c13 if { input["subject_holds_consumer_of_sender"] == true }
c14 if { input["data_is_account_number"] == true }
c15 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c16 if { input["recipient_active_consumer_reporting_agency"] == false }
c17 if { c10; c11; c12; c13; c14; c15; c16 }
rule_1 if { c17 }
