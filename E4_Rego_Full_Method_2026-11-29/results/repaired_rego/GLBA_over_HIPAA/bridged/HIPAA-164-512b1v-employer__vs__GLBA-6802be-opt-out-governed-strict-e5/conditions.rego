package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_provider"] == true }
c2 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c3 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c4 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c5 if { c2 }
c5 if { c3 }
c5 if { c4 }
c6 if { input["recipient_active_employer"] == true }
c7 if { input["subject_holds_workforce_member_of_recipient"] == true }
c8 if { input["data_is_workplace_injury_findings"] == true }
c9 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c10 if { c8; c9 }
c11 if { input["data_is_medical_surveillance_findings"] == true }
c12 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c13 if { c11; c12 }
c14 if { c10 }
c14 if { c13 }
c15 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c16 if { c0; c1; c5; c6; c7; c14; c15 }
c17 if { not c16 }
c18 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_provider"] == true }
c22 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c23 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c24 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { input["recipient_active_employer"] == true }
c27 if { input["subject_holds_workforce_member_of_recipient"] == true }
c28 if { input["data_is_workplace_injury_findings"] == true }
c29 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c30 if { c28; c29 }
c31 if { input["data_is_medical_surveillance_findings"] == true }
c32 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c33 if { c31; c32 }
c34 if { c30 }
c34 if { c33 }
c35 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c36 if { c20; c21; c25; c26; c27; c34; c35 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_financial_institution"] == true }
c39 if { input["recipient_active_affiliate_of_sender"] == false }
c40 if { input["subject_holds_consumer_of_sender"] == true }
c41 if { input["data_is_npi"] == true }
c42 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c43 if { input["history_consumer_opted_out_since_notice"] == false }
c44 if { c42; c43 }
c45 if { not c44 }
c46 if { input["sender_active_financial_institution"] == true }
c47 if { input["recipient_active_affiliate_of_sender"] == false }
c48 if { input["subject_holds_consumer_of_sender"] == true }
c49 if { input["data_is_npi"] == true }
c50 if { input["purpose_is_perform_services_for_sender"] == true }
c51 if { input["history_notice_of_potential_disclosure"] == "none" }
c52 if { not c51 }
c53 if { input["oracle_confidentiality_agreement_exists"] == true }
c54 if { c46; c47; c48; c49; c50; c52; c53 }
c55 if { not c54 }
c56 if { input["purpose_is_process_consumer_authorized_service"] == true }
c57 if { input["purpose_is_maintain_consumer_account"] == true }
c58 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["history_consumer_consent_for_disclosure_received"] == true }
c62 if { not c61 }
c63 if { input["purpose_is_protect_records_security"] == true }
c64 if { input["purpose_is_fraud_prevention"] == true }
c65 if { input["purpose_is_required_risk_control"] == true }
c66 if { input["purpose_is_resolve_customer_dispute"] == true }
c67 if { input["recipient_active_beneficial_interest_holder"] == true }
c68 if { input["recipient_active_financial_representative_of_subject"] == true }
c69 if { c63 }
c69 if { c64 }
c69 if { c65 }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c72 if { input["recipient_active_guaranty_agency"] == true }
c73 if { input["recipient_active_rating_agency_of_sender"] == true }
c74 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c75 if { input["recipient_active_attorney_of_sender"] == true }
c76 if { input["recipient_active_accountant_of_sender"] == true }
c77 if { input["recipient_active_auditor_of_sender"] == true }
c78 if { c71 }
c78 if { c72 }
c78 if { c73 }
c78 if { c74 }
c78 if { c75 }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c81 if { input["oracle_in_accordance_with_rfpa"] == true }
c82 if { input["recipient_active_law_enforcement_agency"] == true }
c83 if { input["recipient_active_self_regulatory_org"] == true }
c84 if { input["purpose_is_public_safety_investigation"] == true }
c85 if { c82 }
c85 if { c83 }
c85 if { c84 }
c86 if { c80; c81; c85 }
c87 if { not c86 }
c88 if { input["recipient_active_consumer_reporting_agency"] == true }
c89 if { input["oracle_in_accordance_with_fcra"] == true }
c90 if { c88; c89 }
c91 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c92 if { c90 }
c92 if { c91 }
c93 if { not c92 }
c94 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c95 if { input["subject_holds_consumer_of_that_unit"] == true }
c96 if { c94; c95 }
c97 if { not c96 }
c98 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c99 if { input["purpose_is_compliance_with_investigation"] == true }
c100 if { input["purpose_is_compliance_with_summons"] == true }
c101 if { input["history_message_responds_to_request_from_recipient"] == true }
c102 if { input["recipient_active_judicial_process"] == true }
c103 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c104 if { c102 }
c104 if { c103 }
c105 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c106 if { c101; c104; c105 }
c107 if { c98 }
c107 if { c99 }
c107 if { c100 }
c107 if { c106 }
c108 if { not c107 }
c109 if { c37; c38; c39; c40; c41; c45; c55; c60; c62; c70; c79; c87; c93; c97; c108 }
c110 if { not c109 }
c111 if { c36; c110 }
rule_0 if { c111 }
c112 if { input["action_id"] == "send-info" }
c113 if { input["sender_active_financial_institution"] == true }
c114 if { input["recipient_active_affiliate_of_sender"] == false }
c115 if { input["subject_holds_consumer_of_sender"] == true }
c116 if { input["data_is_npi"] == true }
c117 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c118 if { input["history_consumer_opted_out_since_notice"] == false }
c119 if { c117; c118 }
c120 if { not c119 }
c121 if { input["sender_active_financial_institution"] == true }
c122 if { input["recipient_active_affiliate_of_sender"] == false }
c123 if { input["subject_holds_consumer_of_sender"] == true }
c124 if { input["data_is_npi"] == true }
c125 if { input["purpose_is_perform_services_for_sender"] == true }
c126 if { input["history_notice_of_potential_disclosure"] == "none" }
c127 if { not c126 }
c128 if { input["oracle_confidentiality_agreement_exists"] == true }
c129 if { c121; c122; c123; c124; c125; c127; c128 }
c130 if { not c129 }
c131 if { input["purpose_is_process_consumer_authorized_service"] == true }
c132 if { input["purpose_is_maintain_consumer_account"] == true }
c133 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c134 if { c131 }
c134 if { c132 }
c134 if { c133 }
c135 if { not c134 }
c136 if { input["history_consumer_consent_for_disclosure_received"] == true }
c137 if { not c136 }
c138 if { input["purpose_is_protect_records_security"] == true }
c139 if { input["purpose_is_fraud_prevention"] == true }
c140 if { input["purpose_is_required_risk_control"] == true }
c141 if { input["purpose_is_resolve_customer_dispute"] == true }
c142 if { input["recipient_active_beneficial_interest_holder"] == true }
c143 if { input["recipient_active_financial_representative_of_subject"] == true }
c144 if { c138 }
c144 if { c139 }
c144 if { c140 }
c144 if { c141 }
c144 if { c142 }
c144 if { c143 }
c145 if { not c144 }
c146 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c147 if { input["recipient_active_guaranty_agency"] == true }
c148 if { input["recipient_active_rating_agency_of_sender"] == true }
c149 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c150 if { input["recipient_active_attorney_of_sender"] == true }
c151 if { input["recipient_active_accountant_of_sender"] == true }
c152 if { input["recipient_active_auditor_of_sender"] == true }
c153 if { c146 }
c153 if { c147 }
c153 if { c148 }
c153 if { c149 }
c153 if { c150 }
c153 if { c151 }
c153 if { c152 }
c154 if { not c153 }
c155 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c156 if { input["oracle_in_accordance_with_rfpa"] == true }
c157 if { input["recipient_active_law_enforcement_agency"] == true }
c158 if { input["recipient_active_self_regulatory_org"] == true }
c159 if { input["purpose_is_public_safety_investigation"] == true }
c160 if { c157 }
c160 if { c158 }
c160 if { c159 }
c161 if { c155; c156; c160 }
c162 if { not c161 }
c163 if { input["recipient_active_consumer_reporting_agency"] == true }
c164 if { input["oracle_in_accordance_with_fcra"] == true }
c165 if { c163; c164 }
c166 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c167 if { c165 }
c167 if { c166 }
c168 if { not c167 }
c169 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c170 if { input["subject_holds_consumer_of_that_unit"] == true }
c171 if { c169; c170 }
c172 if { not c171 }
c173 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c174 if { input["purpose_is_compliance_with_investigation"] == true }
c175 if { input["purpose_is_compliance_with_summons"] == true }
c176 if { input["history_message_responds_to_request_from_recipient"] == true }
c177 if { input["recipient_active_judicial_process"] == true }
c178 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c179 if { c177 }
c179 if { c178 }
c180 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c181 if { c176; c179; c180 }
c182 if { c173 }
c182 if { c174 }
c182 if { c175 }
c182 if { c181 }
c183 if { not c182 }
c184 if { c112; c113; c114; c115; c116; c120; c130; c135; c137; c145; c154; c162; c168; c172; c183 }
rule_1 if { c184 }
