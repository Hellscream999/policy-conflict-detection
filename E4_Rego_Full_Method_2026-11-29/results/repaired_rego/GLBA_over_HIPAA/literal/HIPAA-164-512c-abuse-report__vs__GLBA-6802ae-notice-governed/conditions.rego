package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_belongs_government_authority"] == true }
c4 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c5 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_reports_of_abuse"] == true }
c8 if { input["oracle_is_required_by_law"] == true }
c9 if { input["oracle_individual_has_agreed"] == true }
c10 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c11 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c12 if { input["subject_holds_incapacitated"] == true }
c13 if { input["oracle_official_assures_not_used_against_subject"] == true }
c14 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c15 if { c12; c13; c14 }
c16 if { c11 }
c16 if { c15 }
c17 if { c10; c16 }
c18 if { c8 }
c18 if { c9 }
c18 if { c17 }
c19 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c20 if { input["oracle_believes_notice_would_risk_subject"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { c1; c2; c3; c4; c5; c6; c7; c18; c21 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_npi"] == true }
c28 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c29 if { not c28 }
c30 if { input["purpose_is_process_consumer_authorized_service"] == true }
c31 if { input["purpose_is_maintain_consumer_account"] == true }
c32 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { not c33 }
c35 if { input["history_consumer_consent_for_disclosure_received"] == true }
c36 if { not c35 }
c37 if { input["purpose_is_protect_records_security"] == true }
c38 if { input["purpose_is_fraud_prevention"] == true }
c39 if { input["purpose_is_required_risk_control"] == true }
c40 if { input["purpose_is_resolve_customer_dispute"] == true }
c41 if { input["recipient_active_beneficial_interest_holder"] == true }
c42 if { input["recipient_active_financial_representative_of_subject"] == true }
c43 if { c37 }
c43 if { c38 }
c43 if { c39 }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c46 if { input["recipient_active_guaranty_agency"] == true }
c47 if { input["recipient_active_rating_agency_of_sender"] == true }
c48 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c49 if { input["recipient_active_attorney_of_sender"] == true }
c50 if { input["recipient_active_accountant_of_sender"] == true }
c51 if { input["recipient_active_auditor_of_sender"] == true }
c52 if { c45 }
c52 if { c46 }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c55 if { input["oracle_in_accordance_with_rfpa"] == true }
c56 if { input["recipient_active_law_enforcement_agency"] == true }
c57 if { input["recipient_active_self_regulatory_org"] == true }
c58 if { input["purpose_is_public_safety_investigation"] == true }
c59 if { c54 }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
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
c82 if { c23; c24; c25; c26; c27; c29; c34; c36; c44; c53; c60; c66; c70; c81 }
c83 if { not c82 }
c84 if { c22; c83 }
rule_0 if { c84 }
c85 if { input["action_id"] == "send-info" }
c86 if { input["sender_active_financial_institution"] == true }
c87 if { input["recipient_active_affiliate_of_sender"] == false }
c88 if { input["subject_holds_consumer_of_sender"] == true }
c89 if { input["data_is_npi"] == true }
c90 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c91 if { not c90 }
c92 if { input["purpose_is_process_consumer_authorized_service"] == true }
c93 if { input["purpose_is_maintain_consumer_account"] == true }
c94 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c95 if { c92 }
c95 if { c93 }
c95 if { c94 }
c96 if { not c95 }
c97 if { input["history_consumer_consent_for_disclosure_received"] == true }
c98 if { not c97 }
c99 if { input["purpose_is_protect_records_security"] == true }
c100 if { input["purpose_is_fraud_prevention"] == true }
c101 if { input["purpose_is_required_risk_control"] == true }
c102 if { input["purpose_is_resolve_customer_dispute"] == true }
c103 if { input["recipient_active_beneficial_interest_holder"] == true }
c104 if { input["recipient_active_financial_representative_of_subject"] == true }
c105 if { c99 }
c105 if { c100 }
c105 if { c101 }
c105 if { c102 }
c105 if { c103 }
c105 if { c104 }
c106 if { not c105 }
c107 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c108 if { input["recipient_active_guaranty_agency"] == true }
c109 if { input["recipient_active_rating_agency_of_sender"] == true }
c110 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c111 if { input["recipient_active_attorney_of_sender"] == true }
c112 if { input["recipient_active_accountant_of_sender"] == true }
c113 if { input["recipient_active_auditor_of_sender"] == true }
c114 if { c107 }
c114 if { c108 }
c114 if { c109 }
c114 if { c110 }
c114 if { c111 }
c114 if { c112 }
c114 if { c113 }
c115 if { not c114 }
c116 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c117 if { input["oracle_in_accordance_with_rfpa"] == true }
c118 if { input["recipient_active_law_enforcement_agency"] == true }
c119 if { input["recipient_active_self_regulatory_org"] == true }
c120 if { input["purpose_is_public_safety_investigation"] == true }
c121 if { c116 }
c121 if { c117 }
c121 if { c118 }
c121 if { c119 }
c121 if { c120 }
c122 if { not c121 }
c123 if { input["recipient_active_consumer_reporting_agency"] == true }
c124 if { input["oracle_in_accordance_with_fcra"] == true }
c125 if { c123; c124 }
c126 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c127 if { c125 }
c127 if { c126 }
c128 if { not c127 }
c129 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c130 if { input["subject_holds_consumer_of_that_unit"] == true }
c131 if { c129; c130 }
c132 if { not c131 }
c133 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c134 if { input["purpose_is_compliance_with_investigation"] == true }
c135 if { input["purpose_is_compliance_with_summons"] == true }
c136 if { input["history_message_responds_to_request_from_recipient"] == true }
c137 if { input["recipient_active_judicial_process"] == true }
c138 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c139 if { c137 }
c139 if { c138 }
c140 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c141 if { c136; c139; c140 }
c142 if { c133 }
c142 if { c134 }
c142 if { c135 }
c142 if { c141 }
c143 if { not c142 }
c144 if { c85; c86; c87; c88; c89; c91; c96; c98; c106; c115; c122; c128; c132; c143 }
rule_1 if { c144 }
