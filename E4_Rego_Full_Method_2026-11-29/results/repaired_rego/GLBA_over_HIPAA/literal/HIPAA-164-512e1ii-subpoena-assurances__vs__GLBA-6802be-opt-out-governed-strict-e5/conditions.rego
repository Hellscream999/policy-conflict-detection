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
c15 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c16 if { input["history_consumer_opted_out_since_notice"] == false }
c17 if { c15; c16 }
c18 if { not c17 }
c19 if { input["sender_active_financial_institution"] == true }
c20 if { input["recipient_active_affiliate_of_sender"] == false }
c21 if { input["subject_holds_consumer_of_sender"] == true }
c22 if { input["data_is_npi"] == true }
c23 if { input["purpose_is_perform_services_for_sender"] == true }
c24 if { input["history_notice_of_potential_disclosure"] == "none" }
c25 if { not c24 }
c26 if { input["oracle_confidentiality_agreement_exists"] == true }
c27 if { c19; c20; c21; c22; c23; c25; c26 }
c28 if { not c27 }
c29 if { input["purpose_is_process_consumer_authorized_service"] == true }
c30 if { input["purpose_is_maintain_consumer_account"] == true }
c31 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c32 if { c29 }
c32 if { c30 }
c32 if { c31 }
c33 if { not c32 }
c34 if { input["history_consumer_consent_for_disclosure_received"] == true }
c35 if { not c34 }
c36 if { input["purpose_is_protect_records_security"] == true }
c37 if { input["purpose_is_fraud_prevention"] == true }
c38 if { input["purpose_is_required_risk_control"] == true }
c39 if { input["purpose_is_resolve_customer_dispute"] == true }
c40 if { input["recipient_active_beneficial_interest_holder"] == true }
c41 if { input["recipient_active_financial_representative_of_subject"] == true }
c42 if { c36 }
c42 if { c37 }
c42 if { c38 }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { not c42 }
c44 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c45 if { input["recipient_active_guaranty_agency"] == true }
c46 if { input["recipient_active_rating_agency_of_sender"] == true }
c47 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c48 if { input["recipient_active_attorney_of_sender"] == true }
c49 if { input["recipient_active_accountant_of_sender"] == true }
c50 if { input["recipient_active_auditor_of_sender"] == true }
c51 if { c44 }
c51 if { c45 }
c51 if { c46 }
c51 if { c47 }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c54 if { input["oracle_in_accordance_with_rfpa"] == true }
c55 if { input["recipient_active_law_enforcement_agency"] == true }
c56 if { input["recipient_active_self_regulatory_org"] == true }
c57 if { input["purpose_is_public_safety_investigation"] == true }
c58 if { c55 }
c58 if { c56 }
c58 if { c57 }
c59 if { c53; c54; c58 }
c60 if { not c59 }
c61 if { input["recipient_active_consumer_reporting_agency"] == true }
c62 if { input["oracle_in_accordance_with_fcra"] == true }
c63 if { c61; c62 }
c64 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c68 if { input["subject_holds_consumer_of_that_unit"] == true }
c69 if { c67; c68 }
c70 if { not c69 }
c71 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c72 if { input["purpose_is_compliance_with_investigation"] == true }
c73 if { input["purpose_is_compliance_with_summons"] == true }
c74 if { input["history_message_responds_to_request_from_recipient"] == true }
c75 if { input["recipient_active_judicial_process"] == true }
c76 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c77 if { c75 }
c77 if { c76 }
c78 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c79 if { c74; c77; c78 }
c80 if { c71 }
c80 if { c72 }
c80 if { c73 }
c80 if { c79 }
c81 if { not c80 }
c82 if { c10; c11; c12; c13; c14; c18; c28; c33; c35; c43; c52; c60; c66; c70; c81 }
c83 if { not c82 }
c84 if { c9; c83 }
rule_0 if { c84 }
c85 if { input["action_id"] == "send-info" }
c86 if { input["sender_active_financial_institution"] == true }
c87 if { input["recipient_active_affiliate_of_sender"] == false }
c88 if { input["subject_holds_consumer_of_sender"] == true }
c89 if { input["data_is_npi"] == true }
c90 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c91 if { input["history_consumer_opted_out_since_notice"] == false }
c92 if { c90; c91 }
c93 if { not c92 }
c94 if { input["sender_active_financial_institution"] == true }
c95 if { input["recipient_active_affiliate_of_sender"] == false }
c96 if { input["subject_holds_consumer_of_sender"] == true }
c97 if { input["data_is_npi"] == true }
c98 if { input["purpose_is_perform_services_for_sender"] == true }
c99 if { input["history_notice_of_potential_disclosure"] == "none" }
c100 if { not c99 }
c101 if { input["oracle_confidentiality_agreement_exists"] == true }
c102 if { c94; c95; c96; c97; c98; c100; c101 }
c103 if { not c102 }
c104 if { input["purpose_is_process_consumer_authorized_service"] == true }
c105 if { input["purpose_is_maintain_consumer_account"] == true }
c106 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c107 if { c104 }
c107 if { c105 }
c107 if { c106 }
c108 if { not c107 }
c109 if { input["history_consumer_consent_for_disclosure_received"] == true }
c110 if { not c109 }
c111 if { input["purpose_is_protect_records_security"] == true }
c112 if { input["purpose_is_fraud_prevention"] == true }
c113 if { input["purpose_is_required_risk_control"] == true }
c114 if { input["purpose_is_resolve_customer_dispute"] == true }
c115 if { input["recipient_active_beneficial_interest_holder"] == true }
c116 if { input["recipient_active_financial_representative_of_subject"] == true }
c117 if { c111 }
c117 if { c112 }
c117 if { c113 }
c117 if { c114 }
c117 if { c115 }
c117 if { c116 }
c118 if { not c117 }
c119 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c120 if { input["recipient_active_guaranty_agency"] == true }
c121 if { input["recipient_active_rating_agency_of_sender"] == true }
c122 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c123 if { input["recipient_active_attorney_of_sender"] == true }
c124 if { input["recipient_active_accountant_of_sender"] == true }
c125 if { input["recipient_active_auditor_of_sender"] == true }
c126 if { c119 }
c126 if { c120 }
c126 if { c121 }
c126 if { c122 }
c126 if { c123 }
c126 if { c124 }
c126 if { c125 }
c127 if { not c126 }
c128 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c129 if { input["oracle_in_accordance_with_rfpa"] == true }
c130 if { input["recipient_active_law_enforcement_agency"] == true }
c131 if { input["recipient_active_self_regulatory_org"] == true }
c132 if { input["purpose_is_public_safety_investigation"] == true }
c133 if { c130 }
c133 if { c131 }
c133 if { c132 }
c134 if { c128; c129; c133 }
c135 if { not c134 }
c136 if { input["recipient_active_consumer_reporting_agency"] == true }
c137 if { input["oracle_in_accordance_with_fcra"] == true }
c138 if { c136; c137 }
c139 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c140 if { c138 }
c140 if { c139 }
c141 if { not c140 }
c142 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c143 if { input["subject_holds_consumer_of_that_unit"] == true }
c144 if { c142; c143 }
c145 if { not c144 }
c146 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c147 if { input["purpose_is_compliance_with_investigation"] == true }
c148 if { input["purpose_is_compliance_with_summons"] == true }
c149 if { input["history_message_responds_to_request_from_recipient"] == true }
c150 if { input["recipient_active_judicial_process"] == true }
c151 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c152 if { c150 }
c152 if { c151 }
c153 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c154 if { c149; c152; c153 }
c155 if { c146 }
c155 if { c147 }
c155 if { c148 }
c155 if { c154 }
c156 if { not c155 }
c157 if { c85; c86; c87; c88; c89; c93; c103; c108; c110; c118; c127; c135; c141; c145; c156 }
rule_1 if { c157 }
