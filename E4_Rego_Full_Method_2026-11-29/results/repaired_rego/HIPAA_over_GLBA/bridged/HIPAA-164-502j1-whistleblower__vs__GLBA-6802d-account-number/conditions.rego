package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c2 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c3 if { c1 }
c3 if { c2 }
c4 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c5 if { input["recipient_active_oversight_agency"] == true }
c6 if { input["recipient_active_public_health_authority"] == true }
c7 if { c5 }
c7 if { c6 }
c8 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c9 if { c7; c8 }
c10 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c11 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c12 if { c10; c11 }
c13 if { input["recipient_active_attorney_of_sender"] == true }
c14 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c15 if { c13; c14 }
c16 if { c9 }
c16 if { c12 }
c16 if { c15 }
c17 if { input["data_is_phi"] == true }
c18 if { c0; c3; c4; c16; c17 }
c19 if { not c18 }
c20 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c24 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c27 if { input["recipient_active_oversight_agency"] == true }
c28 if { input["recipient_active_public_health_authority"] == true }
c29 if { c27 }
c29 if { c28 }
c30 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c31 if { c29; c30 }
c32 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c33 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c34 if { c32; c33 }
c35 if { input["recipient_active_attorney_of_sender"] == true }
c36 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c37 if { c35; c36 }
c38 if { c31 }
c38 if { c34 }
c38 if { c37 }
c39 if { input["data_is_phi"] == true }
c40 if { c22; c25; c26; c38; c39 }
rule_0 if { c40 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_financial_institution"] == true }
c43 if { input["recipient_active_affiliate_of_sender"] == false }
c44 if { input["subject_holds_consumer_of_sender"] == true }
c45 if { input["data_is_account_number"] == true }
c46 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c47 if { input["recipient_active_consumer_reporting_agency"] == false }
c48 if { c41; c42; c43; c44; c45; c46; c47 }
c49 if { input["action_id"] == "send-info" }
c50 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c51 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c52 if { c50 }
c52 if { c51 }
c53 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c54 if { input["recipient_active_oversight_agency"] == true }
c55 if { input["recipient_active_public_health_authority"] == true }
c56 if { c54 }
c56 if { c55 }
c57 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c58 if { c56; c57 }
c59 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c60 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c61 if { c59; c60 }
c62 if { input["recipient_active_attorney_of_sender"] == true }
c63 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c64 if { c62; c63 }
c65 if { c58 }
c65 if { c61 }
c65 if { c64 }
c66 if { input["data_is_phi"] == true }
c67 if { c49; c52; c53; c65; c66 }
c68 if { not c67 }
c69 if { c48; c68 }
rule_1 if { c69 }
