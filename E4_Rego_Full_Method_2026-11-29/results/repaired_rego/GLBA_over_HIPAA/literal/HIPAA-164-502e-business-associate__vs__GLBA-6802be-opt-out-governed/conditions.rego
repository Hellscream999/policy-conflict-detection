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
c30 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c31 if { input["history_consumer_opted_out_since_notice"] == false }
c32 if { c30; c31 }
c33 if { not c32 }
c34 if { input["sender_active_financial_institution"] == true }
c35 if { input["recipient_active_affiliate_of_sender"] == false }
c36 if { input["subject_holds_consumer_of_sender"] == true }
c37 if { input["data_is_npi"] == true }
c38 if { input["purpose_is_perform_services_for_sender"] == true }
c39 if { input["history_notice_of_potential_disclosure"] == "none" }
c40 if { not c39 }
c41 if { input["oracle_confidentiality_agreement_exists"] == true }
c42 if { c34; c35; c36; c37; c38; c40; c41 }
c43 if { not c42 }
c44 if { input["purpose_is_process_consumer_authorized_service"] == true }
c45 if { input["purpose_is_maintain_consumer_account"] == true }
c46 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["history_consumer_consent_for_disclosure_received"] == true }
c50 if { not c49 }
c51 if { input["purpose_is_protect_records_security"] == true }
c52 if { input["purpose_is_fraud_prevention"] == true }
c53 if { input["purpose_is_required_risk_control"] == true }
c54 if { input["purpose_is_resolve_customer_dispute"] == true }
c55 if { input["recipient_active_beneficial_interest_holder"] == true }
c56 if { input["recipient_active_financial_representative_of_subject"] == true }
c57 if { c51 }
c57 if { c52 }
c57 if { c53 }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c60 if { input["recipient_active_guaranty_agency"] == true }
c61 if { input["recipient_active_rating_agency_of_sender"] == true }
c62 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c63 if { input["recipient_active_attorney_of_sender"] == true }
c64 if { input["recipient_active_accountant_of_sender"] == true }
c65 if { input["recipient_active_auditor_of_sender"] == true }
c66 if { c59 }
c66 if { c60 }
c66 if { c61 }
c66 if { c62 }
c66 if { c63 }
c66 if { c64 }
c66 if { c65 }
c67 if { not c66 }
c68 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c69 if { input["oracle_in_accordance_with_rfpa"] == true }
c70 if { input["recipient_active_law_enforcement_agency"] == true }
c71 if { input["recipient_active_self_regulatory_org"] == true }
c72 if { input["purpose_is_public_safety_investigation"] == true }
c73 if { c68 }
c73 if { c69 }
c73 if { c70 }
c73 if { c71 }
c73 if { c72 }
c74 if { not c73 }
c75 if { input["recipient_active_consumer_reporting_agency"] == true }
c76 if { input["oracle_in_accordance_with_fcra"] == true }
c77 if { c75; c76 }
c78 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c79 if { c77 }
c79 if { c78 }
c80 if { not c79 }
c81 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c82 if { input["subject_holds_consumer_of_that_unit"] == true }
c83 if { c81; c82 }
c84 if { not c83 }
c85 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c86 if { input["purpose_is_compliance_with_investigation"] == true }
c87 if { input["purpose_is_compliance_with_summons"] == true }
c88 if { input["history_message_responds_to_request_from_recipient"] == true }
c89 if { input["recipient_active_judicial_process"] == true }
c90 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c91 if { c89 }
c91 if { c90 }
c92 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c93 if { c88; c91; c92 }
c94 if { c85 }
c94 if { c86 }
c94 if { c87 }
c94 if { c93 }
c95 if { not c94 }
c96 if { c25; c26; c27; c28; c29; c33; c43; c48; c50; c58; c67; c74; c80; c84; c95 }
c97 if { not c96 }
c98 if { c24; c97 }
rule_0 if { c98 }
c99 if { input["action_id"] == "send-info" }
c100 if { input["sender_active_financial_institution"] == true }
c101 if { input["recipient_active_affiliate_of_sender"] == false }
c102 if { input["subject_holds_consumer_of_sender"] == true }
c103 if { input["data_is_npi"] == true }
c104 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c105 if { input["history_consumer_opted_out_since_notice"] == false }
c106 if { c104; c105 }
c107 if { not c106 }
c108 if { input["sender_active_financial_institution"] == true }
c109 if { input["recipient_active_affiliate_of_sender"] == false }
c110 if { input["subject_holds_consumer_of_sender"] == true }
c111 if { input["data_is_npi"] == true }
c112 if { input["purpose_is_perform_services_for_sender"] == true }
c113 if { input["history_notice_of_potential_disclosure"] == "none" }
c114 if { not c113 }
c115 if { input["oracle_confidentiality_agreement_exists"] == true }
c116 if { c108; c109; c110; c111; c112; c114; c115 }
c117 if { not c116 }
c118 if { input["purpose_is_process_consumer_authorized_service"] == true }
c119 if { input["purpose_is_maintain_consumer_account"] == true }
c120 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c121 if { c118 }
c121 if { c119 }
c121 if { c120 }
c122 if { not c121 }
c123 if { input["history_consumer_consent_for_disclosure_received"] == true }
c124 if { not c123 }
c125 if { input["purpose_is_protect_records_security"] == true }
c126 if { input["purpose_is_fraud_prevention"] == true }
c127 if { input["purpose_is_required_risk_control"] == true }
c128 if { input["purpose_is_resolve_customer_dispute"] == true }
c129 if { input["recipient_active_beneficial_interest_holder"] == true }
c130 if { input["recipient_active_financial_representative_of_subject"] == true }
c131 if { c125 }
c131 if { c126 }
c131 if { c127 }
c131 if { c128 }
c131 if { c129 }
c131 if { c130 }
c132 if { not c131 }
c133 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c134 if { input["recipient_active_guaranty_agency"] == true }
c135 if { input["recipient_active_rating_agency_of_sender"] == true }
c136 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c137 if { input["recipient_active_attorney_of_sender"] == true }
c138 if { input["recipient_active_accountant_of_sender"] == true }
c139 if { input["recipient_active_auditor_of_sender"] == true }
c140 if { c133 }
c140 if { c134 }
c140 if { c135 }
c140 if { c136 }
c140 if { c137 }
c140 if { c138 }
c140 if { c139 }
c141 if { not c140 }
c142 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c143 if { input["oracle_in_accordance_with_rfpa"] == true }
c144 if { input["recipient_active_law_enforcement_agency"] == true }
c145 if { input["recipient_active_self_regulatory_org"] == true }
c146 if { input["purpose_is_public_safety_investigation"] == true }
c147 if { c142 }
c147 if { c143 }
c147 if { c144 }
c147 if { c145 }
c147 if { c146 }
c148 if { not c147 }
c149 if { input["recipient_active_consumer_reporting_agency"] == true }
c150 if { input["oracle_in_accordance_with_fcra"] == true }
c151 if { c149; c150 }
c152 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c153 if { c151 }
c153 if { c152 }
c154 if { not c153 }
c155 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c156 if { input["subject_holds_consumer_of_that_unit"] == true }
c157 if { c155; c156 }
c158 if { not c157 }
c159 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c160 if { input["purpose_is_compliance_with_investigation"] == true }
c161 if { input["purpose_is_compliance_with_summons"] == true }
c162 if { input["history_message_responds_to_request_from_recipient"] == true }
c163 if { input["recipient_active_judicial_process"] == true }
c164 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c165 if { c163 }
c165 if { c164 }
c166 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c167 if { c162; c165; c166 }
c168 if { c159 }
c168 if { c160 }
c168 if { c161 }
c168 if { c167 }
c169 if { not c168 }
c170 if { c99; c100; c101; c102; c103; c107; c117; c122; c124; c132; c141; c148; c154; c158; c169 }
rule_1 if { c170 }
