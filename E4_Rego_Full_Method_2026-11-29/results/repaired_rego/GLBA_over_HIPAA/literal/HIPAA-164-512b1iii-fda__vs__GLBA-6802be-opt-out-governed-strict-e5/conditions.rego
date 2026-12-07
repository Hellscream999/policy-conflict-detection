package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_responsible_for_fda_regulated_product"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_quality_safety_effectiveness_of_that_product"] == true }
c6 if { c1; c2; c3; c4; c5 }
c7 if { input["action_id"] == "send-info" }
c8 if { input["sender_active_financial_institution"] == true }
c9 if { input["recipient_active_affiliate_of_sender"] == false }
c10 if { input["subject_holds_consumer_of_sender"] == true }
c11 if { input["data_is_npi"] == true }
c12 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c13 if { input["history_consumer_opted_out_since_notice"] == false }
c14 if { c12; c13 }
c15 if { not c14 }
c16 if { input["sender_active_financial_institution"] == true }
c17 if { input["recipient_active_affiliate_of_sender"] == false }
c18 if { input["subject_holds_consumer_of_sender"] == true }
c19 if { input["data_is_npi"] == true }
c20 if { input["purpose_is_perform_services_for_sender"] == true }
c21 if { input["history_notice_of_potential_disclosure"] == "none" }
c22 if { not c21 }
c23 if { input["oracle_confidentiality_agreement_exists"] == true }
c24 if { c16; c17; c18; c19; c20; c22; c23 }
c25 if { not c24 }
c26 if { input["purpose_is_process_consumer_authorized_service"] == true }
c27 if { input["purpose_is_maintain_consumer_account"] == true }
c28 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c29 if { c26 }
c29 if { c27 }
c29 if { c28 }
c30 if { not c29 }
c31 if { input["history_consumer_consent_for_disclosure_received"] == true }
c32 if { not c31 }
c33 if { input["purpose_is_protect_records_security"] == true }
c34 if { input["purpose_is_fraud_prevention"] == true }
c35 if { input["purpose_is_required_risk_control"] == true }
c36 if { input["purpose_is_resolve_customer_dispute"] == true }
c37 if { input["recipient_active_beneficial_interest_holder"] == true }
c38 if { input["recipient_active_financial_representative_of_subject"] == true }
c39 if { c33 }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { not c39 }
c41 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c42 if { input["recipient_active_guaranty_agency"] == true }
c43 if { input["recipient_active_rating_agency_of_sender"] == true }
c44 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c45 if { input["recipient_active_attorney_of_sender"] == true }
c46 if { input["recipient_active_accountant_of_sender"] == true }
c47 if { input["recipient_active_auditor_of_sender"] == true }
c48 if { c41 }
c48 if { c42 }
c48 if { c43 }
c48 if { c44 }
c48 if { c45 }
c48 if { c46 }
c48 if { c47 }
c49 if { not c48 }
c50 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c51 if { input["oracle_in_accordance_with_rfpa"] == true }
c52 if { input["recipient_active_law_enforcement_agency"] == true }
c53 if { input["recipient_active_self_regulatory_org"] == true }
c54 if { input["purpose_is_public_safety_investigation"] == true }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { c50; c51; c55 }
c57 if { not c56 }
c58 if { input["recipient_active_consumer_reporting_agency"] == true }
c59 if { input["oracle_in_accordance_with_fcra"] == true }
c60 if { c58; c59 }
c61 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c65 if { input["subject_holds_consumer_of_that_unit"] == true }
c66 if { c64; c65 }
c67 if { not c66 }
c68 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c69 if { input["purpose_is_compliance_with_investigation"] == true }
c70 if { input["purpose_is_compliance_with_summons"] == true }
c71 if { input["history_message_responds_to_request_from_recipient"] == true }
c72 if { input["recipient_active_judicial_process"] == true }
c73 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c76 if { c71; c74; c75 }
c77 if { c68 }
c77 if { c69 }
c77 if { c70 }
c77 if { c76 }
c78 if { not c77 }
c79 if { c7; c8; c9; c10; c11; c15; c25; c30; c32; c40; c49; c57; c63; c67; c78 }
c80 if { not c79 }
c81 if { c6; c80 }
rule_0 if { c81 }
c82 if { input["action_id"] == "send-info" }
c83 if { input["sender_active_financial_institution"] == true }
c84 if { input["recipient_active_affiliate_of_sender"] == false }
c85 if { input["subject_holds_consumer_of_sender"] == true }
c86 if { input["data_is_npi"] == true }
c87 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c88 if { input["history_consumer_opted_out_since_notice"] == false }
c89 if { c87; c88 }
c90 if { not c89 }
c91 if { input["sender_active_financial_institution"] == true }
c92 if { input["recipient_active_affiliate_of_sender"] == false }
c93 if { input["subject_holds_consumer_of_sender"] == true }
c94 if { input["data_is_npi"] == true }
c95 if { input["purpose_is_perform_services_for_sender"] == true }
c96 if { input["history_notice_of_potential_disclosure"] == "none" }
c97 if { not c96 }
c98 if { input["oracle_confidentiality_agreement_exists"] == true }
c99 if { c91; c92; c93; c94; c95; c97; c98 }
c100 if { not c99 }
c101 if { input["purpose_is_process_consumer_authorized_service"] == true }
c102 if { input["purpose_is_maintain_consumer_account"] == true }
c103 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c104 if { c101 }
c104 if { c102 }
c104 if { c103 }
c105 if { not c104 }
c106 if { input["history_consumer_consent_for_disclosure_received"] == true }
c107 if { not c106 }
c108 if { input["purpose_is_protect_records_security"] == true }
c109 if { input["purpose_is_fraud_prevention"] == true }
c110 if { input["purpose_is_required_risk_control"] == true }
c111 if { input["purpose_is_resolve_customer_dispute"] == true }
c112 if { input["recipient_active_beneficial_interest_holder"] == true }
c113 if { input["recipient_active_financial_representative_of_subject"] == true }
c114 if { c108 }
c114 if { c109 }
c114 if { c110 }
c114 if { c111 }
c114 if { c112 }
c114 if { c113 }
c115 if { not c114 }
c116 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c117 if { input["recipient_active_guaranty_agency"] == true }
c118 if { input["recipient_active_rating_agency_of_sender"] == true }
c119 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c120 if { input["recipient_active_attorney_of_sender"] == true }
c121 if { input["recipient_active_accountant_of_sender"] == true }
c122 if { input["recipient_active_auditor_of_sender"] == true }
c123 if { c116 }
c123 if { c117 }
c123 if { c118 }
c123 if { c119 }
c123 if { c120 }
c123 if { c121 }
c123 if { c122 }
c124 if { not c123 }
c125 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c126 if { input["oracle_in_accordance_with_rfpa"] == true }
c127 if { input["recipient_active_law_enforcement_agency"] == true }
c128 if { input["recipient_active_self_regulatory_org"] == true }
c129 if { input["purpose_is_public_safety_investigation"] == true }
c130 if { c127 }
c130 if { c128 }
c130 if { c129 }
c131 if { c125; c126; c130 }
c132 if { not c131 }
c133 if { input["recipient_active_consumer_reporting_agency"] == true }
c134 if { input["oracle_in_accordance_with_fcra"] == true }
c135 if { c133; c134 }
c136 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c137 if { c135 }
c137 if { c136 }
c138 if { not c137 }
c139 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c140 if { input["subject_holds_consumer_of_that_unit"] == true }
c141 if { c139; c140 }
c142 if { not c141 }
c143 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c144 if { input["purpose_is_compliance_with_investigation"] == true }
c145 if { input["purpose_is_compliance_with_summons"] == true }
c146 if { input["history_message_responds_to_request_from_recipient"] == true }
c147 if { input["recipient_active_judicial_process"] == true }
c148 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c149 if { c147 }
c149 if { c148 }
c150 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c151 if { c146; c149; c150 }
c152 if { c143 }
c152 if { c144 }
c152 if { c145 }
c152 if { c151 }
c153 if { not c152 }
c154 if { c82; c83; c84; c85; c86; c90; c100; c105; c107; c115; c124; c132; c138; c142; c153 }
rule_1 if { c154 }
