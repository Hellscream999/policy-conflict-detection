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
c27 if { input["data_is_account_number"] == true }
c28 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c29 if { input["recipient_active_consumer_reporting_agency"] == false }
c30 if { c23; c24; c25; c26; c27; c28; c29 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["recipient_belongs_government_authority"] == true }
c34 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c35 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c36 if { input["data_is_phi"] == true }
c37 if { input["purpose_is_reports_of_abuse"] == true }
c38 if { input["oracle_is_required_by_law"] == true }
c39 if { input["oracle_individual_has_agreed"] == true }
c40 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c41 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c42 if { input["subject_holds_incapacitated"] == true }
c43 if { input["oracle_official_assures_not_used_against_subject"] == true }
c44 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c45 if { c42; c43; c44 }
c46 if { c41 }
c46 if { c45 }
c47 if { c40; c46 }
c48 if { c38 }
c48 if { c39 }
c48 if { c47 }
c49 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c50 if { input["oracle_believes_notice_would_risk_subject"] == true }
c51 if { c49 }
c51 if { c50 }
c52 if { c31; c32; c33; c34; c35; c36; c37; c48; c51 }
c53 if { not c52 }
c54 if { c30; c53 }
rule_1 if { c54 }
