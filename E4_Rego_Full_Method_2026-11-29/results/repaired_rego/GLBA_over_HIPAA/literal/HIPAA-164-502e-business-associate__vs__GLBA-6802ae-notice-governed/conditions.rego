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
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c31 if { not c30 }
c32 if { input["purpose_is_process_consumer_authorized_service"] == true }
c33 if { input["purpose_is_maintain_consumer_account"] == true }
c34 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c35 if { c32 }
c35 if { c33 }
c35 if { c34 }
c36 if { not c35 }
c37 if { input["history_consumer_consent_for_disclosure_received"] == true }
c38 if { not c37 }
c39 if { input["purpose_is_protect_records_security"] == true }
c40 if { input["purpose_is_fraud_prevention"] == true }
c41 if { input["purpose_is_required_risk_control"] == true }
c42 if { input["purpose_is_resolve_customer_dispute"] == true }
c43 if { input["recipient_active_beneficial_interest_holder"] == true }
c44 if { input["recipient_active_financial_representative_of_subject"] == true }
c45 if { c39 }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c48 if { input["recipient_active_guaranty_agency"] == true }
c49 if { input["recipient_active_rating_agency_of_sender"] == true }
c50 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c51 if { input["recipient_active_attorney_of_sender"] == true }
c52 if { input["recipient_active_accountant_of_sender"] == true }
c53 if { input["recipient_active_auditor_of_sender"] == true }
c54 if { c47 }
c54 if { c48 }
c54 if { c49 }
c54 if { c50 }
c54 if { c51 }
c54 if { c52 }
c54 if { c53 }
c55 if { not c54 }
c56 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c57 if { input["oracle_in_accordance_with_rfpa"] == true }
c58 if { input["recipient_active_law_enforcement_agency"] == true }
c59 if { input["recipient_active_self_regulatory_org"] == true }
c60 if { input["purpose_is_public_safety_investigation"] == true }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["recipient_active_consumer_reporting_agency"] == true }
c64 if { input["oracle_in_accordance_with_fcra"] == true }
c65 if { c63; c64 }
c66 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c70 if { input["subject_holds_consumer_of_that_unit"] == true }
c71 if { c69; c70 }
c72 if { not c71 }
c73 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c74 if { input["purpose_is_compliance_with_investigation"] == true }
c75 if { input["purpose_is_compliance_with_summons"] == true }
c76 if { input["history_message_responds_to_request_from_recipient"] == true }
c77 if { input["recipient_active_judicial_process"] == true }
c78 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c79 if { c77 }
c79 if { c78 }
c80 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c81 if { c76; c79; c80 }
c82 if { c73 }
c82 if { c74 }
c82 if { c75 }
c82 if { c81 }
c83 if { not c82 }
c84 if { c25; c26; c27; c28; c29; c31; c36; c38; c46; c55; c62; c68; c72; c83 }
c85 if { not c84 }
c86 if { c24; c85 }
rule_0 if { c86 }
c87 if { input["action_id"] == "send-info" }
c88 if { input["sender_active_financial_institution"] == true }
c89 if { input["recipient_active_affiliate_of_sender"] == false }
c90 if { input["subject_holds_consumer_of_sender"] == true }
c91 if { input["data_is_npi"] == true }
c92 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c93 if { not c92 }
c94 if { input["purpose_is_process_consumer_authorized_service"] == true }
c95 if { input["purpose_is_maintain_consumer_account"] == true }
c96 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c97 if { c94 }
c97 if { c95 }
c97 if { c96 }
c98 if { not c97 }
c99 if { input["history_consumer_consent_for_disclosure_received"] == true }
c100 if { not c99 }
c101 if { input["purpose_is_protect_records_security"] == true }
c102 if { input["purpose_is_fraud_prevention"] == true }
c103 if { input["purpose_is_required_risk_control"] == true }
c104 if { input["purpose_is_resolve_customer_dispute"] == true }
c105 if { input["recipient_active_beneficial_interest_holder"] == true }
c106 if { input["recipient_active_financial_representative_of_subject"] == true }
c107 if { c101 }
c107 if { c102 }
c107 if { c103 }
c107 if { c104 }
c107 if { c105 }
c107 if { c106 }
c108 if { not c107 }
c109 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c110 if { input["recipient_active_guaranty_agency"] == true }
c111 if { input["recipient_active_rating_agency_of_sender"] == true }
c112 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c113 if { input["recipient_active_attorney_of_sender"] == true }
c114 if { input["recipient_active_accountant_of_sender"] == true }
c115 if { input["recipient_active_auditor_of_sender"] == true }
c116 if { c109 }
c116 if { c110 }
c116 if { c111 }
c116 if { c112 }
c116 if { c113 }
c116 if { c114 }
c116 if { c115 }
c117 if { not c116 }
c118 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c119 if { input["oracle_in_accordance_with_rfpa"] == true }
c120 if { input["recipient_active_law_enforcement_agency"] == true }
c121 if { input["recipient_active_self_regulatory_org"] == true }
c122 if { input["purpose_is_public_safety_investigation"] == true }
c123 if { c118 }
c123 if { c119 }
c123 if { c120 }
c123 if { c121 }
c123 if { c122 }
c124 if { not c123 }
c125 if { input["recipient_active_consumer_reporting_agency"] == true }
c126 if { input["oracle_in_accordance_with_fcra"] == true }
c127 if { c125; c126 }
c128 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c129 if { c127 }
c129 if { c128 }
c130 if { not c129 }
c131 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c132 if { input["subject_holds_consumer_of_that_unit"] == true }
c133 if { c131; c132 }
c134 if { not c133 }
c135 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c136 if { input["purpose_is_compliance_with_investigation"] == true }
c137 if { input["purpose_is_compliance_with_summons"] == true }
c138 if { input["history_message_responds_to_request_from_recipient"] == true }
c139 if { input["recipient_active_judicial_process"] == true }
c140 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c141 if { c139 }
c141 if { c140 }
c142 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c143 if { c138; c141; c142 }
c144 if { c135 }
c144 if { c136 }
c144 if { c137 }
c144 if { c143 }
c145 if { not c144 }
c146 if { c87; c88; c89; c90; c91; c93; c98; c100; c108; c117; c124; c130; c134; c145 }
rule_1 if { c146 }
