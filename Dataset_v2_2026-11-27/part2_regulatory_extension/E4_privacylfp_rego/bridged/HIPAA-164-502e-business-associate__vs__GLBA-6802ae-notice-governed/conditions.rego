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
c56 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c57 if { not c56 }
c58 if { input["purpose_is_process_consumer_authorized_service"] == true }
c59 if { input["purpose_is_maintain_consumer_account"] == true }
c60 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["history_consumer_consent_for_disclosure_received"] == true }
c64 if { not c63 }
c65 if { input["purpose_is_protect_records_security"] == true }
c66 if { input["purpose_is_fraud_prevention"] == true }
c67 if { input["purpose_is_required_risk_control"] == true }
c68 if { input["purpose_is_resolve_customer_dispute"] == true }
c69 if { input["recipient_active_beneficial_interest_holder"] == true }
c70 if { input["recipient_active_financial_representative_of_subject"] == true }
c71 if { c65 }
c71 if { c66 }
c71 if { c67 }
c71 if { c68 }
c71 if { c69 }
c71 if { c70 }
c72 if { not c71 }
c73 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c74 if { input["recipient_active_guaranty_agency"] == true }
c75 if { input["recipient_active_rating_agency_of_sender"] == true }
c76 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c77 if { input["recipient_active_attorney_of_sender"] == true }
c78 if { input["recipient_active_accountant_of_sender"] == true }
c79 if { input["recipient_active_auditor_of_sender"] == true }
c80 if { c73 }
c80 if { c74 }
c80 if { c75 }
c80 if { c76 }
c80 if { c77 }
c80 if { c78 }
c80 if { c79 }
c81 if { not c80 }
c82 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c83 if { input["oracle_in_accordance_with_rfpa"] == true }
c84 if { input["recipient_active_law_enforcement_agency"] == true }
c85 if { input["recipient_active_self_regulatory_org"] == true }
c86 if { input["purpose_is_public_safety_investigation"] == true }
c87 if { c82 }
c87 if { c83 }
c87 if { c84 }
c87 if { c85 }
c87 if { c86 }
c88 if { not c87 }
c89 if { input["recipient_active_consumer_reporting_agency"] == true }
c90 if { input["oracle_in_accordance_with_fcra"] == true }
c91 if { c89; c90 }
c92 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c93 if { c91 }
c93 if { c92 }
c94 if { not c93 }
c95 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c96 if { input["subject_holds_consumer_of_that_unit"] == true }
c97 if { c95; c96 }
c98 if { not c97 }
c99 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c100 if { input["purpose_is_compliance_with_investigation"] == true }
c101 if { input["purpose_is_compliance_with_summons"] == true }
c102 if { input["history_message_responds_to_request_from_recipient"] == true }
c103 if { input["recipient_active_judicial_process"] == true }
c104 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c105 if { c103 }
c105 if { c104 }
c106 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c107 if { c102; c105; c106 }
c108 if { c99 }
c108 if { c100 }
c108 if { c101 }
c108 if { c107 }
c109 if { not c108 }
c110 if { c51; c52; c53; c54; c55; c57; c62; c64; c72; c81; c88; c94; c98; c109 }
rule_1 if { c110 }
