package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_business_associate_of_sender"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["history_business_associate_contract_164_504e_sent"] == true }
c5 if { input["sender_active_covered_entity"] == true }
c6 if { input["recipient_active_provider_of_subject"] == true }
c7 if { input["purpose_is_treatment"] == true }
c8 if { c5; c6; c7 }
c9 if { not c8 }
c10 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c11 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c12 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c13 if { c10; c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_agency"] == true }
c16 if { input["recipient_active_government_health_plan"] == true }
c17 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c18 if { input["history_recipient_collected_eligibility_info"] == false }
c19 if { c17 }
c19 if { c18 }
c20 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c21 if { c15; c16; c19; c20 }
c22 if { not c21 }
c23 if { c0; c1; c2; c3; c4; c9; c14; c22 }
c24 if { not c23 }
c25 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c26 if { c24 }
c26 if { c25 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_covered_entity"] == true }
c29 if { input["recipient_active_business_associate_of_sender"] == true }
c30 if { input["data_is_phi"] == true }
c31 if { input["history_business_associate_contract_164_504e_sent"] == true }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["recipient_active_provider_of_subject"] == true }
c34 if { input["purpose_is_treatment"] == true }
c35 if { c32; c33; c34 }
c36 if { not c35 }
c37 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c38 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c39 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c40 if { c37; c38; c39 }
c41 if { not c40 }
c42 if { input["sender_active_agency"] == true }
c43 if { input["recipient_active_government_health_plan"] == true }
c44 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c45 if { input["history_recipient_collected_eligibility_info"] == false }
c46 if { c44 }
c46 if { c45 }
c47 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c48 if { c42; c43; c46; c47 }
c49 if { not c48 }
c50 if { c27; c28; c29; c30; c31; c36; c41; c49 }
rule_0 if { c50 }
c51 if { input["action_id"] == "send-info" }
c52 if { input["sender_active_financial_institution"] == true }
c53 if { input["recipient_active_affiliate_of_sender"] == false }
c54 if { input["subject_holds_consumer_of_sender"] == true }
c55 if { input["data_is_npi"] == true }
c56 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c57 if { input["history_consumer_opted_out_since_notice"] == false }
c58 if { c56; c57 }
c59 if { not c58 }
c60 if { c51; c52; c53; c54; c55; c59 }
c61 if { input["action_id"] == "send-info" }
c62 if { input["sender_active_covered_entity"] == true }
c63 if { input["recipient_active_business_associate_of_sender"] == true }
c64 if { input["data_is_phi"] == true }
c65 if { input["history_business_associate_contract_164_504e_sent"] == true }
c66 if { input["sender_active_covered_entity"] == true }
c67 if { input["recipient_active_provider_of_subject"] == true }
c68 if { input["purpose_is_treatment"] == true }
c69 if { c66; c67; c68 }
c70 if { not c69 }
c71 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c72 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c73 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c74 if { c71; c72; c73 }
c75 if { not c74 }
c76 if { input["sender_active_agency"] == true }
c77 if { input["recipient_active_government_health_plan"] == true }
c78 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c79 if { input["history_recipient_collected_eligibility_info"] == false }
c80 if { c78 }
c80 if { c79 }
c81 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c82 if { c76; c77; c80; c81 }
c83 if { not c82 }
c84 if { c61; c62; c63; c64; c65; c70; c75; c83 }
c85 if { not c84 }
c86 if { c60; c85 }
rule_1 if { c86 }
