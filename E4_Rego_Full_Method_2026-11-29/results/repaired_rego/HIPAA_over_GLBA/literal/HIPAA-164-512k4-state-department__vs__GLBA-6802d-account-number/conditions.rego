package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_component_of_dos"] == true }
c4 if { input["recipient_active_dos_official"] == true }
c5 if { input["data_is_medical_suitability_for_purpose"] == true }
c6 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c7 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c8 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c9 if { c6 }
c9 if { c7 }
c9 if { c8 }
c10 if { c1; c2; c3; c4; c5; c9 }
rule_0 if { c10 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_account_number"] == true }
c16 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c17 if { input["recipient_active_consumer_reporting_agency"] == false }
c18 if { c11; c12; c13; c14; c15; c16; c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_covered_entity"] == true }
c21 if { input["sender_active_component_of_dos"] == true }
c22 if { input["recipient_active_dos_official"] == true }
c23 if { input["data_is_medical_suitability_for_purpose"] == true }
c24 if { input["purpose_is_security_clearance_eo_10450_and_12698"] == true }
c25 if { input["purpose_is_foreign_service_availability_fsa_101a4_and_504"] == true }
c26 if { input["purpose_is_family_accompaniment_fsa_101b5_and_904"] == true }
c27 if { c24 }
c27 if { c25 }
c27 if { c26 }
c28 if { c19; c20; c21; c22; c23; c27 }
c29 if { not c28 }
c30 if { c18; c29 }
rule_1 if { c30 }
