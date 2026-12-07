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
rule_0 if { c19 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_account_number"] == true }
c25 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c26 if { input["recipient_active_consumer_reporting_agency"] == false }
c27 if { c20; c21; c22; c23; c24; c25; c26 }
c28 if { input["action_id"] == "send-info" }
c29 if { input["sender_active_covered_entity"] == true }
c30 if { input["recipient_belongs_health_oversight_agency"] == true }
c31 if { input["recipient_active_authorized_by_law"] == true }
c32 if { input["data_is_phi"] == true }
c33 if { input["purpose_is_oversight"] == true }
c34 if { input["oracle_overseen_party_is_health_care_system"] == true }
c35 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c36 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c37 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c38 if { c34 }
c38 if { c35 }
c38 if { c36 }
c38 if { c37 }
c39 if { input["oracle_overseen_party_is_subject"] == true }
c40 if { not c39 }
c41 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c42 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c43 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c44 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { c28; c29; c30; c31; c32; c33; c38; c45 }
c47 if { not c46 }
c48 if { c27; c47 }
rule_1 if { c48 }
