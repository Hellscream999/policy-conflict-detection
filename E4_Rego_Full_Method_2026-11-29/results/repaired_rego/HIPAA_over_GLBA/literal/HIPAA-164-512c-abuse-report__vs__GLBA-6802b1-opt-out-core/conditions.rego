package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_belongs_government_authority"] == true }
c4 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c5 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_reports_of_abuse"] == true }
c8 if { input["oracle_is_required_by_law"] == true }
c9 if { input["oracle_individual_has_agreed"] == true }
c10 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c11 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c12 if { input["subject_holds_incapacitated"] == true }
c13 if { input["oracle_official_assures_not_used_against_subject"] == true }
c14 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c15 if { c12; c13; c14 }
c16 if { c11 }
c16 if { c15 }
c17 if { c10; c16 }
c18 if { c8 }
c18 if { c9 }
c18 if { c17 }
c19 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c20 if { input["oracle_believes_notice_would_risk_subject"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { c1; c2; c3; c4; c5; c6; c7; c18; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c29 if { input["history_consumer_opted_out_since_notice"] == false }
c30 if { c28; c29 }
c31 if { not c30 }
c32 if { c23; c24; c25; c26; c27; c31 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_covered_entity"] == true }
c35 if { input["recipient_belongs_government_authority"] == true }
c36 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c37 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c38 if { input["data_is_phi"] == true }
c39 if { input["purpose_is_reports_of_abuse"] == true }
c40 if { input["oracle_is_required_by_law"] == true }
c41 if { input["oracle_individual_has_agreed"] == true }
c42 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c43 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c44 if { input["subject_holds_incapacitated"] == true }
c45 if { input["oracle_official_assures_not_used_against_subject"] == true }
c46 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c47 if { c44; c45; c46 }
c48 if { c43 }
c48 if { c47 }
c49 if { c42; c48 }
c50 if { c40 }
c50 if { c41 }
c50 if { c49 }
c51 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c52 if { input["oracle_believes_notice_would_risk_subject"] == true }
c53 if { c51 }
c53 if { c52 }
c54 if { c33; c34; c35; c36; c37; c38; c39; c50; c53 }
c55 if { not c54 }
c56 if { c32; c55 }
rule_1 if { c56 }
