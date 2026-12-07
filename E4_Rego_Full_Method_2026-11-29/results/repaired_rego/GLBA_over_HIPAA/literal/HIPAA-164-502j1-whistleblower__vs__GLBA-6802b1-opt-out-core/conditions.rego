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
c30 if { not c29 }
c31 if { c19; c30 }
rule_0 if { c31 }
c32 if { input["action_id"] == "send-info" }
c33 if { input["sender_active_financial_institution"] == true }
c34 if { input["recipient_active_affiliate_of_sender"] == false }
c35 if { input["subject_holds_consumer_of_sender"] == true }
c36 if { input["data_is_npi"] == true }
c37 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c38 if { input["history_consumer_opted_out_since_notice"] == false }
c39 if { c37; c38 }
c40 if { not c39 }
c41 if { c32; c33; c34; c35; c36; c40 }
rule_1 if { c41 }
