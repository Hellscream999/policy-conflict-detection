package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c3 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c6 if { input["recipient_active_oversight_agency"] == true }
c7 if { input["recipient_active_public_health_authority"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c10 if { c8; c9 }
c11 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c12 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c13 if { c11; c12 }
c14 if { input["recipient_active_attorney_of_sender"] == true }
c15 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c16 if { c14; c15 }
c17 if { c10 }
c17 if { c13 }
c17 if { c16 }
c18 if { input["data_is_phi"] == true }
c19 if { c1; c4; c5; c17; c18 }
rule_0 if { c19 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_npi"] == true }
c25 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c26 if { not c25 }
c27 if { input["purpose_is_process_consumer_authorized_service"] == true }
c28 if { input["purpose_is_maintain_consumer_account"] == true }
c29 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c30 if { c27 }
c30 if { c28 }
c30 if { c29 }
c31 if { not c30 }
c32 if { input["history_consumer_consent_for_disclosure_received"] == true }
c33 if { not c32 }
c34 if { input["purpose_is_protect_records_security"] == true }
c35 if { input["purpose_is_fraud_prevention"] == true }
c36 if { input["purpose_is_required_risk_control"] == true }
c37 if { input["purpose_is_resolve_customer_dispute"] == true }
c38 if { input["recipient_active_beneficial_interest_holder"] == true }
c39 if { input["recipient_active_financial_representative_of_subject"] == true }
c40 if { c34 }
c40 if { c35 }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c43 if { input["recipient_active_guaranty_agency"] == true }
c44 if { input["recipient_active_rating_agency_of_sender"] == true }
c45 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c46 if { input["recipient_active_attorney_of_sender"] == true }
c47 if { input["recipient_active_accountant_of_sender"] == true }
c48 if { input["recipient_active_auditor_of_sender"] == true }
c49 if { c42 }
c49 if { c43 }
c49 if { c44 }
c49 if { c45 }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c52 if { input["oracle_in_accordance_with_rfpa"] == true }
c53 if { input["recipient_active_law_enforcement_agency"] == true }
c54 if { input["recipient_active_self_regulatory_org"] == true }
c55 if { input["purpose_is_public_safety_investigation"] == true }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["recipient_active_consumer_reporting_agency"] == true }
c59 if { input["oracle_in_accordance_with_fcra"] == true }
c60 if { c58; c59 }
c61 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c65 if { input["subject_holds_consumer_of_that_unit"] == true }
c66 if { c64; c65 }
c67 if { not c66 }
c68 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c69 if { input["purpose_is_compliance_with_investigation"] == true }
c70 if { input["purpose_is_compliance_with_summons"] == true }
c71 if { input["history_message_responds_to_request_from_recipient"] == true }
c72 if { input["recipient_active_judicial_process"] == true }
c73 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c76 if { c71; c74; c75 }
c77 if { c68 }
c77 if { c69 }
c77 if { c70 }
c77 if { c76 }
c78 if { not c77 }
c79 if { c20; c21; c22; c23; c24; c26; c31; c33; c41; c50; c57; c63; c67; c78 }
c80 if { input["action_id"] == "send-info" }
c81 if { input["sender_active_workforce_member_of_a_covered_entity"] == true }
c82 if { input["sender_active_business_associate_of_a_covered_entity"] == true }
c83 if { c81 }
c83 if { c82 }
c84 if { input["oracle_believes_unlawful_unethical_or_dangerous"] == true }
c85 if { input["recipient_active_oversight_agency"] == true }
c86 if { input["recipient_active_public_health_authority"] == true }
c87 if { c85 }
c87 if { c86 }
c88 if { input["oracle_recipient_authorized_by_law_to_investigate"] == true }
c89 if { c87; c88 }
c90 if { input["recipient_active_healthcare_accreditation_organization"] == true }
c91 if { input["purpose_is_report_unethical_conduct_allegations"] == true }
c92 if { c90; c91 }
c93 if { input["recipient_active_attorney_of_sender"] == true }
c94 if { input["purpose_is_determine_legal_options_of_sender"] == true }
c95 if { c93; c94 }
c96 if { c89 }
c96 if { c92 }
c96 if { c95 }
c97 if { input["data_is_phi"] == true }
c98 if { c80; c83; c84; c96; c97 }
c99 if { not c98 }
c100 if { c79; c99 }
rule_1 if { c100 }
