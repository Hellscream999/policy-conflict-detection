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
rule_0 if { c35 }
c36 if { input["action_id"] == "send-info" }
c37 if { input["sender_active_financial_institution"] == true }
c38 if { input["recipient_active_affiliate_of_sender"] == false }
c39 if { input["subject_holds_consumer_of_sender"] == true }
c40 if { input["data_is_account_number"] == true }
c41 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c42 if { input["recipient_active_consumer_reporting_agency"] == false }
c43 if { c36; c37; c38; c39; c40; c41; c42 }
c44 if { input["action_id"] == "send-info" }
c45 if { input["sender_active_covered_entity"] == true }
c46 if { input["recipient_active_law_enforcement_official"] == true }
c47 if { input["data_is_phi"] == true }
c48 if { input["purpose_is_law_enforcement"] == true }
c49 if { input["oracle_required_by_law"] == true }
c50 if { input["sender_active_covered_entity"] == true }
c51 if { input["recipient_active_public_health_authority"] == true }
c52 if { input["recipient_active_government_authority"] == true }
c53 if { c51 }
c53 if { c52 }
c54 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c55 if { input["data_is_phi"] == true }
c56 if { input["purpose_is_reports_of_child_abuse"] == true }
c57 if { c50; c53; c54; c55; c56 }
c58 if { not c57 }
c59 if { input["sender_active_covered_entity"] == true }
c60 if { input["recipient_belongs_government_authority"] == true }
c61 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c62 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c63 if { input["data_is_phi"] == true }
c64 if { input["purpose_is_reports_of_abuse"] == true }
c65 if { input["oracle_is_required_by_law"] == true }
c66 if { input["oracle_individual_has_agreed"] == true }
c67 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c68 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c69 if { input["subject_holds_incapacitated"] == true }
c70 if { input["oracle_official_assures_not_used_against_subject"] == true }
c71 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c72 if { c69; c70; c71 }
c73 if { c68 }
c73 if { c72 }
c74 if { c67; c73 }
c75 if { c65 }
c75 if { c66 }
c75 if { c74 }
c76 if { c59; c60; c61; c62; c63; c64; c75 }
c77 if { not c76 }
c78 if { c44; c45; c46; c47; c48; c49; c58; c77 }
c79 if { not c78 }
c80 if { c43; c79 }
rule_1 if { c80 }
