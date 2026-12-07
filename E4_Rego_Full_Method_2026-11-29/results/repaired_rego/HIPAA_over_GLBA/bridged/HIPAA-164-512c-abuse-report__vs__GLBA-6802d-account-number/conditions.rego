package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_belongs_government_authority"] == true }
c3 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c4 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_reports_of_abuse"] == true }
c7 if { input["oracle_is_required_by_law"] == true }
c8 if { input["oracle_individual_has_agreed"] == true }
c9 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c10 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c11 if { input["subject_holds_incapacitated"] == true }
c12 if { input["oracle_official_assures_not_used_against_subject"] == true }
c13 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c14 if { c11; c12; c13 }
c15 if { c10 }
c15 if { c14 }
c16 if { c9; c15 }
c17 if { c7 }
c17 if { c8 }
c17 if { c16 }
c18 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c19 if { input["oracle_believes_notice_would_risk_subject"] == true }
c20 if { c18 }
c20 if { c19 }
c21 if { c0; c1; c2; c3; c4; c5; c6; c17; c20 }
c22 if { not c21 }
c23 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c24 if { c22 }
c24 if { c23 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_covered_entity"] == true }
c27 if { input["recipient_belongs_government_authority"] == true }
c28 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c29 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c30 if { input["data_is_phi"] == true }
c31 if { input["purpose_is_reports_of_abuse"] == true }
c32 if { input["oracle_is_required_by_law"] == true }
c33 if { input["oracle_individual_has_agreed"] == true }
c34 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c35 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c36 if { input["subject_holds_incapacitated"] == true }
c37 if { input["oracle_official_assures_not_used_against_subject"] == true }
c38 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c39 if { c36; c37; c38 }
c40 if { c35 }
c40 if { c39 }
c41 if { c34; c40 }
c42 if { c32 }
c42 if { c33 }
c42 if { c41 }
c43 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c44 if { input["oracle_believes_notice_would_risk_subject"] == true }
c45 if { c43 }
c45 if { c44 }
c46 if { c25; c26; c27; c28; c29; c30; c31; c42; c45 }
rule_0 if { c46 }
c47 if { input["action_id"] == "send-info" }
c48 if { input["sender_active_financial_institution"] == true }
c49 if { input["recipient_active_affiliate_of_sender"] == false }
c50 if { input["subject_holds_consumer_of_sender"] == true }
c51 if { input["data_is_account_number"] == true }
c52 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c53 if { input["recipient_active_consumer_reporting_agency"] == false }
c54 if { c47; c48; c49; c50; c51; c52; c53 }
c55 if { input["action_id"] == "send-info" }
c56 if { input["sender_active_covered_entity"] == true }
c57 if { input["recipient_belongs_government_authority"] == true }
c58 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c59 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c60 if { input["data_is_phi"] == true }
c61 if { input["purpose_is_reports_of_abuse"] == true }
c62 if { input["oracle_is_required_by_law"] == true }
c63 if { input["oracle_individual_has_agreed"] == true }
c64 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c65 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c66 if { input["subject_holds_incapacitated"] == true }
c67 if { input["oracle_official_assures_not_used_against_subject"] == true }
c68 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c69 if { c66; c67; c68 }
c70 if { c65 }
c70 if { c69 }
c71 if { c64; c70 }
c72 if { c62 }
c72 if { c63 }
c72 if { c71 }
c73 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c74 if { input["oracle_believes_notice_would_risk_subject"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { c55; c56; c57; c58; c59; c60; c61; c72; c75 }
c77 if { not c76 }
c78 if { c54; c77 }
rule_1 if { c78 }
