package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_responsible_for_fda_regulated_product"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_quality_safety_effectiveness_of_that_product"] == true }
c6 if { c1; c2; c3; c4; c5 }
c7 if { input["action_id"] == "send-info" }
c8 if { input["sender_active_financial_institution"] == true }
c9 if { input["recipient_active_affiliate_of_sender"] == false }
c10 if { input["subject_holds_consumer_of_sender"] == true }
c11 if { input["data_is_account_number"] == true }
c12 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c13 if { input["recipient_active_consumer_reporting_agency"] == false }
c14 if { c7; c8; c9; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { c6; c15 }
rule_0 if { c16 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_financial_institution"] == true }
c19 if { input["recipient_active_affiliate_of_sender"] == false }
c20 if { input["subject_holds_consumer_of_sender"] == true }
c21 if { input["data_is_account_number"] == true }
c22 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c23 if { input["recipient_active_consumer_reporting_agency"] == false }
c24 if { c17; c18; c19; c20; c21; c22; c23 }
rule_1 if { c24 }
