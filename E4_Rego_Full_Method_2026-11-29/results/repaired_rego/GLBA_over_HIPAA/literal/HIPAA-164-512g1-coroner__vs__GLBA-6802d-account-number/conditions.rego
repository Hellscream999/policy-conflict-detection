package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_coroner"] == true }
c4 if { input["recipient_active_medical_examiner"] == true }
c5 if { c3 }
c5 if { c4 }
c6 if { input["subject_holds_deceased"] == true }
c7 if { input["data_is_phi"] == true }
c8 if { input["purpose_is_identification_of_subject"] == true }
c9 if { input["purpose_is_determining_cause_of_death_of_subject"] == true }
c10 if { input["oracle_authorized_by_law_for_recipient_and_purpose"] == true }
c11 if { c8 }
c11 if { c9 }
c11 if { c10 }
c12 if { c1; c2; c5; c6; c7; c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_account_number"] == true }
c18 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c19 if { input["recipient_active_consumer_reporting_agency"] == false }
c20 if { c13; c14; c15; c16; c17; c18; c19 }
c21 if { not c20 }
c22 if { c12; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_account_number"] == true }
c28 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c29 if { input["recipient_active_consumer_reporting_agency"] == false }
c30 if { c23; c24; c25; c26; c27; c28; c29 }
rule_1 if { c30 }
