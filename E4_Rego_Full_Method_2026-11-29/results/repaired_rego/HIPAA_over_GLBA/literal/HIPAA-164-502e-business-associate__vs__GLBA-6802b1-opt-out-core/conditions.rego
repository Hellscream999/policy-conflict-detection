package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_business_associate_of_sender"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["history_business_associate_contract_164_504e_sent"] == true }
c6 if { input["sender_active_covered_entity"] == true }
c7 if { input["recipient_active_provider_of_subject"] == true }
c8 if { input["purpose_is_treatment"] == true }
c9 if { c6; c7; c8 }
c10 if { not c9 }
c11 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c12 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c13 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c14 if { c11; c12; c13 }
c15 if { not c14 }
c16 if { input["sender_active_agency"] == true }
c17 if { input["recipient_active_government_health_plan"] == true }
c18 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c19 if { input["history_recipient_collected_eligibility_info"] == false }
c20 if { c18 }
c20 if { c19 }
c21 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c22 if { c16; c17; c20; c21 }
c23 if { not c22 }
c24 if { c1; c2; c3; c4; c5; c10; c15; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c31 if { input["history_consumer_opted_out_since_notice"] == false }
c32 if { c30; c31 }
c33 if { not c32 }
c34 if { c25; c26; c27; c28; c29; c33 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_covered_entity"] == true }
c37 if { input["recipient_active_business_associate_of_sender"] == true }
c38 if { input["data_is_phi"] == true }
c39 if { input["history_business_associate_contract_164_504e_sent"] == true }
c40 if { input["sender_active_covered_entity"] == true }
c41 if { input["recipient_active_provider_of_subject"] == true }
c42 if { input["purpose_is_treatment"] == true }
c43 if { c40; c41; c42 }
c44 if { not c43 }
c45 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c46 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c47 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c48 if { c45; c46; c47 }
c49 if { not c48 }
c50 if { input["sender_active_agency"] == true }
c51 if { input["recipient_active_government_health_plan"] == true }
c52 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c53 if { input["history_recipient_collected_eligibility_info"] == false }
c54 if { c52 }
c54 if { c53 }
c55 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c56 if { c50; c51; c54; c55 }
c57 if { not c56 }
c58 if { c35; c36; c37; c38; c39; c44; c49; c57 }
c59 if { not c58 }
c60 if { c34; c59 }
rule_1 if { c60 }
