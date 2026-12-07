package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_belongs_government_authority"] == true }
c3 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c4 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_reports_of_abuse"] == true }
c7 if { input["oracle_is_required_by_law"] == true }
c8 if { input["oracle_individual_has_agreed"] == true }
c9 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c10 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c11 if { input["subject_holds_incapacitated"] == true }
c12 if { input["oracle_official_assures_not_used_against_subject"] == true }
c13 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c14 if { c11; c12; c13 }
c15 if { c10 }
c15 if { c14 }
c16 if { c9; c15 }
c17 if { c7 }
c17 if { c8 }
c17 if { c16 }
c18 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c19 if { input["oracle_believes_notice_would_risk_subject"] == true }
c20 if { c18 }
c20 if { c19 }
c21 if { c0; c1; c2; c3; c4; c5; c6; c17; c20 }
c22 if { not c21 }
c23 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c24 if { c22 }
c24 if { c23 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_covered_entity"] == true }
c27 if { input["recipient_belongs_government_authority"] == true }
c28 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c29 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c30 if { input["data_is_phi"] == true }
c31 if { input["purpose_is_reports_of_abuse"] == true }
c32 if { input["oracle_is_required_by_law"] == true }
c33 if { input["oracle_individual_has_agreed"] == true }
c34 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c35 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c36 if { input["subject_holds_incapacitated"] == true }
c37 if { input["oracle_official_assures_not_used_against_subject"] == true }
c38 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c39 if { c36; c37; c38 }
c40 if { c35 }
c40 if { c39 }
c41 if { c34; c40 }
c42 if { c32 }
c42 if { c33 }
c42 if { c41 }
c43 if { input["history_notice_of_report_to_subject_sent_promptly"] == true }
c44 if { input["oracle_believes_notice_would_risk_subject"] == true }
c45 if { c43 }
c45 if { c44 }
c46 if { c25; c26; c27; c28; c29; c30; c31; c42; c45 }
rule_0 if { c46 }
c47 if { input["action_id"] == "send-info" }
c48 if { input["sender_active_financial_institution"] == true }
c49 if { input["recipient_active_affiliate_of_sender"] == false }
c50 if { input["subject_holds_consumer_of_sender"] == true }
c51 if { input["data_is_npi"] == true }
c52 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c53 if { not c52 }
c54 if { input["purpose_is_process_consumer_authorized_service"] == true }
c55 if { input["purpose_is_maintain_consumer_account"] == true }
c56 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["history_consumer_consent_for_disclosure_received"] == true }
c60 if { not c59 }
c61 if { input["purpose_is_protect_records_security"] == true }
c62 if { input["purpose_is_fraud_prevention"] == true }
c63 if { input["purpose_is_required_risk_control"] == true }
c64 if { input["purpose_is_resolve_customer_dispute"] == true }
c65 if { input["recipient_active_beneficial_interest_holder"] == true }
c66 if { input["recipient_active_financial_representative_of_subject"] == true }
c67 if { c61 }
c67 if { c62 }
c67 if { c63 }
c67 if { c64 }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c70 if { input["recipient_active_guaranty_agency"] == true }
c71 if { input["recipient_active_rating_agency_of_sender"] == true }
c72 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c73 if { input["recipient_active_attorney_of_sender"] == true }
c74 if { input["recipient_active_accountant_of_sender"] == true }
c75 if { input["recipient_active_auditor_of_sender"] == true }
c76 if { c69 }
c76 if { c70 }
c76 if { c71 }
c76 if { c72 }
c76 if { c73 }
c76 if { c74 }
c76 if { c75 }
c77 if { not c76 }
c78 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c79 if { input["oracle_in_accordance_with_rfpa"] == true }
c80 if { input["recipient_active_law_enforcement_agency"] == true }
c81 if { input["recipient_active_self_regulatory_org"] == true }
c82 if { input["purpose_is_public_safety_investigation"] == true }
c83 if { c78 }
c83 if { c79 }
c83 if { c80 }
c83 if { c81 }
c83 if { c82 }
c84 if { not c83 }
c85 if { input["recipient_active_consumer_reporting_agency"] == true }
c86 if { input["oracle_in_accordance_with_fcra"] == true }
c87 if { c85; c86 }
c88 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c89 if { c87 }
c89 if { c88 }
c90 if { not c89 }
c91 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c92 if { input["subject_holds_consumer_of_that_unit"] == true }
c93 if { c91; c92 }
c94 if { not c93 }
c95 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c96 if { input["purpose_is_compliance_with_investigation"] == true }
c97 if { input["purpose_is_compliance_with_summons"] == true }
c98 if { input["history_message_responds_to_request_from_recipient"] == true }
c99 if { input["recipient_active_judicial_process"] == true }
c100 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c101 if { c99 }
c101 if { c100 }
c102 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c103 if { c98; c101; c102 }
c104 if { c95 }
c104 if { c96 }
c104 if { c97 }
c104 if { c103 }
c105 if { not c104 }
c106 if { c47; c48; c49; c50; c51; c53; c58; c60; c68; c77; c84; c90; c94; c105 }
rule_1 if { c106 }
