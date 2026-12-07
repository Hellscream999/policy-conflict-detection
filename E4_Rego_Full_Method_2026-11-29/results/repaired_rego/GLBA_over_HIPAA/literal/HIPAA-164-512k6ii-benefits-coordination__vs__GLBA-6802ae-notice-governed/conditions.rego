package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c4 if { input["recipient_active_covered_entity"] == true }
c5 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["oracle_relates_to_sender_program"] == true }
c8 if { input["oracle_programs_serve_similar_populations"] == true }
c9 if { input["oracle_necessary_for_program_coordination"] == true }
c10 if { input["oracle_necessary_to_improve_program_management"] == true }
c11 if { c9 }
c11 if { c10 }
c12 if { c1; c2; c3; c4; c5; c6; c7; c8; c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_npi"] == true }
c18 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c19 if { not c18 }
c20 if { input["purpose_is_process_consumer_authorized_service"] == true }
c21 if { input["purpose_is_maintain_consumer_account"] == true }
c22 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c23 if { c20 }
c23 if { c21 }
c23 if { c22 }
c24 if { not c23 }
c25 if { input["history_consumer_consent_for_disclosure_received"] == true }
c26 if { not c25 }
c27 if { input["purpose_is_protect_records_security"] == true }
c28 if { input["purpose_is_fraud_prevention"] == true }
c29 if { input["purpose_is_required_risk_control"] == true }
c30 if { input["purpose_is_resolve_customer_dispute"] == true }
c31 if { input["recipient_active_beneficial_interest_holder"] == true }
c32 if { input["recipient_active_financial_representative_of_subject"] == true }
c33 if { c27 }
c33 if { c28 }
c33 if { c29 }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { not c33 }
c35 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c36 if { input["recipient_active_guaranty_agency"] == true }
c37 if { input["recipient_active_rating_agency_of_sender"] == true }
c38 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c39 if { input["recipient_active_attorney_of_sender"] == true }
c40 if { input["recipient_active_accountant_of_sender"] == true }
c41 if { input["recipient_active_auditor_of_sender"] == true }
c42 if { c35 }
c42 if { c36 }
c42 if { c37 }
c42 if { c38 }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { not c42 }
c44 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c45 if { input["oracle_in_accordance_with_rfpa"] == true }
c46 if { input["recipient_active_law_enforcement_agency"] == true }
c47 if { input["recipient_active_self_regulatory_org"] == true }
c48 if { input["purpose_is_public_safety_investigation"] == true }
c49 if { c44 }
c49 if { c45 }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["recipient_active_consumer_reporting_agency"] == true }
c52 if { input["oracle_in_accordance_with_fcra"] == true }
c53 if { c51; c52 }
c54 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c58 if { input["subject_holds_consumer_of_that_unit"] == true }
c59 if { c57; c58 }
c60 if { not c59 }
c61 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c62 if { input["purpose_is_compliance_with_investigation"] == true }
c63 if { input["purpose_is_compliance_with_summons"] == true }
c64 if { input["history_message_responds_to_request_from_recipient"] == true }
c65 if { input["recipient_active_judicial_process"] == true }
c66 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c67 if { c65 }
c67 if { c66 }
c68 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c69 if { c64; c67; c68 }
c70 if { c61 }
c70 if { c62 }
c70 if { c63 }
c70 if { c69 }
c71 if { not c70 }
c72 if { c13; c14; c15; c16; c17; c19; c24; c26; c34; c43; c50; c56; c60; c71 }
c73 if { not c72 }
c74 if { c12; c73 }
rule_0 if { c74 }
c75 if { input["action_id"] == "send-info" }
c76 if { input["sender_active_financial_institution"] == true }
c77 if { input["recipient_active_affiliate_of_sender"] == false }
c78 if { input["subject_holds_consumer_of_sender"] == true }
c79 if { input["data_is_npi"] == true }
c80 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c81 if { not c80 }
c82 if { input["purpose_is_process_consumer_authorized_service"] == true }
c83 if { input["purpose_is_maintain_consumer_account"] == true }
c84 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c85 if { c82 }
c85 if { c83 }
c85 if { c84 }
c86 if { not c85 }
c87 if { input["history_consumer_consent_for_disclosure_received"] == true }
c88 if { not c87 }
c89 if { input["purpose_is_protect_records_security"] == true }
c90 if { input["purpose_is_fraud_prevention"] == true }
c91 if { input["purpose_is_required_risk_control"] == true }
c92 if { input["purpose_is_resolve_customer_dispute"] == true }
c93 if { input["recipient_active_beneficial_interest_holder"] == true }
c94 if { input["recipient_active_financial_representative_of_subject"] == true }
c95 if { c89 }
c95 if { c90 }
c95 if { c91 }
c95 if { c92 }
c95 if { c93 }
c95 if { c94 }
c96 if { not c95 }
c97 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c98 if { input["recipient_active_guaranty_agency"] == true }
c99 if { input["recipient_active_rating_agency_of_sender"] == true }
c100 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c101 if { input["recipient_active_attorney_of_sender"] == true }
c102 if { input["recipient_active_accountant_of_sender"] == true }
c103 if { input["recipient_active_auditor_of_sender"] == true }
c104 if { c97 }
c104 if { c98 }
c104 if { c99 }
c104 if { c100 }
c104 if { c101 }
c104 if { c102 }
c104 if { c103 }
c105 if { not c104 }
c106 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c107 if { input["oracle_in_accordance_with_rfpa"] == true }
c108 if { input["recipient_active_law_enforcement_agency"] == true }
c109 if { input["recipient_active_self_regulatory_org"] == true }
c110 if { input["purpose_is_public_safety_investigation"] == true }
c111 if { c106 }
c111 if { c107 }
c111 if { c108 }
c111 if { c109 }
c111 if { c110 }
c112 if { not c111 }
c113 if { input["recipient_active_consumer_reporting_agency"] == true }
c114 if { input["oracle_in_accordance_with_fcra"] == true }
c115 if { c113; c114 }
c116 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c117 if { c115 }
c117 if { c116 }
c118 if { not c117 }
c119 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c120 if { input["subject_holds_consumer_of_that_unit"] == true }
c121 if { c119; c120 }
c122 if { not c121 }
c123 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c124 if { input["purpose_is_compliance_with_investigation"] == true }
c125 if { input["purpose_is_compliance_with_summons"] == true }
c126 if { input["history_message_responds_to_request_from_recipient"] == true }
c127 if { input["recipient_active_judicial_process"] == true }
c128 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c129 if { c127 }
c129 if { c128 }
c130 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c131 if { c126; c129; c130 }
c132 if { c123 }
c132 if { c124 }
c132 if { c125 }
c132 if { c131 }
c133 if { not c132 }
c134 if { c75; c76; c77; c78; c79; c81; c86; c88; c96; c105; c112; c118; c122; c133 }
rule_1 if { c134 }
