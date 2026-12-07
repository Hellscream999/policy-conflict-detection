package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_correctional_institution"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c8 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c9 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c10 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c11 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c12 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c13 if { c0; c1; c4; c5; c6; c7; c8; c9; c10; c11; c12 }
c14 if { not c13 }
c15 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c16 if { c14 }
c16 if { c15 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_covered_entity"] == true }
c19 if { input["recipient_active_correctional_institution"] == true }
c20 if { input["recipient_active_law_enforcement_official"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["subject_holds_in_lawful_custody_of_recipient"] == true }
c23 if { input["data_is_phi"] == true }
c24 if { input["oracle_recipient_represents_needed_for_health_care"] == true }
c25 if { input["oracle_recipient_represents_needed_for_inmate_safety"] == true }
c26 if { input["oracle_recipient_represents_needed_for_employee_safety"] == true }
c27 if { input["oracle_recipient_represents_needed_for_transport_safety"] == true }
c28 if { input["oracle_recipient_represents_needed_for_premises_law_enforcement"] == true }
c29 if { input["oracle_recipient_represents_needed_for_safety_security_order"] == true }
c30 if { c17; c18; c21; c22; c23; c24; c25; c26; c27; c28; c29 }
rule_0 if { c30 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_financial_institution"] == true }
c33 if { input["recipient_active_affiliate_of_sender"] == false }
c34 if { input["subject_holds_consumer_of_sender"] == true }
c35 if { input["data_is_npi"] == true }
c36 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c37 if { not c36 }
c38 if { input["purpose_is_process_consumer_authorized_service"] == true }
c39 if { input["purpose_is_maintain_consumer_account"] == true }
c40 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c41 if { c38 }
c41 if { c39 }
c41 if { c40 }
c42 if { not c41 }
c43 if { input["history_consumer_consent_for_disclosure_received"] == true }
c44 if { not c43 }
c45 if { input["purpose_is_protect_records_security"] == true }
c46 if { input["purpose_is_fraud_prevention"] == true }
c47 if { input["purpose_is_required_risk_control"] == true }
c48 if { input["purpose_is_resolve_customer_dispute"] == true }
c49 if { input["recipient_active_beneficial_interest_holder"] == true }
c50 if { input["recipient_active_financial_representative_of_subject"] == true }
c51 if { c45 }
c51 if { c46 }
c51 if { c47 }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c54 if { input["recipient_active_guaranty_agency"] == true }
c55 if { input["recipient_active_rating_agency_of_sender"] == true }
c56 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c57 if { input["recipient_active_attorney_of_sender"] == true }
c58 if { input["recipient_active_accountant_of_sender"] == true }
c59 if { input["recipient_active_auditor_of_sender"] == true }
c60 if { c53 }
c60 if { c54 }
c60 if { c55 }
c60 if { c56 }
c60 if { c57 }
c60 if { c58 }
c60 if { c59 }
c61 if { not c60 }
c62 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c63 if { input["oracle_in_accordance_with_rfpa"] == true }
c64 if { input["recipient_active_law_enforcement_agency"] == true }
c65 if { input["recipient_active_self_regulatory_org"] == true }
c66 if { input["purpose_is_public_safety_investigation"] == true }
c67 if { c62 }
c67 if { c63 }
c67 if { c64 }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["recipient_active_consumer_reporting_agency"] == true }
c70 if { input["oracle_in_accordance_with_fcra"] == true }
c71 if { c69; c70 }
c72 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c73 if { c71 }
c73 if { c72 }
c74 if { not c73 }
c75 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c76 if { input["subject_holds_consumer_of_that_unit"] == true }
c77 if { c75; c76 }
c78 if { not c77 }
c79 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c80 if { input["purpose_is_compliance_with_investigation"] == true }
c81 if { input["purpose_is_compliance_with_summons"] == true }
c82 if { input["history_message_responds_to_request_from_recipient"] == true }
c83 if { input["recipient_active_judicial_process"] == true }
c84 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c85 if { c83 }
c85 if { c84 }
c86 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c87 if { c82; c85; c86 }
c88 if { c79 }
c88 if { c80 }
c88 if { c81 }
c88 if { c87 }
c89 if { not c88 }
c90 if { c31; c32; c33; c34; c35; c37; c42; c44; c52; c61; c68; c74; c78; c89 }
rule_1 if { c90 }
