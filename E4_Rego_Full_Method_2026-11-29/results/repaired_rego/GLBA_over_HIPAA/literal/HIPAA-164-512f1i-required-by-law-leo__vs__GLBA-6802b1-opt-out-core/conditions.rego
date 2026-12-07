package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_law_enforcement"] == true }
c6 if { input["oracle_required_by_law"] == true }
c7 if { input["sender_active_covered_entity"] == true }
c8 if { input["recipient_active_public_health_authority"] == true }
c9 if { input["recipient_active_government_authority"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c12 if { input["data_is_phi"] == true }
c13 if { input["purpose_is_reports_of_child_abuse"] == true }
c14 if { c7; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_belongs_government_authority"] == true }
c18 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c19 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["purpose_is_reports_of_abuse"] == true }
c22 if { input["oracle_is_required_by_law"] == true }
c23 if { input["oracle_individual_has_agreed"] == true }
c24 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c25 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c26 if { input["subject_holds_incapacitated"] == true }
c27 if { input["oracle_official_assures_not_used_against_subject"] == true }
c28 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c29 if { c26; c27; c28 }
c30 if { c25 }
c30 if { c29 }
c31 if { c24; c30 }
c32 if { c22 }
c32 if { c23 }
c32 if { c31 }
c33 if { c16; c17; c18; c19; c20; c21; c32 }
c34 if { not c33 }
c35 if { c1; c2; c3; c4; c5; c6; c15; c34 }
c36 if { input["action_id"] == "send-info" }
c37 if { input["sender_active_financial_institution"] == true }
c38 if { input["recipient_active_affiliate_of_sender"] == false }
c39 if { input["subject_holds_consumer_of_sender"] == true }
c40 if { input["data_is_npi"] == true }
c41 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c42 if { input["history_consumer_opted_out_since_notice"] == false }
c43 if { c41; c42 }
c44 if { not c43 }
c45 if { c36; c37; c38; c39; c40; c44 }
c46 if { not c45 }
c47 if { c35; c46 }
rule_0 if { c47 }
c48 if { input["action_id"] == "send-info" }
c49 if { input["sender_active_financial_institution"] == true }
c50 if { input["recipient_active_affiliate_of_sender"] == false }
c51 if { input["subject_holds_consumer_of_sender"] == true }
c52 if { input["data_is_npi"] == true }
c53 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c54 if { input["history_consumer_opted_out_since_notice"] == false }
c55 if { c53; c54 }
c56 if { not c55 }
c57 if { c48; c49; c50; c51; c52; c56 }
rule_1 if { c57 }
