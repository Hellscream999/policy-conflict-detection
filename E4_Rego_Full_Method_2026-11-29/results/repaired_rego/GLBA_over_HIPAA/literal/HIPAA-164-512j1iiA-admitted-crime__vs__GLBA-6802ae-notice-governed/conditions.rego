package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_identify_or_apprehend_subject"] == true }
c6 if { input["oracle_consistent_with_applicable_law"] == true }
c7 if { input["history_admission_of_crime_received_from_subject"] == true }
c8 if { input["oracle_believes_crime_caused_serious_harm"] == true }
c9 if { input["history_learned_while_treating_propensity_for_crime"] == true }
c10 if { not c9 }
c11 if { input["history_learned_through_request_for_propensity_treatment"] == true }
c12 if { not c11 }
c13 if { input["data_is_from_subject_admission_statement"] == true }
c14 if { input["data_is_name_and_address"] == true }
c15 if { input["data_is_date_and_place_of_birth"] == true }
c16 if { input["data_is_social_security_number"] == true }
c17 if { input["data_is_abo_blood_type_and_rh_factor"] == true }
c18 if { input["data_is_type_of_injury"] == true }
c19 if { input["data_is_date_and_time_of_treatment"] == true }
c20 if { input["data_is_date_and_time_of_death"] == true }
c21 if { input["data_is_distinguishing_physical_characteristics"] == true }
c22 if { c13 }
c22 if { c14 }
c22 if { c15 }
c22 if { c16 }
c22 if { c17 }
c22 if { c18 }
c22 if { c19 }
c22 if { c20 }
c22 if { c21 }
c23 if { c1; c2; c3; c4; c5; c6; c7; c8; c10; c12; c22 }
c24 if { input["action_id"] == "send-info" }
c25 if { input["sender_active_financial_institution"] == true }
c26 if { input["recipient_active_affiliate_of_sender"] == false }
c27 if { input["subject_holds_consumer_of_sender"] == true }
c28 if { input["data_is_npi"] == true }
c29 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c30 if { not c29 }
c31 if { input["purpose_is_process_consumer_authorized_service"] == true }
c32 if { input["purpose_is_maintain_consumer_account"] == true }
c33 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c34 if { c31 }
c34 if { c32 }
c34 if { c33 }
c35 if { not c34 }
c36 if { input["history_consumer_consent_for_disclosure_received"] == true }
c37 if { not c36 }
c38 if { input["purpose_is_protect_records_security"] == true }
c39 if { input["purpose_is_fraud_prevention"] == true }
c40 if { input["purpose_is_required_risk_control"] == true }
c41 if { input["purpose_is_resolve_customer_dispute"] == true }
c42 if { input["recipient_active_beneficial_interest_holder"] == true }
c43 if { input["recipient_active_financial_representative_of_subject"] == true }
c44 if { c38 }
c44 if { c39 }
c44 if { c40 }
c44 if { c41 }
c44 if { c42 }
c44 if { c43 }
c45 if { not c44 }
c46 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c47 if { input["recipient_active_guaranty_agency"] == true }
c48 if { input["recipient_active_rating_agency_of_sender"] == true }
c49 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c50 if { input["recipient_active_attorney_of_sender"] == true }
c51 if { input["recipient_active_accountant_of_sender"] == true }
c52 if { input["recipient_active_auditor_of_sender"] == true }
c53 if { c46 }
c53 if { c47 }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c56 if { input["oracle_in_accordance_with_rfpa"] == true }
c57 if { input["recipient_active_law_enforcement_agency"] == true }
c58 if { input["recipient_active_self_regulatory_org"] == true }
c59 if { input["purpose_is_public_safety_investigation"] == true }
c60 if { c55 }
c60 if { c56 }
c60 if { c57 }
c60 if { c58 }
c60 if { c59 }
c61 if { not c60 }
c62 if { input["recipient_active_consumer_reporting_agency"] == true }
c63 if { input["oracle_in_accordance_with_fcra"] == true }
c64 if { c62; c63 }
c65 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c66 if { c64 }
c66 if { c65 }
c67 if { not c66 }
c68 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c69 if { input["subject_holds_consumer_of_that_unit"] == true }
c70 if { c68; c69 }
c71 if { not c70 }
c72 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c73 if { input["purpose_is_compliance_with_investigation"] == true }
c74 if { input["purpose_is_compliance_with_summons"] == true }
c75 if { input["history_message_responds_to_request_from_recipient"] == true }
c76 if { input["recipient_active_judicial_process"] == true }
c77 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c78 if { c76 }
c78 if { c77 }
c79 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c80 if { c75; c78; c79 }
c81 if { c72 }
c81 if { c73 }
c81 if { c74 }
c81 if { c80 }
c82 if { not c81 }
c83 if { c24; c25; c26; c27; c28; c30; c35; c37; c45; c54; c61; c67; c71; c82 }
c84 if { not c83 }
c85 if { c23; c84 }
rule_0 if { c85 }
c86 if { input["action_id"] == "send-info" }
c87 if { input["sender_active_financial_institution"] == true }
c88 if { input["recipient_active_affiliate_of_sender"] == false }
c89 if { input["subject_holds_consumer_of_sender"] == true }
c90 if { input["data_is_npi"] == true }
c91 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c92 if { not c91 }
c93 if { input["purpose_is_process_consumer_authorized_service"] == true }
c94 if { input["purpose_is_maintain_consumer_account"] == true }
c95 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c96 if { c93 }
c96 if { c94 }
c96 if { c95 }
c97 if { not c96 }
c98 if { input["history_consumer_consent_for_disclosure_received"] == true }
c99 if { not c98 }
c100 if { input["purpose_is_protect_records_security"] == true }
c101 if { input["purpose_is_fraud_prevention"] == true }
c102 if { input["purpose_is_required_risk_control"] == true }
c103 if { input["purpose_is_resolve_customer_dispute"] == true }
c104 if { input["recipient_active_beneficial_interest_holder"] == true }
c105 if { input["recipient_active_financial_representative_of_subject"] == true }
c106 if { c100 }
c106 if { c101 }
c106 if { c102 }
c106 if { c103 }
c106 if { c104 }
c106 if { c105 }
c107 if { not c106 }
c108 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c109 if { input["recipient_active_guaranty_agency"] == true }
c110 if { input["recipient_active_rating_agency_of_sender"] == true }
c111 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c112 if { input["recipient_active_attorney_of_sender"] == true }
c113 if { input["recipient_active_accountant_of_sender"] == true }
c114 if { input["recipient_active_auditor_of_sender"] == true }
c115 if { c108 }
c115 if { c109 }
c115 if { c110 }
c115 if { c111 }
c115 if { c112 }
c115 if { c113 }
c115 if { c114 }
c116 if { not c115 }
c117 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c118 if { input["oracle_in_accordance_with_rfpa"] == true }
c119 if { input["recipient_active_law_enforcement_agency"] == true }
c120 if { input["recipient_active_self_regulatory_org"] == true }
c121 if { input["purpose_is_public_safety_investigation"] == true }
c122 if { c117 }
c122 if { c118 }
c122 if { c119 }
c122 if { c120 }
c122 if { c121 }
c123 if { not c122 }
c124 if { input["recipient_active_consumer_reporting_agency"] == true }
c125 if { input["oracle_in_accordance_with_fcra"] == true }
c126 if { c124; c125 }
c127 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c128 if { c126 }
c128 if { c127 }
c129 if { not c128 }
c130 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c131 if { input["subject_holds_consumer_of_that_unit"] == true }
c132 if { c130; c131 }
c133 if { not c132 }
c134 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c135 if { input["purpose_is_compliance_with_investigation"] == true }
c136 if { input["purpose_is_compliance_with_summons"] == true }
c137 if { input["history_message_responds_to_request_from_recipient"] == true }
c138 if { input["recipient_active_judicial_process"] == true }
c139 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c140 if { c138 }
c140 if { c139 }
c141 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c142 if { c137; c140; c141 }
c143 if { c134 }
c143 if { c135 }
c143 if { c136 }
c143 if { c142 }
c144 if { not c143 }
c145 if { c86; c87; c88; c89; c90; c92; c97; c99; c107; c116; c123; c129; c133; c144 }
rule_1 if { c145 }
