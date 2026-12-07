package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_health_plan"] == true }
c2 if { input["sender_active_government_public_benefits_program"] == true }
c3 if { input["recipient_active_government_public_benefits_program"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c6 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c7 if { c0; c1; c2; c3; c4; c5; c6 }
c8 if { not c7 }
c9 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_health_plan"] == true }
c13 if { input["sender_active_government_public_benefits_program"] == true }
c14 if { input["recipient_active_government_public_benefits_program"] == true }
c15 if { input["data_is_phi"] == true }
c16 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c17 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c18 if { c11; c12; c13; c14; c15; c16; c17 }
rule_0 if { c18 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_financial_institution"] == true }
c21 if { input["recipient_active_affiliate_of_sender"] == false }
c22 if { input["subject_holds_consumer_of_sender"] == true }
c23 if { input["data_is_npi"] == true }
c24 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c25 if { input["history_consumer_opted_out_since_notice"] == false }
c26 if { c24; c25 }
c27 if { not c26 }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["purpose_is_perform_services_for_sender"] == true }
c33 if { input["history_notice_of_potential_disclosure"] == "none" }
c34 if { not c33 }
c35 if { input["oracle_confidentiality_agreement_exists"] == true }
c36 if { c28; c29; c30; c31; c32; c34; c35 }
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
c67 if { c64 }
c67 if { c65 }
c67 if { c66 }
c68 if { c62; c63; c67 }
c69 if { not c68 }
c70 if { input["recipient_active_consumer_reporting_agency"] == true }
c71 if { input["oracle_in_accordance_with_fcra"] == true }
c72 if { c70; c71 }
c73 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { not c74 }
c76 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c77 if { input["subject_holds_consumer_of_that_unit"] == true }
c78 if { c76; c77 }
c79 if { not c78 }
c80 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c81 if { input["purpose_is_compliance_with_investigation"] == true }
c82 if { input["purpose_is_compliance_with_summons"] == true }
c83 if { input["history_message_responds_to_request_from_recipient"] == true }
c84 if { input["recipient_active_judicial_process"] == true }
c85 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c86 if { c84 }
c86 if { c85 }
c87 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c88 if { c83; c86; c87 }
c89 if { c80 }
c89 if { c81 }
c89 if { c82 }
c89 if { c88 }
c90 if { not c89 }
c91 if { c19; c20; c21; c22; c23; c27; c37; c42; c44; c52; c61; c69; c75; c79; c90 }
c92 if { input["action_id"] == "send-info" }
c93 if { input["sender_active_health_plan"] == true }
c94 if { input["sender_active_government_public_benefits_program"] == true }
c95 if { input["recipient_active_government_public_benefits_program"] == true }
c96 if { input["data_is_phi"] == true }
c97 if { input["oracle_relates_to_eligibility_enrollment_in_sender_plan"] == true }
c98 if { input["oracle_required_or_authorized_by_statute_or_regulation"] == true }
c99 if { c92; c93; c94; c95; c96; c97; c98 }
c100 if { not c99 }
c101 if { c91; c100 }
rule_1 if { c101 }
