package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_law_enforcement"] == true }
c6 if { input["oracle_required_by_law"] == true }
c7 if { input["sender_active_covered_entity"] == true }
c8 if { input["recipient_active_public_health_authority"] == true }
c9 if { input["recipient_active_government_authority"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c12 if { input["data_is_phi"] == true }
c13 if { input["purpose_is_reports_of_child_abuse"] == true }
c14 if { c7; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_belongs_government_authority"] == true }
c18 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c19 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["purpose_is_reports_of_abuse"] == true }
c22 if { input["oracle_is_required_by_law"] == true }
c23 if { input["oracle_individual_has_agreed"] == true }
c24 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c25 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c26 if { input["subject_holds_incapacitated"] == true }
c27 if { input["oracle_official_assures_not_used_against_subject"] == true }
c28 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c29 if { c26; c27; c28 }
c30 if { c25 }
c30 if { c29 }
c31 if { c24; c30 }
c32 if { c22 }
c32 if { c23 }
c32 if { c31 }
c33 if { c16; c17; c18; c19; c20; c21; c32 }
c34 if { not c33 }
c35 if { c1; c2; c3; c4; c5; c6; c15; c34 }
rule_0 if { c35 }
c36 if { input["action_id"] == "send-info" }
c37 if { input["sender_active_financial_institution"] == true }
c38 if { input["recipient_active_affiliate_of_sender"] == false }
c39 if { input["subject_holds_consumer_of_sender"] == true }
c40 if { input["data_is_npi"] == true }
c41 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c42 if { not c41 }
c43 if { input["purpose_is_process_consumer_authorized_service"] == true }
c44 if { input["purpose_is_maintain_consumer_account"] == true }
c45 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["history_consumer_consent_for_disclosure_received"] == true }
c49 if { not c48 }
c50 if { input["purpose_is_protect_records_security"] == true }
c51 if { input["purpose_is_fraud_prevention"] == true }
c52 if { input["purpose_is_required_risk_control"] == true }
c53 if { input["purpose_is_resolve_customer_dispute"] == true }
c54 if { input["recipient_active_beneficial_interest_holder"] == true }
c55 if { input["recipient_active_financial_representative_of_subject"] == true }
c56 if { c50 }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c59 if { input["recipient_active_guaranty_agency"] == true }
c60 if { input["recipient_active_rating_agency_of_sender"] == true }
c61 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c62 if { input["recipient_active_attorney_of_sender"] == true }
c63 if { input["recipient_active_accountant_of_sender"] == true }
c64 if { input["recipient_active_auditor_of_sender"] == true }
c65 if { c58 }
c65 if { c59 }
c65 if { c60 }
c65 if { c61 }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c68 if { input["oracle_in_accordance_with_rfpa"] == true }
c69 if { input["recipient_active_law_enforcement_agency"] == true }
c70 if { input["recipient_active_self_regulatory_org"] == true }
c71 if { input["purpose_is_public_safety_investigation"] == true }
c72 if { c67 }
c72 if { c68 }
c72 if { c69 }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["recipient_active_consumer_reporting_agency"] == true }
c75 if { input["oracle_in_accordance_with_fcra"] == true }
c76 if { c74; c75 }
c77 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c78 if { c76 }
c78 if { c77 }
c79 if { not c78 }
c80 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c81 if { input["subject_holds_consumer_of_that_unit"] == true }
c82 if { c80; c81 }
c83 if { not c82 }
c84 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c85 if { input["purpose_is_compliance_with_investigation"] == true }
c86 if { input["purpose_is_compliance_with_summons"] == true }
c87 if { input["history_message_responds_to_request_from_recipient"] == true }
c88 if { input["recipient_active_judicial_process"] == true }
c89 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c90 if { c88 }
c90 if { c89 }
c91 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c92 if { c87; c90; c91 }
c93 if { c84 }
c93 if { c85 }
c93 if { c86 }
c93 if { c92 }
c94 if { not c93 }
c95 if { c36; c37; c38; c39; c40; c42; c47; c49; c57; c66; c73; c79; c83; c94 }
c96 if { input["action_id"] == "send-info" }
c97 if { input["sender_active_covered_entity"] == true }
c98 if { input["recipient_active_law_enforcement_official"] == true }
c99 if { input["data_is_phi"] == true }
c100 if { input["purpose_is_law_enforcement"] == true }
c101 if { input["oracle_required_by_law"] == true }
c102 if { input["sender_active_covered_entity"] == true }
c103 if { input["recipient_active_public_health_authority"] == true }
c104 if { input["recipient_active_government_authority"] == true }
c105 if { c103 }
c105 if { c104 }
c106 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c107 if { input["data_is_phi"] == true }
c108 if { input["purpose_is_reports_of_child_abuse"] == true }
c109 if { c102; c105; c106; c107; c108 }
c110 if { not c109 }
c111 if { input["sender_active_covered_entity"] == true }
c112 if { input["recipient_belongs_government_authority"] == true }
c113 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c114 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c115 if { input["data_is_phi"] == true }
c116 if { input["purpose_is_reports_of_abuse"] == true }
c117 if { input["oracle_is_required_by_law"] == true }
c118 if { input["oracle_individual_has_agreed"] == true }
c119 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c120 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c121 if { input["subject_holds_incapacitated"] == true }
c122 if { input["oracle_official_assures_not_used_against_subject"] == true }
c123 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c124 if { c121; c122; c123 }
c125 if { c120 }
c125 if { c124 }
c126 if { c119; c125 }
c127 if { c117 }
c127 if { c118 }
c127 if { c126 }
c128 if { c111; c112; c113; c114; c115; c116; c127 }
c129 if { not c128 }
c130 if { c96; c97; c98; c99; c100; c101; c110; c129 }
c131 if { not c130 }
c132 if { c95; c131 }
rule_1 if { c132 }
