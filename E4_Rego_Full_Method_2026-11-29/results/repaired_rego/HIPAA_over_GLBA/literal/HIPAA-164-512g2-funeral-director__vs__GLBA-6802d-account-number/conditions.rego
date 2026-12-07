package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_funeral_director"] == true }
c4 if { input["subject_holds_deceased"] == true }
c5 if { input["history_subject_dies_within_reasonable_time"] == true }
c6 if { input["oracle_early_disclosure_necessary"] == true }
c7 if { c5; c6 }
c8 if { c4 }
c8 if { c7 }
c9 if { input["data_is_phi"] == true }
c10 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c11 if { input["oracle_necessary_for_duties"] == true }
c12 if { c1; c2; c3; c8; c9; c10; c11 }
rule_0 if { c12 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_account_number"] == true }
c18 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c19 if { input["recipient_active_consumer_reporting_agency"] == false }
c20 if { c13; c14; c15; c16; c17; c18; c19 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_covered_entity"] == true }
c23 if { input["recipient_active_funeral_director"] == true }
c24 if { input["subject_holds_deceased"] == true }
c25 if { input["history_subject_dies_within_reasonable_time"] == true }
c26 if { input["oracle_early_disclosure_necessary"] == true }
c27 if { c25; c26 }
c28 if { c24 }
c28 if { c27 }
c29 if { input["data_is_phi"] == true }
c30 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c31 if { input["oracle_necessary_for_duties"] == true }
c32 if { c21; c22; c23; c28; c29; c30; c31 }
c33 if { not c32 }
c34 if { c20; c33 }
rule_1 if { c34 }
