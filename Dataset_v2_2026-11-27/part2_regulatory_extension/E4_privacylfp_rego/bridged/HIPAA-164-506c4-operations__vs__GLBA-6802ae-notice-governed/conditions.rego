package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c5 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c6 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c7 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c8 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c9 if { c6 }
c9 if { c7 }
c9 if { c8 }
c10 if { c0; c1; c2; c3; c4; c5; c9 }
c11 if { not c10 }
c12 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c13 if { c11 }
c13 if { c12 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_covered_entity"] == true }
c16 if { input["recipient_active_covered_entity"] == true }
c17 if { input["data_is_phi"] == true }
c18 if { input["history_sender_had_relationship_with_subject_covering_data"] == true }
c19 if { input["history_recipient_had_relationship_with_subject_covering_data"] == true }
c20 if { input["purpose_is_healthcare_operations_paras_1_2_of_recipient"] == true }
c21 if { input["purpose_is_healthcare_fraud_abuse_detection"] == true }
c22 if { input["purpose_is_healthcare_fraud_abuse_compliance"] == true }
c23 if { c20 }
c23 if { c21 }
c23 if { c22 }
c24 if { c14; c15; c16; c17; c18; c19; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c31 if { not c30 }
c32 if { input["purpose_is_process_consumer_authorized_service"] == true }
c33 if { input["purpose_is_maintain_consumer_account"] == true }
c34 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c35 if { c32 }
c35 if { c33 }
c35 if { c34 }
c36 if { not c35 }
c37 if { input["history_consumer_consent_for_disclosure_received"] == true }
c38 if { not c37 }
c39 if { input["purpose_is_protect_records_security"] == true }
c40 if { input["purpose_is_fraud_prevention"] == true }
c41 if { input["purpose_is_required_risk_control"] == true }
c42 if { input["purpose_is_resolve_customer_dispute"] == true }
c43 if { input["recipient_active_beneficial_interest_holder"] == true }
c44 if { input["recipient_active_financial_representative_of_subject"] == true }
c45 if { c39 }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c48 if { input["recipient_active_guaranty_agency"] == true }
c49 if { input["recipient_active_rating_agency_of_sender"] == true }
c50 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c51 if { input["recipient_active_attorney_of_sender"] == true }
c52 if { input["recipient_active_accountant_of_sender"] == true }
c53 if { input["recipient_active_auditor_of_sender"] == true }
c54 if { c47 }
c54 if { c48 }
c54 if { c49 }
c54 if { c50 }
c54 if { c51 }
c54 if { c52 }
c54 if { c53 }
c55 if { not c54 }
c56 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c57 if { input["oracle_in_accordance_with_rfpa"] == true }
c58 if { input["recipient_active_law_enforcement_agency"] == true }
c59 if { input["recipient_active_self_regulatory_org"] == true }
c60 if { input["purpose_is_public_safety_investigation"] == true }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["recipient_active_consumer_reporting_agency"] == true }
c64 if { input["oracle_in_accordance_with_fcra"] == true }
c65 if { c63; c64 }
c66 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c70 if { input["subject_holds_consumer_of_that_unit"] == true }
c71 if { c69; c70 }
c72 if { not c71 }
c73 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c74 if { input["purpose_is_compliance_with_investigation"] == true }
c75 if { input["purpose_is_compliance_with_summons"] == true }
c76 if { input["history_message_responds_to_request_from_recipient"] == true }
c77 if { input["recipient_active_judicial_process"] == true }
c78 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c79 if { c77 }
c79 if { c78 }
c80 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c81 if { c76; c79; c80 }
c82 if { c73 }
c82 if { c74 }
c82 if { c75 }
c82 if { c81 }
c83 if { not c82 }
c84 if { c25; c26; c27; c28; c29; c31; c36; c38; c46; c55; c62; c68; c72; c83 }
rule_1 if { c84 }
