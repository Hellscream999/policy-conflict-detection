package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_law_enforcement"] == true }
c5 if { input["oracle_required_by_law"] == true }
c6 if { input["sender_active_covered_entity"] == true }
c7 if { input["recipient_active_public_health_authority"] == true }
c8 if { input["recipient_active_government_authority"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c11 if { input["data_is_phi"] == true }
c12 if { input["purpose_is_reports_of_child_abuse"] == true }
c13 if { c6; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_covered_entity"] == true }
c16 if { input["recipient_belongs_government_authority"] == true }
c17 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c18 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_reports_of_abuse"] == true }
c21 if { input["oracle_is_required_by_law"] == true }
c22 if { input["oracle_individual_has_agreed"] == true }
c23 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c24 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c25 if { input["subject_holds_incapacitated"] == true }
c26 if { input["oracle_official_assures_not_used_against_subject"] == true }
c27 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c28 if { c25; c26; c27 }
c29 if { c24 }
c29 if { c28 }
c30 if { c23; c29 }
c31 if { c21 }
c31 if { c22 }
c31 if { c30 }
c32 if { c15; c16; c17; c18; c19; c20; c31 }
c33 if { not c32 }
c34 if { c0; c1; c2; c3; c4; c5; c14; c33 }
c35 if { not c34 }
c36 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c37 if { c35 }
c37 if { c36 }
c38 if { input["action_id"] == "send-info" }
c39 if { input["sender_active_covered_entity"] == true }
c40 if { input["recipient_active_law_enforcement_official"] == true }
c41 if { input["data_is_phi"] == true }
c42 if { input["purpose_is_law_enforcement"] == true }
c43 if { input["oracle_required_by_law"] == true }
c44 if { input["sender_active_covered_entity"] == true }
c45 if { input["recipient_active_public_health_authority"] == true }
c46 if { input["recipient_active_government_authority"] == true }
c47 if { c45 }
c47 if { c46 }
c48 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c49 if { input["data_is_phi"] == true }
c50 if { input["purpose_is_reports_of_child_abuse"] == true }
c51 if { c44; c47; c48; c49; c50 }
c52 if { not c51 }
c53 if { input["sender_active_covered_entity"] == true }
c54 if { input["recipient_belongs_government_authority"] == true }
c55 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c56 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c57 if { input["data_is_phi"] == true }
c58 if { input["purpose_is_reports_of_abuse"] == true }
c59 if { input["oracle_is_required_by_law"] == true }
c60 if { input["oracle_individual_has_agreed"] == true }
c61 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c62 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c63 if { input["subject_holds_incapacitated"] == true }
c64 if { input["oracle_official_assures_not_used_against_subject"] == true }
c65 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c66 if { c63; c64; c65 }
c67 if { c62 }
c67 if { c66 }
c68 if { c61; c67 }
c69 if { c59 }
c69 if { c60 }
c69 if { c68 }
c70 if { c53; c54; c55; c56; c57; c58; c69 }
c71 if { not c70 }
c72 if { c38; c39; c40; c41; c42; c43; c52; c71 }
rule_0 if { c72 }
c73 if { input["action_id"] == "send-info" }
c74 if { input["sender_active_financial_institution"] == true }
c75 if { input["recipient_active_affiliate_of_sender"] == false }
c76 if { input["subject_holds_consumer_of_sender"] == true }
c77 if { input["data_is_npi"] == true }
c78 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c79 if { input["history_consumer_opted_out_since_notice"] == false }
c80 if { c78; c79 }
c81 if { not c80 }
c82 if { c73; c74; c75; c76; c77; c81 }
c83 if { input["action_id"] == "send-info" }
c84 if { input["sender_active_covered_entity"] == true }
c85 if { input["recipient_active_law_enforcement_official"] == true }
c86 if { input["data_is_phi"] == true }
c87 if { input["purpose_is_law_enforcement"] == true }
c88 if { input["oracle_required_by_law"] == true }
c89 if { input["sender_active_covered_entity"] == true }
c90 if { input["recipient_active_public_health_authority"] == true }
c91 if { input["recipient_active_government_authority"] == true }
c92 if { c90 }
c92 if { c91 }
c93 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c94 if { input["data_is_phi"] == true }
c95 if { input["purpose_is_reports_of_child_abuse"] == true }
c96 if { c89; c92; c93; c94; c95 }
c97 if { not c96 }
c98 if { input["sender_active_covered_entity"] == true }
c99 if { input["recipient_belongs_government_authority"] == true }
c100 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c101 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c102 if { input["data_is_phi"] == true }
c103 if { input["purpose_is_reports_of_abuse"] == true }
c104 if { input["oracle_is_required_by_law"] == true }
c105 if { input["oracle_individual_has_agreed"] == true }
c106 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c107 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c108 if { input["subject_holds_incapacitated"] == true }
c109 if { input["oracle_official_assures_not_used_against_subject"] == true }
c110 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c111 if { c108; c109; c110 }
c112 if { c107 }
c112 if { c111 }
c113 if { c106; c112 }
c114 if { c104 }
c114 if { c105 }
c114 if { c113 }
c115 if { c98; c99; c100; c101; c102; c103; c114 }
c116 if { not c115 }
c117 if { c83; c84; c85; c86; c87; c88; c97; c116 }
c118 if { not c117 }
c119 if { c82; c118 }
rule_1 if { c119 }
