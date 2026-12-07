package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_responsible_for_fda_regulated_product"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_quality_safety_effectiveness_of_that_product"] == true }
c6 if { c1; c2; c3; c4; c5 }
rule_0 if { c6 }
c7 if { input["action_id"] == "send-info" }
c8 if { input["sender_active_financial_institution"] == true }
c9 if { input["recipient_active_affiliate_of_sender"] == false }
c10 if { input["subject_holds_consumer_of_sender"] == true }
c11 if { input["data_is_npi"] == true }
c12 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c13 if { input["history_consumer_opted_out_since_notice"] == false }
c14 if { c12; c13 }
c15 if { not c14 }
c16 if { input["sender_active_financial_institution"] == true }
c17 if { input["recipient_active_affiliate_of_sender"] == false }
c18 if { input["subject_holds_consumer_of_sender"] == true }
c19 if { input["data_is_npi"] == true }
c20 if { input["purpose_is_perform_services_for_sender"] == true }
c21 if { input["history_notice_of_potential_disclosure"] == "none" }
c22 if { not c21 }
c23 if { input["oracle_confidentiality_agreement_exists"] == true }
c24 if { c16; c17; c18; c19; c20; c22; c23 }
c25 if { not c24 }
c26 if { input["purpose_is_process_consumer_authorized_service"] == true }
c27 if { input["purpose_is_maintain_consumer_account"] == true }
c28 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c29 if { c26 }
c29 if { c27 }
c29 if { c28 }
c30 if { not c29 }
c31 if { input["history_consumer_consent_for_disclosure_received"] == true }
c32 if { not c31 }
c33 if { input["purpose_is_protect_records_security"] == true }
c34 if { input["purpose_is_fraud_prevention"] == true }
c35 if { input["purpose_is_required_risk_control"] == true }
c36 if { input["purpose_is_resolve_customer_dispute"] == true }
c37 if { input["recipient_active_beneficial_interest_holder"] == true }
c38 if { input["recipient_active_financial_representative_of_subject"] == true }
c39 if { c33 }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { not c39 }
c41 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c42 if { input["recipient_active_guaranty_agency"] == true }
c43 if { input["recipient_active_rating_agency_of_sender"] == true }
c44 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c45 if { input["recipient_active_attorney_of_sender"] == true }
c46 if { input["recipient_active_accountant_of_sender"] == true }
c47 if { input["recipient_active_auditor_of_sender"] == true }
c48 if { c41 }
c48 if { c42 }
c48 if { c43 }
c48 if { c44 }
c48 if { c45 }
c48 if { c46 }
c48 if { c47 }
c49 if { not c48 }
c50 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c51 if { input["oracle_in_accordance_with_rfpa"] == true }
c52 if { input["recipient_active_law_enforcement_agency"] == true }
c53 if { input["recipient_active_self_regulatory_org"] == true }
c54 if { input["purpose_is_public_safety_investigation"] == true }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["recipient_active_consumer_reporting_agency"] == true }
c58 if { input["oracle_in_accordance_with_fcra"] == true }
c59 if { c57; c58 }
c60 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c64 if { input["subject_holds_consumer_of_that_unit"] == true }
c65 if { c63; c64 }
c66 if { not c65 }
c67 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c68 if { input["purpose_is_compliance_with_investigation"] == true }
c69 if { input["purpose_is_compliance_with_summons"] == true }
c70 if { input["history_message_responds_to_request_from_recipient"] == true }
c71 if { input["recipient_active_judicial_process"] == true }
c72 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c73 if { c71 }
c73 if { c72 }
c74 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c75 if { c70; c73; c74 }
c76 if { c67 }
c76 if { c68 }
c76 if { c69 }
c76 if { c75 }
c77 if { not c76 }
c78 if { c7; c8; c9; c10; c11; c15; c25; c30; c32; c40; c49; c56; c62; c66; c77 }
c79 if { input["action_id"] == "send-info" }
c80 if { input["sender_active_covered_entity"] == true }
c81 if { input["recipient_active_responsible_for_fda_regulated_product"] == true }
c82 if { input["data_is_phi"] == true }
c83 if { input["purpose_is_quality_safety_effectiveness_of_that_product"] == true }
c84 if { c79; c80; c81; c82; c83 }
c85 if { not c84 }
c86 if { c78; c85 }
rule_1 if { c86 }
