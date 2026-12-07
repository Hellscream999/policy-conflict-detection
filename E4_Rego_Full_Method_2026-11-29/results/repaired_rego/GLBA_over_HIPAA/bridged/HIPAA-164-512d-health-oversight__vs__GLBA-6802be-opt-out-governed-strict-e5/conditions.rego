package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_belongs_health_oversight_agency"] == true }
c3 if { input["recipient_active_authorized_by_law"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_oversight"] == true }
c6 if { input["oracle_overseen_party_is_health_care_system"] == true }
c7 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c8 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c9 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c10 if { c6 }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { input["oracle_overseen_party_is_subject"] == true }
c12 if { not c11 }
c13 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c14 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c15 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c16 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c17 if { c12 }
c17 if { c13 }
c17 if { c14 }
c17 if { c15 }
c17 if { c16 }
c18 if { c0; c1; c2; c3; c4; c5; c10; c17 }
c19 if { not c18 }
c20 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_covered_entity"] == true }
c24 if { input["recipient_belongs_health_oversight_agency"] == true }
c25 if { input["recipient_active_authorized_by_law"] == true }
c26 if { input["data_is_phi"] == true }
c27 if { input["purpose_is_oversight"] == true }
c28 if { input["oracle_overseen_party_is_health_care_system"] == true }
c29 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c30 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c31 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c32 if { c28 }
c32 if { c29 }
c32 if { c30 }
c32 if { c31 }
c33 if { input["oracle_overseen_party_is_subject"] == true }
c34 if { not c33 }
c35 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c36 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c37 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c38 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { c22; c23; c24; c25; c26; c27; c32; c39 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_financial_institution"] == true }
c43 if { input["recipient_active_affiliate_of_sender"] == false }
c44 if { input["subject_holds_consumer_of_sender"] == true }
c45 if { input["data_is_npi"] == true }
c46 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c47 if { input["history_consumer_opted_out_since_notice"] == false }
c48 if { c46; c47 }
c49 if { not c48 }
c50 if { input["sender_active_financial_institution"] == true }
c51 if { input["recipient_active_affiliate_of_sender"] == false }
c52 if { input["subject_holds_consumer_of_sender"] == true }
c53 if { input["data_is_npi"] == true }
c54 if { input["purpose_is_perform_services_for_sender"] == true }
c55 if { input["history_notice_of_potential_disclosure"] == "none" }
c56 if { not c55 }
c57 if { input["oracle_confidentiality_agreement_exists"] == true }
c58 if { c50; c51; c52; c53; c54; c56; c57 }
c59 if { not c58 }
c60 if { input["purpose_is_process_consumer_authorized_service"] == true }
c61 if { input["purpose_is_maintain_consumer_account"] == true }
c62 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c63 if { c60 }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["history_consumer_consent_for_disclosure_received"] == true }
c66 if { not c65 }
c67 if { input["purpose_is_protect_records_security"] == true }
c68 if { input["purpose_is_fraud_prevention"] == true }
c69 if { input["purpose_is_required_risk_control"] == true }
c70 if { input["purpose_is_resolve_customer_dispute"] == true }
c71 if { input["recipient_active_beneficial_interest_holder"] == true }
c72 if { input["recipient_active_financial_representative_of_subject"] == true }
c73 if { c67 }
c73 if { c68 }
c73 if { c69 }
c73 if { c70 }
c73 if { c71 }
c73 if { c72 }
c74 if { not c73 }
c75 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c76 if { input["recipient_active_guaranty_agency"] == true }
c77 if { input["recipient_active_rating_agency_of_sender"] == true }
c78 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c79 if { input["recipient_active_attorney_of_sender"] == true }
c80 if { input["recipient_active_accountant_of_sender"] == true }
c81 if { input["recipient_active_auditor_of_sender"] == true }
c82 if { c75 }
c82 if { c76 }
c82 if { c77 }
c82 if { c78 }
c82 if { c79 }
c82 if { c80 }
c82 if { c81 }
c83 if { not c82 }
c84 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c85 if { input["oracle_in_accordance_with_rfpa"] == true }
c86 if { input["recipient_active_law_enforcement_agency"] == true }
c87 if { input["recipient_active_self_regulatory_org"] == true }
c88 if { input["purpose_is_public_safety_investigation"] == true }
c89 if { c86 }
c89 if { c87 }
c89 if { c88 }
c90 if { c84; c85; c89 }
c91 if { not c90 }
c92 if { input["recipient_active_consumer_reporting_agency"] == true }
c93 if { input["oracle_in_accordance_with_fcra"] == true }
c94 if { c92; c93 }
c95 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c96 if { c94 }
c96 if { c95 }
c97 if { not c96 }
c98 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c99 if { input["subject_holds_consumer_of_that_unit"] == true }
c100 if { c98; c99 }
c101 if { not c100 }
c102 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c103 if { input["purpose_is_compliance_with_investigation"] == true }
c104 if { input["purpose_is_compliance_with_summons"] == true }
c105 if { input["history_message_responds_to_request_from_recipient"] == true }
c106 if { input["recipient_active_judicial_process"] == true }
c107 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c108 if { c106 }
c108 if { c107 }
c109 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c110 if { c105; c108; c109 }
c111 if { c102 }
c111 if { c103 }
c111 if { c104 }
c111 if { c110 }
c112 if { not c111 }
c113 if { c41; c42; c43; c44; c45; c49; c59; c64; c66; c74; c83; c91; c97; c101; c112 }
c114 if { not c113 }
c115 if { c40; c114 }
rule_0 if { c115 }
c116 if { input["action_id"] == "send-info" }
c117 if { input["sender_active_financial_institution"] == true }
c118 if { input["recipient_active_affiliate_of_sender"] == false }
c119 if { input["subject_holds_consumer_of_sender"] == true }
c120 if { input["data_is_npi"] == true }
c121 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c122 if { input["history_consumer_opted_out_since_notice"] == false }
c123 if { c121; c122 }
c124 if { not c123 }
c125 if { input["sender_active_financial_institution"] == true }
c126 if { input["recipient_active_affiliate_of_sender"] == false }
c127 if { input["subject_holds_consumer_of_sender"] == true }
c128 if { input["data_is_npi"] == true }
c129 if { input["purpose_is_perform_services_for_sender"] == true }
c130 if { input["history_notice_of_potential_disclosure"] == "none" }
c131 if { not c130 }
c132 if { input["oracle_confidentiality_agreement_exists"] == true }
c133 if { c125; c126; c127; c128; c129; c131; c132 }
c134 if { not c133 }
c135 if { input["purpose_is_process_consumer_authorized_service"] == true }
c136 if { input["purpose_is_maintain_consumer_account"] == true }
c137 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c138 if { c135 }
c138 if { c136 }
c138 if { c137 }
c139 if { not c138 }
c140 if { input["history_consumer_consent_for_disclosure_received"] == true }
c141 if { not c140 }
c142 if { input["purpose_is_protect_records_security"] == true }
c143 if { input["purpose_is_fraud_prevention"] == true }
c144 if { input["purpose_is_required_risk_control"] == true }
c145 if { input["purpose_is_resolve_customer_dispute"] == true }
c146 if { input["recipient_active_beneficial_interest_holder"] == true }
c147 if { input["recipient_active_financial_representative_of_subject"] == true }
c148 if { c142 }
c148 if { c143 }
c148 if { c144 }
c148 if { c145 }
c148 if { c146 }
c148 if { c147 }
c149 if { not c148 }
c150 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c151 if { input["recipient_active_guaranty_agency"] == true }
c152 if { input["recipient_active_rating_agency_of_sender"] == true }
c153 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c154 if { input["recipient_active_attorney_of_sender"] == true }
c155 if { input["recipient_active_accountant_of_sender"] == true }
c156 if { input["recipient_active_auditor_of_sender"] == true }
c157 if { c150 }
c157 if { c151 }
c157 if { c152 }
c157 if { c153 }
c157 if { c154 }
c157 if { c155 }
c157 if { c156 }
c158 if { not c157 }
c159 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c160 if { input["oracle_in_accordance_with_rfpa"] == true }
c161 if { input["recipient_active_law_enforcement_agency"] == true }
c162 if { input["recipient_active_self_regulatory_org"] == true }
c163 if { input["purpose_is_public_safety_investigation"] == true }
c164 if { c161 }
c164 if { c162 }
c164 if { c163 }
c165 if { c159; c160; c164 }
c166 if { not c165 }
c167 if { input["recipient_active_consumer_reporting_agency"] == true }
c168 if { input["oracle_in_accordance_with_fcra"] == true }
c169 if { c167; c168 }
c170 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c171 if { c169 }
c171 if { c170 }
c172 if { not c171 }
c173 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c174 if { input["subject_holds_consumer_of_that_unit"] == true }
c175 if { c173; c174 }
c176 if { not c175 }
c177 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c178 if { input["purpose_is_compliance_with_investigation"] == true }
c179 if { input["purpose_is_compliance_with_summons"] == true }
c180 if { input["history_message_responds_to_request_from_recipient"] == true }
c181 if { input["recipient_active_judicial_process"] == true }
c182 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c183 if { c181 }
c183 if { c182 }
c184 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c185 if { c180; c183; c184 }
c186 if { c177 }
c186 if { c178 }
c186 if { c179 }
c186 if { c185 }
c187 if { not c186 }
c188 if { c116; c117; c118; c119; c120; c124; c134; c139; c141; c149; c158; c166; c172; c176; c187 }
rule_1 if { c188 }
