package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_belongs_health_oversight_agency"] == true }
c3 if { input["recipient_active_authorized_by_law"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_oversight"] == true }
c6 if { input["oracle_overseen_party_is_health_care_system"] == true }
c7 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c8 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c9 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c10 if { c6 }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { input["oracle_overseen_party_is_subject"] == true }
c12 if { not c11 }
c13 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c14 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c15 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c16 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c17 if { c12 }
c17 if { c13 }
c17 if { c14 }
c17 if { c15 }
c17 if { c16 }
c18 if { c0; c1; c2; c3; c4; c5; c10; c17 }
c19 if { not c18 }
c20 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_covered_entity"] == true }
c24 if { input["recipient_belongs_health_oversight_agency"] == true }
c25 if { input["recipient_active_authorized_by_law"] == true }
c26 if { input["data_is_phi"] == true }
c27 if { input["purpose_is_oversight"] == true }
c28 if { input["oracle_overseen_party_is_health_care_system"] == true }
c29 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c30 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c31 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c32 if { c28 }
c32 if { c29 }
c32 if { c30 }
c32 if { c31 }
c33 if { input["oracle_overseen_party_is_subject"] == true }
c34 if { not c33 }
c35 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c36 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c37 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c38 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { c22; c23; c24; c25; c26; c27; c32; c39 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_financial_institution"] == true }
c43 if { input["recipient_active_affiliate_of_sender"] == false }
c44 if { input["subject_holds_consumer_of_sender"] == true }
c45 if { input["data_is_npi"] == true }
c46 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c47 if { input["history_consumer_opted_out_since_notice"] == false }
c48 if { c46; c47 }
c49 if { not c48 }
c50 if { c41; c42; c43; c44; c45; c49 }
c51 if { not c50 }
c52 if { c40; c51 }
rule_0 if { c52 }
c53 if { input["action_id"] == "send-info" }
c54 if { input["sender_active_financial_institution"] == true }
c55 if { input["recipient_active_affiliate_of_sender"] == false }
c56 if { input["subject_holds_consumer_of_sender"] == true }
c57 if { input["data_is_npi"] == true }
c58 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c59 if { input["history_consumer_opted_out_since_notice"] == false }
c60 if { c58; c59 }
c61 if { not c60 }
c62 if { c53; c54; c55; c56; c57; c61 }
rule_1 if { c62 }
