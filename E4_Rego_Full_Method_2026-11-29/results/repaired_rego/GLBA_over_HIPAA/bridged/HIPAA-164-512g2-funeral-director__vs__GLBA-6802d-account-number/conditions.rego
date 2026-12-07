package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_funeral_director"] == true }
c3 if { input["subject_holds_deceased"] == true }
c4 if { input["history_subject_dies_within_reasonable_time"] == true }
c5 if { input["oracle_early_disclosure_necessary"] == true }
c6 if { c4; c5 }
c7 if { c3 }
c7 if { c6 }
c8 if { input["data_is_phi"] == true }
c9 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c10 if { input["oracle_necessary_for_duties"] == true }
c11 if { c0; c1; c2; c7; c8; c9; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_active_funeral_director"] == true }
c18 if { input["subject_holds_deceased"] == true }
c19 if { input["history_subject_dies_within_reasonable_time"] == true }
c20 if { input["oracle_early_disclosure_necessary"] == true }
c21 if { c19; c20 }
c22 if { c18 }
c22 if { c21 }
c23 if { input["data_is_phi"] == true }
c24 if { input["purpose_is_funeral_director_duties_for_subject"] == true }
c25 if { input["oracle_necessary_for_duties"] == true }
c26 if { c15; c16; c17; c22; c23; c24; c25 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_account_number"] == true }
c32 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c33 if { input["recipient_active_consumer_reporting_agency"] == false }
c34 if { c27; c28; c29; c30; c31; c32; c33 }
c35 if { not c34 }
c36 if { c26; c35 }
rule_0 if { c36 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_financial_institution"] == true }
c39 if { input["recipient_active_affiliate_of_sender"] == false }
c40 if { input["subject_holds_consumer_of_sender"] == true }
c41 if { input["data_is_account_number"] == true }
c42 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c43 if { input["recipient_active_consumer_reporting_agency"] == false }
c44 if { c37; c38; c39; c40; c41; c42; c43 }
rule_1 if { c44 }
