package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c6 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c7 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c8 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c9 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { c1; c2; c3; c4; c5; c6; c10 }
rule_0 if { c11 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_financial_institution"] == true }
c14 if { input["recipient_active_affiliate_of_sender"] == false }
c15 if { input["subject_holds_consumer_of_sender"] == true }
c16 if { input["data_is_npi"] == true }
c17 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c18 if { input["history_consumer_opted_out_since_notice"] == false }
c19 if { c17; c18 }
c20 if { not c19 }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_npi"] == true }
c25 if { input["purpose_is_perform_services_for_sender"] == true }
c26 if { input["history_notice_of_potential_disclosure"] == "none" }
c27 if { not c26 }
c28 if { input["oracle_confidentiality_agreement_exists"] == true }
c29 if { c21; c22; c23; c24; c25; c27; c28 }
c30 if { not c29 }
c31 if { input["purpose_is_process_consumer_authorized_service"] == true }
c32 if { input["purpose_is_maintain_consumer_account"] == true }
c33 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c34 if { c31 }
c34 if { c32 }
c34 if { c33 }
c35 if { not c34 }
c36 if { input["history_consumer_consent_for_disclosure_received"] == true }
c37 if { not c36 }
c38 if { input["purpose_is_protect_records_security"] == true }
c39 if { input["purpose_is_fraud_prevention"] == true }
c40 if { input["purpose_is_required_risk_control"] == true }
c41 if { input["purpose_is_resolve_customer_dispute"] == true }
c42 if { input["recipient_active_beneficial_interest_holder"] == true }
c43 if { input["recipient_active_financial_representative_of_subject"] == true }
c44 if { c38 }
c44 if { c39 }
c44 if { c40 }
c44 if { c41 }
c44 if { c42 }
c44 if { c43 }
c45 if { not c44 }
c46 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c47 if { input["recipient_active_guaranty_agency"] == true }
c48 if { input["recipient_active_rating_agency_of_sender"] == true }
c49 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c50 if { input["recipient_active_attorney_of_sender"] == true }
c51 if { input["recipient_active_accountant_of_sender"] == true }
c52 if { input["recipient_active_auditor_of_sender"] == true }
c53 if { c46 }
c53 if { c47 }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c56 if { input["oracle_in_accordance_with_rfpa"] == true }
c57 if { input["recipient_active_law_enforcement_agency"] == true }
c58 if { input["recipient_active_self_regulatory_org"] == true }
c59 if { input["purpose_is_public_safety_investigation"] == true }
c60 if { c55 }
c60 if { c56 }
c60 if { c57 }
c60 if { c58 }
c60 if { c59 }
c61 if { not c60 }
c62 if { input["recipient_active_consumer_reporting_agency"] == true }
c63 if { input["oracle_in_accordance_with_fcra"] == true }
c64 if { c62; c63 }
c65 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c66 if { c64 }
c66 if { c65 }
c67 if { not c66 }
c68 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c69 if { input["subject_holds_consumer_of_that_unit"] == true }
c70 if { c68; c69 }
c71 if { not c70 }
c72 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c73 if { input["purpose_is_compliance_with_investigation"] == true }
c74 if { input["purpose_is_compliance_with_summons"] == true }
c75 if { input["history_message_responds_to_request_from_recipient"] == true }
c76 if { input["recipient_active_judicial_process"] == true }
c77 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c78 if { c76 }
c78 if { c77 }
c79 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c80 if { c75; c78; c79 }
c81 if { c72 }
c81 if { c73 }
c81 if { c74 }
c81 if { c80 }
c82 if { not c81 }
c83 if { c12; c13; c14; c15; c16; c20; c30; c35; c37; c45; c54; c61; c67; c71; c82 }
c84 if { input["action_id"] == "send-info" }
c85 if { input["sender_active_covered_entity"] == true }
c86 if { input["recipient_active_covered_entity"] == true }
c87 if { input["data_is_phi"] == true }
c88 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c89 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c90 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c91 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c92 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c93 if { c90 }
c93 if { c91 }
c93 if { c92 }
c94 if { c84; c85; c86; c87; c88; c89; c93 }
c95 if { not c94 }
c96 if { c83; c95 }
rule_1 if { c96 }
