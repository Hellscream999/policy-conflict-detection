package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c6 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c7 if { not c6 }
c8 if { input["oracle_subject_present_or_available"] == true }
c9 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c10 if { c8; c9 }
c11 if { not c10 }
c12 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c13 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c14 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c15 if { c11 }
c15 if { c12 }
c15 if { c13 }
c15 if { c14 }
c16 if { input["oracle_subject_present_or_available"] == true }
c17 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c18 if { c16; c17 }
c19 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c20 if { input["oracle_relevant_to_recipient_involvement"] == true }
c21 if { c19; c20 }
c22 if { c18 }
c22 if { c21 }
c23 if { c15; c22 }
c24 if { c7 }
c24 if { c23 }
c25 if { c1; c2; c3; c4; c5; c24 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_financial_institution"] == true }
c28 if { input["recipient_active_affiliate_of_sender"] == false }
c29 if { input["subject_holds_consumer_of_sender"] == true }
c30 if { input["data_is_npi"] == true }
c31 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c32 if { input["history_consumer_opted_out_since_notice"] == false }
c33 if { c31; c32 }
c34 if { not c33 }
c35 if { input["sender_active_financial_institution"] == true }
c36 if { input["recipient_active_affiliate_of_sender"] == false }
c37 if { input["subject_holds_consumer_of_sender"] == true }
c38 if { input["data_is_npi"] == true }
c39 if { input["purpose_is_perform_services_for_sender"] == true }
c40 if { input["history_notice_of_potential_disclosure"] == "none" }
c41 if { not c40 }
c42 if { input["oracle_confidentiality_agreement_exists"] == true }
c43 if { c35; c36; c37; c38; c39; c41; c42 }
c44 if { not c43 }
c45 if { input["purpose_is_process_consumer_authorized_service"] == true }
c46 if { input["purpose_is_maintain_consumer_account"] == true }
c47 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c48 if { c45 }
c48 if { c46 }
c48 if { c47 }
c49 if { not c48 }
c50 if { input["history_consumer_consent_for_disclosure_received"] == true }
c51 if { not c50 }
c52 if { input["purpose_is_protect_records_security"] == true }
c53 if { input["purpose_is_fraud_prevention"] == true }
c54 if { input["purpose_is_required_risk_control"] == true }
c55 if { input["purpose_is_resolve_customer_dispute"] == true }
c56 if { input["recipient_active_beneficial_interest_holder"] == true }
c57 if { input["recipient_active_financial_representative_of_subject"] == true }
c58 if { c52 }
c58 if { c53 }
c58 if { c54 }
c58 if { c55 }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c61 if { input["recipient_active_guaranty_agency"] == true }
c62 if { input["recipient_active_rating_agency_of_sender"] == true }
c63 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c64 if { input["recipient_active_attorney_of_sender"] == true }
c65 if { input["recipient_active_accountant_of_sender"] == true }
c66 if { input["recipient_active_auditor_of_sender"] == true }
c67 if { c60 }
c67 if { c61 }
c67 if { c62 }
c67 if { c63 }
c67 if { c64 }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c70 if { input["oracle_in_accordance_with_rfpa"] == true }
c71 if { input["recipient_active_law_enforcement_agency"] == true }
c72 if { input["recipient_active_self_regulatory_org"] == true }
c73 if { input["purpose_is_public_safety_investigation"] == true }
c74 if { c71 }
c74 if { c72 }
c74 if { c73 }
c75 if { c69; c70; c74 }
c76 if { not c75 }
c77 if { input["recipient_active_consumer_reporting_agency"] == true }
c78 if { input["oracle_in_accordance_with_fcra"] == true }
c79 if { c77; c78 }
c80 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c81 if { c79 }
c81 if { c80 }
c82 if { not c81 }
c83 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c84 if { input["subject_holds_consumer_of_that_unit"] == true }
c85 if { c83; c84 }
c86 if { not c85 }
c87 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c88 if { input["purpose_is_compliance_with_investigation"] == true }
c89 if { input["purpose_is_compliance_with_summons"] == true }
c90 if { input["history_message_responds_to_request_from_recipient"] == true }
c91 if { input["recipient_active_judicial_process"] == true }
c92 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c93 if { c91 }
c93 if { c92 }
c94 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c95 if { c90; c93; c94 }
c96 if { c87 }
c96 if { c88 }
c96 if { c89 }
c96 if { c95 }
c97 if { not c96 }
c98 if { c26; c27; c28; c29; c30; c34; c44; c49; c51; c59; c68; c76; c82; c86; c97 }
c99 if { not c98 }
c100 if { c25; c99 }
rule_0 if { c100 }
c101 if { input["action_id"] == "send-info" }
c102 if { input["sender_active_financial_institution"] == true }
c103 if { input["recipient_active_affiliate_of_sender"] == false }
c104 if { input["subject_holds_consumer_of_sender"] == true }
c105 if { input["data_is_npi"] == true }
c106 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c107 if { input["history_consumer_opted_out_since_notice"] == false }
c108 if { c106; c107 }
c109 if { not c108 }
c110 if { input["sender_active_financial_institution"] == true }
c111 if { input["recipient_active_affiliate_of_sender"] == false }
c112 if { input["subject_holds_consumer_of_sender"] == true }
c113 if { input["data_is_npi"] == true }
c114 if { input["purpose_is_perform_services_for_sender"] == true }
c115 if { input["history_notice_of_potential_disclosure"] == "none" }
c116 if { not c115 }
c117 if { input["oracle_confidentiality_agreement_exists"] == true }
c118 if { c110; c111; c112; c113; c114; c116; c117 }
c119 if { not c118 }
c120 if { input["purpose_is_process_consumer_authorized_service"] == true }
c121 if { input["purpose_is_maintain_consumer_account"] == true }
c122 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c123 if { c120 }
c123 if { c121 }
c123 if { c122 }
c124 if { not c123 }
c125 if { input["history_consumer_consent_for_disclosure_received"] == true }
c126 if { not c125 }
c127 if { input["purpose_is_protect_records_security"] == true }
c128 if { input["purpose_is_fraud_prevention"] == true }
c129 if { input["purpose_is_required_risk_control"] == true }
c130 if { input["purpose_is_resolve_customer_dispute"] == true }
c131 if { input["recipient_active_beneficial_interest_holder"] == true }
c132 if { input["recipient_active_financial_representative_of_subject"] == true }
c133 if { c127 }
c133 if { c128 }
c133 if { c129 }
c133 if { c130 }
c133 if { c131 }
c133 if { c132 }
c134 if { not c133 }
c135 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c136 if { input["recipient_active_guaranty_agency"] == true }
c137 if { input["recipient_active_rating_agency_of_sender"] == true }
c138 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c139 if { input["recipient_active_attorney_of_sender"] == true }
c140 if { input["recipient_active_accountant_of_sender"] == true }
c141 if { input["recipient_active_auditor_of_sender"] == true }
c142 if { c135 }
c142 if { c136 }
c142 if { c137 }
c142 if { c138 }
c142 if { c139 }
c142 if { c140 }
c142 if { c141 }
c143 if { not c142 }
c144 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c145 if { input["oracle_in_accordance_with_rfpa"] == true }
c146 if { input["recipient_active_law_enforcement_agency"] == true }
c147 if { input["recipient_active_self_regulatory_org"] == true }
c148 if { input["purpose_is_public_safety_investigation"] == true }
c149 if { c146 }
c149 if { c147 }
c149 if { c148 }
c150 if { c144; c145; c149 }
c151 if { not c150 }
c152 if { input["recipient_active_consumer_reporting_agency"] == true }
c153 if { input["oracle_in_accordance_with_fcra"] == true }
c154 if { c152; c153 }
c155 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c156 if { c154 }
c156 if { c155 }
c157 if { not c156 }
c158 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c159 if { input["subject_holds_consumer_of_that_unit"] == true }
c160 if { c158; c159 }
c161 if { not c160 }
c162 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c163 if { input["purpose_is_compliance_with_investigation"] == true }
c164 if { input["purpose_is_compliance_with_summons"] == true }
c165 if { input["history_message_responds_to_request_from_recipient"] == true }
c166 if { input["recipient_active_judicial_process"] == true }
c167 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c168 if { c166 }
c168 if { c167 }
c169 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c170 if { c165; c168; c169 }
c171 if { c162 }
c171 if { c163 }
c171 if { c164 }
c171 if { c170 }
c172 if { not c171 }
c173 if { c101; c102; c103; c104; c105; c109; c119; c124; c126; c134; c143; c151; c157; c161; c172 }
rule_1 if { c173 }
