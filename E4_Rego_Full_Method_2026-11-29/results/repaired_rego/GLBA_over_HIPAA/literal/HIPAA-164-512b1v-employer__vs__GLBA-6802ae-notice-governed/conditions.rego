package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_provider"] == true }
c3 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c4 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c5 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c6 if { c3 }
c6 if { c4 }
c6 if { c5 }
c7 if { input["recipient_active_employer"] == true }
c8 if { input["subject_holds_workforce_member_of_recipient"] == true }
c9 if { input["data_is_workplace_injury_findings"] == true }
c10 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c11 if { c9; c10 }
c12 if { input["data_is_medical_surveillance_findings"] == true }
c13 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c14 if { c12; c13 }
c15 if { c11 }
c15 if { c14 }
c16 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c17 if { c1; c2; c6; c7; c8; c15; c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_financial_institution"] == true }
c20 if { input["recipient_active_affiliate_of_sender"] == false }
c21 if { input["subject_holds_consumer_of_sender"] == true }
c22 if { input["data_is_npi"] == true }
c23 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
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
c77 if { c18; c19; c20; c21; c22; c24; c29; c31; c39; c48; c55; c61; c65; c76 }
c78 if { not c77 }
c79 if { c17; c78 }
rule_0 if { c79 }
c80 if { input["action_id"] == "send-info" }
c81 if { input["sender_active_financial_institution"] == true }
c82 if { input["recipient_active_affiliate_of_sender"] == false }
c83 if { input["subject_holds_consumer_of_sender"] == true }
c84 if { input["data_is_npi"] == true }
c85 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c86 if { not c85 }
c87 if { input["purpose_is_process_consumer_authorized_service"] == true }
c88 if { input["purpose_is_maintain_consumer_account"] == true }
c89 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c90 if { c87 }
c90 if { c88 }
c90 if { c89 }
c91 if { not c90 }
c92 if { input["history_consumer_consent_for_disclosure_received"] == true }
c93 if { not c92 }
c94 if { input["purpose_is_protect_records_security"] == true }
c95 if { input["purpose_is_fraud_prevention"] == true }
c96 if { input["purpose_is_required_risk_control"] == true }
c97 if { input["purpose_is_resolve_customer_dispute"] == true }
c98 if { input["recipient_active_beneficial_interest_holder"] == true }
c99 if { input["recipient_active_financial_representative_of_subject"] == true }
c100 if { c94 }
c100 if { c95 }
c100 if { c96 }
c100 if { c97 }
c100 if { c98 }
c100 if { c99 }
c101 if { not c100 }
c102 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c103 if { input["recipient_active_guaranty_agency"] == true }
c104 if { input["recipient_active_rating_agency_of_sender"] == true }
c105 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c106 if { input["recipient_active_attorney_of_sender"] == true }
c107 if { input["recipient_active_accountant_of_sender"] == true }
c108 if { input["recipient_active_auditor_of_sender"] == true }
c109 if { c102 }
c109 if { c103 }
c109 if { c104 }
c109 if { c105 }
c109 if { c106 }
c109 if { c107 }
c109 if { c108 }
c110 if { not c109 }
c111 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c112 if { input["oracle_in_accordance_with_rfpa"] == true }
c113 if { input["recipient_active_law_enforcement_agency"] == true }
c114 if { input["recipient_active_self_regulatory_org"] == true }
c115 if { input["purpose_is_public_safety_investigation"] == true }
c116 if { c111 }
c116 if { c112 }
c116 if { c113 }
c116 if { c114 }
c116 if { c115 }
c117 if { not c116 }
c118 if { input["recipient_active_consumer_reporting_agency"] == true }
c119 if { input["oracle_in_accordance_with_fcra"] == true }
c120 if { c118; c119 }
c121 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c122 if { c120 }
c122 if { c121 }
c123 if { not c122 }
c124 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c125 if { input["subject_holds_consumer_of_that_unit"] == true }
c126 if { c124; c125 }
c127 if { not c126 }
c128 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c129 if { input["purpose_is_compliance_with_investigation"] == true }
c130 if { input["purpose_is_compliance_with_summons"] == true }
c131 if { input["history_message_responds_to_request_from_recipient"] == true }
c132 if { input["recipient_active_judicial_process"] == true }
c133 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c134 if { c132 }
c134 if { c133 }
c135 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c136 if { c131; c134; c135 }
c137 if { c128 }
c137 if { c129 }
c137 if { c130 }
c137 if { c136 }
c138 if { not c137 }
c139 if { c80; c81; c82; c83; c84; c86; c91; c93; c101; c110; c117; c123; c127; c138 }
rule_1 if { c139 }
