package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c3 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c6 if { input["recipient_active_oversight_agency"] == true }
c7 if { input["recipient_active_public_health_authority"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c10 if { c8; c9 }
c11 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c12 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c13 if { c11; c12 }
c14 if { input["recipient_active_attorney_of_sender"] == true }
c15 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c16 if { c14; c15 }
c17 if { c10 }
c17 if { c13 }
c17 if { c16 }
c18 if { input["data_is_phi"] == true }
c19 if { c1; c4; c5; c17; c18 }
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
c29 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c30 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c31 if { c29 }
c31 if { c30 }
c32 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c33 if { input["recipient_active_oversight_agency"] == true }
c34 if { input["recipient_active_public_health_authority"] == true }
c35 if { c33 }
c35 if { c34 }
c36 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c37 if { c35; c36 }
c38 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c39 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c40 if { c38; c39 }
c41 if { input["recipient_active_attorney_of_sender"] == true }
c42 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c43 if { c41; c42 }
c44 if { c37 }
c44 if { c40 }
c44 if { c43 }
c45 if { input["data_is_phi"] == true }
c46 if { c28; c31; c32; c44; c45 }
c47 if { not c46 }
c48 if { c27; c47 }
rule_1 if { c48 }
