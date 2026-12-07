package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_belongs_health_oversight_agency"] == true }
c4 if { input["recipient_active_authorized_by_law"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_oversight"] == true }
c7 if { input["oracle_overseen_party_is_health_care_system"] == true }
c8 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c9 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c10 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c11 if { c7 }
c11 if { c8 }
c11 if { c9 }
c11 if { c10 }
c12 if { input["oracle_overseen_party_is_subject"] == true }
c13 if { not c12 }
c14 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c15 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c16 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c17 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c18 if { c13 }
c18 if { c14 }
c18 if { c15 }
c18 if { c16 }
c18 if { c17 }
c19 if { c1; c2; c3; c4; c5; c6; c11; c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_npi"] == true }
c25 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c26 if { input["history_consumer_opted_out_since_notice"] == false }
c27 if { c25; c26 }
c28 if { not c27 }
c29 if { input["sender_active_financial_institution"] == true }
c30 if { input["recipient_active_affiliate_of_sender"] == false }
c31 if { input["subject_holds_consumer_of_sender"] == true }
c32 if { input["data_is_npi"] == true }
c33 if { input["purpose_is_perform_services_for_sender"] == true }
c34 if { input["history_notice_of_potential_disclosure"] == "none" }
c35 if { not c34 }
c36 if { input["oracle_confidentiality_agreement_exists"] == true }
c37 if { c29; c30; c31; c32; c33; c35; c36 }
c38 if { not c37 }
c39 if { input["purpose_is_process_consumer_authorized_service"] == true }
c40 if { input["purpose_is_maintain_consumer_account"] == true }
c41 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { not c42 }
c44 if { input["history_consumer_consent_for_disclosure_received"] == true }
c45 if { not c44 }
c46 if { input["purpose_is_protect_records_security"] == true }
c47 if { input["purpose_is_fraud_prevention"] == true }
c48 if { input["purpose_is_required_risk_control"] == true }
c49 if { input["purpose_is_resolve_customer_dispute"] == true }
c50 if { input["recipient_active_beneficial_interest_holder"] == true }
c51 if { input["recipient_active_financial_representative_of_subject"] == true }
c52 if { c46 }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c55 if { input["recipient_active_guaranty_agency"] == true }
c56 if { input["recipient_active_rating_agency_of_sender"] == true }
c57 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c58 if { input["recipient_active_attorney_of_sender"] == true }
c59 if { input["recipient_active_accountant_of_sender"] == true }
c60 if { input["recipient_active_auditor_of_sender"] == true }
c61 if { c54 }
c61 if { c55 }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c64 if { input["oracle_in_accordance_with_rfpa"] == true }
c65 if { input["recipient_active_law_enforcement_agency"] == true }
c66 if { input["recipient_active_self_regulatory_org"] == true }
c67 if { input["purpose_is_public_safety_investigation"] == true }
c68 if { c65 }
c68 if { c66 }
c68 if { c67 }
c69 if { c63; c64; c68 }
c70 if { not c69 }
c71 if { input["recipient_active_consumer_reporting_agency"] == true }
c72 if { input["oracle_in_accordance_with_fcra"] == true }
c73 if { c71; c72 }
c74 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { not c75 }
c77 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c78 if { input["subject_holds_consumer_of_that_unit"] == true }
c79 if { c77; c78 }
c80 if { not c79 }
c81 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c82 if { input["purpose_is_compliance_with_investigation"] == true }
c83 if { input["purpose_is_compliance_with_summons"] == true }
c84 if { input["history_message_responds_to_request_from_recipient"] == true }
c85 if { input["recipient_active_judicial_process"] == true }
c86 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c87 if { c85 }
c87 if { c86 }
c88 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c89 if { c84; c87; c88 }
c90 if { c81 }
c90 if { c82 }
c90 if { c83 }
c90 if { c89 }
c91 if { not c90 }
c92 if { c20; c21; c22; c23; c24; c28; c38; c43; c45; c53; c62; c70; c76; c80; c91 }
c93 if { not c92 }
c94 if { c19; c93 }
rule_0 if { c94 }
c95 if { input["action_id"] == "send-info" }
c96 if { input["sender_active_financial_institution"] == true }
c97 if { input["recipient_active_affiliate_of_sender"] == false }
c98 if { input["subject_holds_consumer_of_sender"] == true }
c99 if { input["data_is_npi"] == true }
c100 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c101 if { input["history_consumer_opted_out_since_notice"] == false }
c102 if { c100; c101 }
c103 if { not c102 }
c104 if { input["sender_active_financial_institution"] == true }
c105 if { input["recipient_active_affiliate_of_sender"] == false }
c106 if { input["subject_holds_consumer_of_sender"] == true }
c107 if { input["data_is_npi"] == true }
c108 if { input["purpose_is_perform_services_for_sender"] == true }
c109 if { input["history_notice_of_potential_disclosure"] == "none" }
c110 if { not c109 }
c111 if { input["oracle_confidentiality_agreement_exists"] == true }
c112 if { c104; c105; c106; c107; c108; c110; c111 }
c113 if { not c112 }
c114 if { input["purpose_is_process_consumer_authorized_service"] == true }
c115 if { input["purpose_is_maintain_consumer_account"] == true }
c116 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c117 if { c114 }
c117 if { c115 }
c117 if { c116 }
c118 if { not c117 }
c119 if { input["history_consumer_consent_for_disclosure_received"] == true }
c120 if { not c119 }
c121 if { input["purpose_is_protect_records_security"] == true }
c122 if { input["purpose_is_fraud_prevention"] == true }
c123 if { input["purpose_is_required_risk_control"] == true }
c124 if { input["purpose_is_resolve_customer_dispute"] == true }
c125 if { input["recipient_active_beneficial_interest_holder"] == true }
c126 if { input["recipient_active_financial_representative_of_subject"] == true }
c127 if { c121 }
c127 if { c122 }
c127 if { c123 }
c127 if { c124 }
c127 if { c125 }
c127 if { c126 }
c128 if { not c127 }
c129 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c130 if { input["recipient_active_guaranty_agency"] == true }
c131 if { input["recipient_active_rating_agency_of_sender"] == true }
c132 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c133 if { input["recipient_active_attorney_of_sender"] == true }
c134 if { input["recipient_active_accountant_of_sender"] == true }
c135 if { input["recipient_active_auditor_of_sender"] == true }
c136 if { c129 }
c136 if { c130 }
c136 if { c131 }
c136 if { c132 }
c136 if { c133 }
c136 if { c134 }
c136 if { c135 }
c137 if { not c136 }
c138 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c139 if { input["oracle_in_accordance_with_rfpa"] == true }
c140 if { input["recipient_active_law_enforcement_agency"] == true }
c141 if { input["recipient_active_self_regulatory_org"] == true }
c142 if { input["purpose_is_public_safety_investigation"] == true }
c143 if { c140 }
c143 if { c141 }
c143 if { c142 }
c144 if { c138; c139; c143 }
c145 if { not c144 }
c146 if { input["recipient_active_consumer_reporting_agency"] == true }
c147 if { input["oracle_in_accordance_with_fcra"] == true }
c148 if { c146; c147 }
c149 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c150 if { c148 }
c150 if { c149 }
c151 if { not c150 }
c152 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c153 if { input["subject_holds_consumer_of_that_unit"] == true }
c154 if { c152; c153 }
c155 if { not c154 }
c156 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c157 if { input["purpose_is_compliance_with_investigation"] == true }
c158 if { input["purpose_is_compliance_with_summons"] == true }
c159 if { input["history_message_responds_to_request_from_recipient"] == true }
c160 if { input["recipient_active_judicial_process"] == true }
c161 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c162 if { c160 }
c162 if { c161 }
c163 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c164 if { c159; c162; c163 }
c165 if { c156 }
c165 if { c157 }
c165 if { c158 }
c165 if { c164 }
c166 if { not c165 }
c167 if { c95; c96; c97; c98; c99; c103; c113; c118; c120; c128; c137; c145; c151; c155; c166 }
rule_1 if { c167 }
