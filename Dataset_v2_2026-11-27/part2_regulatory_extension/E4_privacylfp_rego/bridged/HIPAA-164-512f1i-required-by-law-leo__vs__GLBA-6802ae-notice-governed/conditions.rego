package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_law_enforcement"] == true }
c5 if { input["oracle_required_by_law"] == true }
c6 if { input["sender_active_covered_entity"] == true }
c7 if { input["recipient_active_public_health_authority"] == true }
c8 if { input["recipient_active_government_authority"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c11 if { input["data_is_phi"] == true }
c12 if { input["purpose_is_reports_of_child_abuse"] == true }
c13 if { c6; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { input["sender_active_covered_entity"] == true }
c16 if { input["recipient_belongs_government_authority"] == true }
c17 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c18 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_reports_of_abuse"] == true }
c21 if { input["oracle_is_required_by_law"] == true }
c22 if { input["oracle_individual_has_agreed"] == true }
c23 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c24 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c25 if { input["subject_holds_incapacitated"] == true }
c26 if { input["oracle_official_assures_not_used_against_subject"] == true }
c27 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c28 if { c25; c26; c27 }
c29 if { c24 }
c29 if { c28 }
c30 if { c23; c29 }
c31 if { c21 }
c31 if { c22 }
c31 if { c30 }
c32 if { c15; c16; c17; c18; c19; c20; c31 }
c33 if { not c32 }
c34 if { c0; c1; c2; c3; c4; c5; c14; c33 }
c35 if { not c34 }
c36 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c37 if { c35 }
c37 if { c36 }
c38 if { input["action_id"] == "send-info" }
c39 if { input["sender_active_covered_entity"] == true }
c40 if { input["recipient_active_law_enforcement_official"] == true }
c41 if { input["data_is_phi"] == true }
c42 if { input["purpose_is_law_enforcement"] == true }
c43 if { input["oracle_required_by_law"] == true }
c44 if { input["sender_active_covered_entity"] == true }
c45 if { input["recipient_active_public_health_authority"] == true }
c46 if { input["recipient_active_government_authority"] == true }
c47 if { c45 }
c47 if { c46 }
c48 if { input["recipient_belongs_authorized_by_law_for_purpose"] == true }
c49 if { input["data_is_phi"] == true }
c50 if { input["purpose_is_reports_of_child_abuse"] == true }
c51 if { c44; c47; c48; c49; c50 }
c52 if { not c51 }
c53 if { input["sender_active_covered_entity"] == true }
c54 if { input["recipient_belongs_government_authority"] == true }
c55 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c56 if { input["oracle_believes_subject_victim_of_abuse"] == true }
c57 if { input["data_is_phi"] == true }
c58 if { input["purpose_is_reports_of_abuse"] == true }
c59 if { input["oracle_is_required_by_law"] == true }
c60 if { input["oracle_individual_has_agreed"] == true }
c61 if { input["oracle_authorized_by_statute_or_regulation"] == true }
c62 if { input["oracle_believes_disclosure_necessary_to_prevent_harm"] == true }
c63 if { input["subject_holds_incapacitated"] == true }
c64 if { input["oracle_official_assures_not_used_against_subject"] == true }
c65 if { input["oracle_official_believes_waiting_hinders_enforcement"] == true }
c66 if { c63; c64; c65 }
c67 if { c62 }
c67 if { c66 }
c68 if { c61; c67 }
c69 if { c59 }
c69 if { c60 }
c69 if { c68 }
c70 if { c53; c54; c55; c56; c57; c58; c69 }
c71 if { not c70 }
c72 if { c38; c39; c40; c41; c42; c43; c52; c71 }
rule_0 if { c72 }
c73 if { input["action_id"] == "send-info" }
c74 if { input["sender_active_financial_institution"] == true }
c75 if { input["recipient_active_affiliate_of_sender"] == false }
c76 if { input["subject_holds_consumer_of_sender"] == true }
c77 if { input["data_is_npi"] == true }
c78 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c79 if { not c78 }
c80 if { input["purpose_is_process_consumer_authorized_service"] == true }
c81 if { input["purpose_is_maintain_consumer_account"] == true }
c82 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c83 if { c80 }
c83 if { c81 }
c83 if { c82 }
c84 if { not c83 }
c85 if { input["history_consumer_consent_for_disclosure_received"] == true }
c86 if { not c85 }
c87 if { input["purpose_is_protect_records_security"] == true }
c88 if { input["purpose_is_fraud_prevention"] == true }
c89 if { input["purpose_is_required_risk_control"] == true }
c90 if { input["purpose_is_resolve_customer_dispute"] == true }
c91 if { input["recipient_active_beneficial_interest_holder"] == true }
c92 if { input["recipient_active_financial_representative_of_subject"] == true }
c93 if { c87 }
c93 if { c88 }
c93 if { c89 }
c93 if { c90 }
c93 if { c91 }
c93 if { c92 }
c94 if { not c93 }
c95 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c96 if { input["recipient_active_guaranty_agency"] == true }
c97 if { input["recipient_active_rating_agency_of_sender"] == true }
c98 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c99 if { input["recipient_active_attorney_of_sender"] == true }
c100 if { input["recipient_active_accountant_of_sender"] == true }
c101 if { input["recipient_active_auditor_of_sender"] == true }
c102 if { c95 }
c102 if { c96 }
c102 if { c97 }
c102 if { c98 }
c102 if { c99 }
c102 if { c100 }
c102 if { c101 }
c103 if { not c102 }
c104 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c105 if { input["oracle_in_accordance_with_rfpa"] == true }
c106 if { input["recipient_active_law_enforcement_agency"] == true }
c107 if { input["recipient_active_self_regulatory_org"] == true }
c108 if { input["purpose_is_public_safety_investigation"] == true }
c109 if { c104 }
c109 if { c105 }
c109 if { c106 }
c109 if { c107 }
c109 if { c108 }
c110 if { not c109 }
c111 if { input["recipient_active_consumer_reporting_agency"] == true }
c112 if { input["oracle_in_accordance_with_fcra"] == true }
c113 if { c111; c112 }
c114 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c115 if { c113 }
c115 if { c114 }
c116 if { not c115 }
c117 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c118 if { input["subject_holds_consumer_of_that_unit"] == true }
c119 if { c117; c118 }
c120 if { not c119 }
c121 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c122 if { input["purpose_is_compliance_with_investigation"] == true }
c123 if { input["purpose_is_compliance_with_summons"] == true }
c124 if { input["history_message_responds_to_request_from_recipient"] == true }
c125 if { input["recipient_active_judicial_process"] == true }
c126 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c127 if { c125 }
c127 if { c126 }
c128 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c129 if { c124; c127; c128 }
c130 if { c121 }
c130 if { c122 }
c130 if { c123 }
c130 if { c129 }
c131 if { not c130 }
c132 if { c73; c74; c75; c76; c77; c79; c84; c86; c94; c103; c110; c116; c120; c131 }
rule_1 if { c132 }
