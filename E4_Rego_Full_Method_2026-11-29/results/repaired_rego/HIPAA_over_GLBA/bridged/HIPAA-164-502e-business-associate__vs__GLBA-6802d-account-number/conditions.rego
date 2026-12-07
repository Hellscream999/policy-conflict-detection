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
c55 if { input["data_is_account_number"] == true }
c56 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c57 if { input["recipient_active_consumer_reporting_agency"] == false }
c58 if { c51; c52; c53; c54; c55; c56; c57 }
c59 if { input["action_id"] == "send-info" }
c60 if { input["sender_active_covered_entity"] == true }
c61 if { input["recipient_active_business_associate_of_sender"] == true }
c62 if { input["data_is_phi"] == true }
c63 if { input["history_business_associate_contract_164_504e_sent"] == true }
c64 if { input["sender_active_covered_entity"] == true }
c65 if { input["recipient_active_provider_of_subject"] == true }
c66 if { input["purpose_is_treatment"] == true }
c67 if { c64; c65; c66 }
c68 if { not c67 }
c69 if { input["sender_active_group_health_plan_or_its_issuer_or_hmo"] == true }
c70 if { input["recipient_active_sponsor_of_that_group_health_plan"] == true }
c71 if { input["oracle_requirements_164_504f_apply_and_met"] == true }
c72 if { c69; c70; c71 }
c73 if { not c72 }
c74 if { input["sender_active_agency"] == true }
c75 if { input["recipient_active_government_health_plan"] == true }
c76 if { input["oracle_sender_determines_recipient_eligibility"] == true }
c77 if { input["history_recipient_collected_eligibility_info"] == false }
c78 if { c76 }
c78 if { c77 }
c79 if { input["purpose_is_determine_eligibility_enrollment"] == true }
c80 if { c74; c75; c78; c79 }
c81 if { not c80 }
c82 if { c59; c60; c61; c62; c63; c68; c73; c81 }
c83 if { not c82 }
c84 if { c58; c83 }
rule_1 if { c84 }
