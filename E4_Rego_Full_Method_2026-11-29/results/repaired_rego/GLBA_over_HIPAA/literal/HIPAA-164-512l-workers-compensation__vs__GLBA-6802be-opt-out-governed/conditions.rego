package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["oracle_authorized_and_necessary_for_workers_compensation"] == true }
c5 if { c1; c2; c3; c4 }
c6 if { input["action_id"] == "send-info" }
c7 if { input["sender_active_financial_institution"] == true }
c8 if { input["recipient_active_affiliate_of_sender"] == false }
c9 if { input["subject_holds_consumer_of_sender"] == true }
c10 if { input["data_is_npi"] == true }
c11 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c12 if { input["history_consumer_opted_out_since_notice"] == false }
c13 if { c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_financial_institution"] == true }
c16 if { input["recipient_active_affiliate_of_sender"] == false }
c17 if { input["subject_holds_consumer_of_sender"] == true }
c18 if { input["data_is_npi"] == true }
c19 if { input["purpose_is_perform_services_for_sender"] == true }
c20 if { input["history_notice_of_potential_disclosure"] == "none" }
c21 if { not c20 }
c22 if { input["oracle_confidentiality_agreement_exists"] == true }
c23 if { c15; c16; c17; c18; c19; c21; c22 }
c24 if { not c23 }
c25 if { input["purpose_is_process_consumer_authorized_service"] == true }
c26 if { input["purpose_is_maintain_consumer_account"] == true }
c27 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c28 if { c25 }
c28 if { c26 }
c28 if { c27 }
c29 if { not c28 }
c30 if { input["history_consumer_consent_for_disclosure_received"] == true }
c31 if { not c30 }
c32 if { input["purpose_is_protect_records_security"] == true }
c33 if { input["purpose_is_fraud_prevention"] == true }
c34 if { input["purpose_is_required_risk_control"] == true }
c35 if { input["purpose_is_resolve_customer_dispute"] == true }
c36 if { input["recipient_active_beneficial_interest_holder"] == true }
c37 if { input["recipient_active_financial_representative_of_subject"] == true }
c38 if { c32 }
c38 if { c33 }
c38 if { c34 }
c38 if { c35 }
c38 if { c36 }
c38 if { c37 }
c39 if { not c38 }
c40 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c41 if { input["recipient_active_guaranty_agency"] == true }
c42 if { input["recipient_active_rating_agency_of_sender"] == true }
c43 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c44 if { input["recipient_active_attorney_of_sender"] == true }
c45 if { input["recipient_active_accountant_of_sender"] == true }
c46 if { input["recipient_active_auditor_of_sender"] == true }
c47 if { c40 }
c47 if { c41 }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c50 if { input["oracle_in_accordance_with_rfpa"] == true }
c51 if { input["recipient_active_law_enforcement_agency"] == true }
c52 if { input["recipient_active_self_regulatory_org"] == true }
c53 if { input["purpose_is_public_safety_investigation"] == true }
c54 if { c49 }
c54 if { c50 }
c54 if { c51 }
c54 if { c52 }
c54 if { c53 }
c55 if { not c54 }
c56 if { input["recipient_active_consumer_reporting_agency"] == true }
c57 if { input["oracle_in_accordance_with_fcra"] == true }
c58 if { c56; c57 }
c59 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c60 if { c58 }
c60 if { c59 }
c61 if { not c60 }
c62 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c63 if { input["subject_holds_consumer_of_that_unit"] == true }
c64 if { c62; c63 }
c65 if { not c64 }
c66 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c67 if { input["purpose_is_compliance_with_investigation"] == true }
c68 if { input["purpose_is_compliance_with_summons"] == true }
c69 if { input["history_message_responds_to_request_from_recipient"] == true }
c70 if { input["recipient_active_judicial_process"] == true }
c71 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c72 if { c70 }
c72 if { c71 }
c73 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c74 if { c69; c72; c73 }
c75 if { c66 }
c75 if { c67 }
c75 if { c68 }
c75 if { c74 }
c76 if { not c75 }
c77 if { c6; c7; c8; c9; c10; c14; c24; c29; c31; c39; c48; c55; c61; c65; c76 }
c78 if { not c77 }
c79 if { c5; c78 }
rule_0 if { c79 }
c80 if { input["action_id"] == "send-info" }
c81 if { input["sender_active_financial_institution"] == true }
c82 if { input["recipient_active_affiliate_of_sender"] == false }
c83 if { input["subject_holds_consumer_of_sender"] == true }
c84 if { input["data_is_npi"] == true }
c85 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c86 if { input["history_consumer_opted_out_since_notice"] == false }
c87 if { c85; c86 }
c88 if { not c87 }
c89 if { input["sender_active_financial_institution"] == true }
c90 if { input["recipient_active_affiliate_of_sender"] == false }
c91 if { input["subject_holds_consumer_of_sender"] == true }
c92 if { input["data_is_npi"] == true }
c93 if { input["purpose_is_perform_services_for_sender"] == true }
c94 if { input["history_notice_of_potential_disclosure"] == "none" }
c95 if { not c94 }
c96 if { input["oracle_confidentiality_agreement_exists"] == true }
c97 if { c89; c90; c91; c92; c93; c95; c96 }
c98 if { not c97 }
c99 if { input["purpose_is_process_consumer_authorized_service"] == true }
c100 if { input["purpose_is_maintain_consumer_account"] == true }
c101 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c102 if { c99 }
c102 if { c100 }
c102 if { c101 }
c103 if { not c102 }
c104 if { input["history_consumer_consent_for_disclosure_received"] == true }
c105 if { not c104 }
c106 if { input["purpose_is_protect_records_security"] == true }
c107 if { input["purpose_is_fraud_prevention"] == true }
c108 if { input["purpose_is_required_risk_control"] == true }
c109 if { input["purpose_is_resolve_customer_dispute"] == true }
c110 if { input["recipient_active_beneficial_interest_holder"] == true }
c111 if { input["recipient_active_financial_representative_of_subject"] == true }
c112 if { c106 }
c112 if { c107 }
c112 if { c108 }
c112 if { c109 }
c112 if { c110 }
c112 if { c111 }
c113 if { not c112 }
c114 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c115 if { input["recipient_active_guaranty_agency"] == true }
c116 if { input["recipient_active_rating_agency_of_sender"] == true }
c117 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c118 if { input["recipient_active_attorney_of_sender"] == true }
c119 if { input["recipient_active_accountant_of_sender"] == true }
c120 if { input["recipient_active_auditor_of_sender"] == true }
c121 if { c114 }
c121 if { c115 }
c121 if { c116 }
c121 if { c117 }
c121 if { c118 }
c121 if { c119 }
c121 if { c120 }
c122 if { not c121 }
c123 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c124 if { input["oracle_in_accordance_with_rfpa"] == true }
c125 if { input["recipient_active_law_enforcement_agency"] == true }
c126 if { input["recipient_active_self_regulatory_org"] == true }
c127 if { input["purpose_is_public_safety_investigation"] == true }
c128 if { c123 }
c128 if { c124 }
c128 if { c125 }
c128 if { c126 }
c128 if { c127 }
c129 if { not c128 }
c130 if { input["recipient_active_consumer_reporting_agency"] == true }
c131 if { input["oracle_in_accordance_with_fcra"] == true }
c132 if { c130; c131 }
c133 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c134 if { c132 }
c134 if { c133 }
c135 if { not c134 }
c136 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c137 if { input["subject_holds_consumer_of_that_unit"] == true }
c138 if { c136; c137 }
c139 if { not c138 }
c140 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c141 if { input["purpose_is_compliance_with_investigation"] == true }
c142 if { input["purpose_is_compliance_with_summons"] == true }
c143 if { input["history_message_responds_to_request_from_recipient"] == true }
c144 if { input["recipient_active_judicial_process"] == true }
c145 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c146 if { c144 }
c146 if { c145 }
c147 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c148 if { c143; c146; c147 }
c149 if { c140 }
c149 if { c141 }
c149 if { c142 }
c149 if { c148 }
c150 if { not c149 }
c151 if { c80; c81; c82; c83; c84; c88; c98; c103; c105; c113; c122; c129; c135; c139; c150 }
rule_1 if { c151 }
