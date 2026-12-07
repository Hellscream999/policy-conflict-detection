package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_health_plan"] == true }
c3 if { input["sender_active_government_public_benefits_program"] == true }
c4 if { input["recipient_active_government_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c7 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c8 if { c1; c2; c3; c4; c5; c6; c7 }
rule_0 if { c8 }
c9 if { input["action_id"] == "send-info" }
c10 if { input["sender_active_financial_institution"] == true }
c11 if { input["recipient_active_affiliate_of_sender"] == false }
c12 if { input["subject_holds_consumer_of_sender"] == true }
c13 if { input["data_is_npi"] == true }
c14 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c15 if { input["history_consumer_opted_out_since_notice"] == false }
c16 if { c14; c15 }
c17 if { not c16 }
c18 if { input["sender_active_financial_institution"] == true }
c19 if { input["recipient_active_affiliate_of_sender"] == false }
c20 if { input["subject_holds_consumer_of_sender"] == true }
c21 if { input["data_is_npi"] == true }
c22 if { input["purpose_is_perform_services_for_sender"] == true }
c23 if { input["history_notice_of_potential_disclosure"] == "none" }
c24 if { not c23 }
c25 if { input["oracle_confidentiality_agreement_exists"] == true }
c26 if { c18; c19; c20; c21; c22; c24; c25 }
c27 if { not c26 }
c28 if { input["purpose_is_process_consumer_authorized_service"] == true }
c29 if { input["purpose_is_maintain_consumer_account"] == true }
c30 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c31 if { c28 }
c31 if { c29 }
c31 if { c30 }
c32 if { not c31 }
c33 if { input["history_consumer_consent_for_disclosure_received"] == true }
c34 if { not c33 }
c35 if { input["purpose_is_protect_records_security"] == true }
c36 if { input["purpose_is_fraud_prevention"] == true }
c37 if { input["purpose_is_required_risk_control"] == true }
c38 if { input["purpose_is_resolve_customer_dispute"] == true }
c39 if { input["recipient_active_beneficial_interest_holder"] == true }
c40 if { input["recipient_active_financial_representative_of_subject"] == true }
c41 if { c35 }
c41 if { c36 }
c41 if { c37 }
c41 if { c38 }
c41 if { c39 }
c41 if { c40 }
c42 if { not c41 }
c43 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c44 if { input["recipient_active_guaranty_agency"] == true }
c45 if { input["recipient_active_rating_agency_of_sender"] == true }
c46 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c47 if { input["recipient_active_attorney_of_sender"] == true }
c48 if { input["recipient_active_accountant_of_sender"] == true }
c49 if { input["recipient_active_auditor_of_sender"] == true }
c50 if { c43 }
c50 if { c44 }
c50 if { c45 }
c50 if { c46 }
c50 if { c47 }
c50 if { c48 }
c50 if { c49 }
c51 if { not c50 }
c52 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c53 if { input["oracle_in_accordance_with_rfpa"] == true }
c54 if { input["recipient_active_law_enforcement_agency"] == true }
c55 if { input["recipient_active_self_regulatory_org"] == true }
c56 if { input["purpose_is_public_safety_investigation"] == true }
c57 if { c52 }
c57 if { c53 }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["recipient_active_consumer_reporting_agency"] == true }
c60 if { input["oracle_in_accordance_with_fcra"] == true }
c61 if { c59; c60 }
c62 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c66 if { input["subject_holds_consumer_of_that_unit"] == true }
c67 if { c65; c66 }
c68 if { not c67 }
c69 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c70 if { input["purpose_is_compliance_with_investigation"] == true }
c71 if { input["purpose_is_compliance_with_summons"] == true }
c72 if { input["history_message_responds_to_request_from_recipient"] == true }
c73 if { input["recipient_active_judicial_process"] == true }
c74 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c77 if { c72; c75; c76 }
c78 if { c69 }
c78 if { c70 }
c78 if { c71 }
c78 if { c77 }
c79 if { not c78 }
c80 if { c9; c10; c11; c12; c13; c17; c27; c32; c34; c42; c51; c58; c64; c68; c79 }
c81 if { input["action_id"] == "send-info" }
c82 if { input["sender_active_health_plan"] == true }
c83 if { input["sender_active_government_public_benefits_program"] == true }
c84 if { input["recipient_active_government_public_benefits_program"] == true }
c85 if { input["data_is_phi"] == true }
c86 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c87 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c88 if { c81; c82; c83; c84; c85; c86; c87 }
c89 if { not c88 }
c90 if { c80; c89 }
rule_1 if { c90 }
