package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_belongs_health_oversight_agency"] == true }
c4 if { input["recipient_active_authorized_by_law"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_oversight"] == true }
c7 if { input["oracle_overseen_party_is_health_care_system"] == true }
c8 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c9 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c10 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c11 if { c7 }
c11 if { c8 }
c11 if { c9 }
c11 if { c10 }
c12 if { input["oracle_overseen_party_is_subject"] == true }
c13 if { not c12 }
c14 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c15 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c16 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c17 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c18 if { c13 }
c18 if { c14 }
c18 if { c15 }
c18 if { c16 }
c18 if { c17 }
c19 if { c1; c2; c3; c4; c5; c6; c11; c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_account_number"] == true }
c25 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c26 if { input["recipient_active_consumer_reporting_agency"] == false }
c27 if { c20; c21; c22; c23; c24; c25; c26 }
c28 if { not c27 }
c29 if { c19; c28 }
rule_0 if { c29 }
c30 if { input["action_id"] == "send-info" }
c31 if { input["sender_active_financial_institution"] == true }
c32 if { input["recipient_active_affiliate_of_sender"] == false }
c33 if { input["subject_holds_consumer_of_sender"] == true }
c34 if { input["data_is_account_number"] == true }
c35 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c36 if { input["recipient_active_consumer_reporting_agency"] == false }
c37 if { c30; c31; c32; c33; c34; c35; c36 }
rule_1 if { c37 }
