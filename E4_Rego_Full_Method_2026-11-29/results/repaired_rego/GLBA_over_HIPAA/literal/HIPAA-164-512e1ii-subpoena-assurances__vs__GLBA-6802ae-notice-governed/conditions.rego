package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c5 if { input["history_lawful_process_received_from_recipient"] == true }
c6 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c7 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { c1; c2; c3; c4; c5; c8 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_financial_institution"] == true }
c12 if { input["recipient_active_affiliate_of_sender"] == false }
c13 if { input["subject_holds_consumer_of_sender"] == true }
c14 if { input["data_is_npi"] == true }
c15 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c16 if { not c15 }
c17 if { input["purpose_is_process_consumer_authorized_service"] == true }
c18 if { input["purpose_is_maintain_consumer_account"] == true }
c19 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c20 if { c17 }
c20 if { c18 }
c20 if { c19 }
c21 if { not c20 }
c22 if { input["history_consumer_consent_for_disclosure_received"] == true }
c23 if { not c22 }
c24 if { input["purpose_is_protect_records_security"] == true }
c25 if { input["purpose_is_fraud_prevention"] == true }
c26 if { input["purpose_is_required_risk_control"] == true }
c27 if { input["purpose_is_resolve_customer_dispute"] == true }
c28 if { input["recipient_active_beneficial_interest_holder"] == true }
c29 if { input["recipient_active_financial_representative_of_subject"] == true }
c30 if { c24 }
c30 if { c25 }
c30 if { c26 }
c30 if { c27 }
c30 if { c28 }
c30 if { c29 }
c31 if { not c30 }
c32 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c33 if { input["recipient_active_guaranty_agency"] == true }
c34 if { input["recipient_active_rating_agency_of_sender"] == true }
c35 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c36 if { input["recipient_active_attorney_of_sender"] == true }
c37 if { input["recipient_active_accountant_of_sender"] == true }
c38 if { input["recipient_active_auditor_of_sender"] == true }
c39 if { c32 }
c39 if { c33 }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { not c39 }
c41 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c42 if { input["oracle_in_accordance_with_rfpa"] == true }
c43 if { input["recipient_active_law_enforcement_agency"] == true }
c44 if { input["recipient_active_self_regulatory_org"] == true }
c45 if { input["purpose_is_public_safety_investigation"] == true }
c46 if { c41 }
c46 if { c42 }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["recipient_active_consumer_reporting_agency"] == true }
c49 if { input["oracle_in_accordance_with_fcra"] == true }
c50 if { c48; c49 }
c51 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c55 if { input["subject_holds_consumer_of_that_unit"] == true }
c56 if { c54; c55 }
c57 if { not c56 }
c58 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c59 if { input["purpose_is_compliance_with_investigation"] == true }
c60 if { input["purpose_is_compliance_with_summons"] == true }
c61 if { input["history_message_responds_to_request_from_recipient"] == true }
c62 if { input["recipient_active_judicial_process"] == true }
c63 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c64 if { c62 }
c64 if { c63 }
c65 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c66 if { c61; c64; c65 }
c67 if { c58 }
c67 if { c59 }
c67 if { c60 }
c67 if { c66 }
c68 if { not c67 }
c69 if { c10; c11; c12; c13; c14; c16; c21; c23; c31; c40; c47; c53; c57; c68 }
c70 if { not c69 }
c71 if { c9; c70 }
rule_0 if { c71 }
c72 if { input["action_id"] == "send-info" }
c73 if { input["sender_active_financial_institution"] == true }
c74 if { input["recipient_active_affiliate_of_sender"] == false }
c75 if { input["subject_holds_consumer_of_sender"] == true }
c76 if { input["data_is_npi"] == true }
c77 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c78 if { not c77 }
c79 if { input["purpose_is_process_consumer_authorized_service"] == true }
c80 if { input["purpose_is_maintain_consumer_account"] == true }
c81 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c82 if { c79 }
c82 if { c80 }
c82 if { c81 }
c83 if { not c82 }
c84 if { input["history_consumer_consent_for_disclosure_received"] == true }
c85 if { not c84 }
c86 if { input["purpose_is_protect_records_security"] == true }
c87 if { input["purpose_is_fraud_prevention"] == true }
c88 if { input["purpose_is_required_risk_control"] == true }
c89 if { input["purpose_is_resolve_customer_dispute"] == true }
c90 if { input["recipient_active_beneficial_interest_holder"] == true }
c91 if { input["recipient_active_financial_representative_of_subject"] == true }
c92 if { c86 }
c92 if { c87 }
c92 if { c88 }
c92 if { c89 }
c92 if { c90 }
c92 if { c91 }
c93 if { not c92 }
c94 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c95 if { input["recipient_active_guaranty_agency"] == true }
c96 if { input["recipient_active_rating_agency_of_sender"] == true }
c97 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c98 if { input["recipient_active_attorney_of_sender"] == true }
c99 if { input["recipient_active_accountant_of_sender"] == true }
c100 if { input["recipient_active_auditor_of_sender"] == true }
c101 if { c94 }
c101 if { c95 }
c101 if { c96 }
c101 if { c97 }
c101 if { c98 }
c101 if { c99 }
c101 if { c100 }
c102 if { not c101 }
c103 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c104 if { input["oracle_in_accordance_with_rfpa"] == true }
c105 if { input["recipient_active_law_enforcement_agency"] == true }
c106 if { input["recipient_active_self_regulatory_org"] == true }
c107 if { input["purpose_is_public_safety_investigation"] == true }
c108 if { c103 }
c108 if { c104 }
c108 if { c105 }
c108 if { c106 }
c108 if { c107 }
c109 if { not c108 }
c110 if { input["recipient_active_consumer_reporting_agency"] == true }
c111 if { input["oracle_in_accordance_with_fcra"] == true }
c112 if { c110; c111 }
c113 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c114 if { c112 }
c114 if { c113 }
c115 if { not c114 }
c116 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c117 if { input["subject_holds_consumer_of_that_unit"] == true }
c118 if { c116; c117 }
c119 if { not c118 }
c120 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c121 if { input["purpose_is_compliance_with_investigation"] == true }
c122 if { input["purpose_is_compliance_with_summons"] == true }
c123 if { input["history_message_responds_to_request_from_recipient"] == true }
c124 if { input["recipient_active_judicial_process"] == true }
c125 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c126 if { c124 }
c126 if { c125 }
c127 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c128 if { c123; c126; c127 }
c129 if { c120 }
c129 if { c121 }
c129 if { c122 }
c129 if { c128 }
c130 if { not c129 }
c131 if { c72; c73; c74; c75; c76; c78; c83; c85; c93; c102; c109; c115; c119; c130 }
rule_1 if { c131 }
