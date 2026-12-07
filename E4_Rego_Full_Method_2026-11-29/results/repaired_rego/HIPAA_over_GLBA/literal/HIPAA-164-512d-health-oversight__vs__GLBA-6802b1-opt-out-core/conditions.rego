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
c24 if { input["data_is_npi"] == true }
c25 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c26 if { input["history_consumer_opted_out_since_notice"] == false }
c27 if { c25; c26 }
c28 if { not c27 }
c29 if { c20; c21; c22; c23; c24; c28 }
c30 if { input["action_id"] == "send-info" }
c31 if { input["sender_active_covered_entity"] == true }
c32 if { input["recipient_belongs_health_oversight_agency"] == true }
c33 if { input["recipient_active_authorized_by_law"] == true }
c34 if { input["data_is_phi"] == true }
c35 if { input["purpose_is_oversight"] == true }
c36 if { input["oracle_overseen_party_is_health_care_system"] == true }
c37 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c38 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c39 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { input["oracle_overseen_party_is_subject"] == true }
c42 if { not c41 }
c43 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c44 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c45 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c46 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { c30; c31; c32; c33; c34; c35; c40; c47 }
c49 if { not c48 }
c50 if { c29; c49 }
rule_1 if { c50 }
