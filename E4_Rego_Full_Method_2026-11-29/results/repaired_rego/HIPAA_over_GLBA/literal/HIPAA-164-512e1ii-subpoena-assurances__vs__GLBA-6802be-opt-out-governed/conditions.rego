package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c5 if { input["history_lawful_process_received_from_recipient"] == true }
c6 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c7 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { c1; c2; c3; c4; c5; c8 }
rule_0 if { c9 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_active_financial_institution"] == true }
c12 if { input["recipient_active_affiliate_of_sender"] == false }
c13 if { input["subject_holds_consumer_of_sender"] == true }
c14 if { input["data_is_npi"] == true }
c15 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c16 if { input["history_consumer_opted_out_since_notice"] == false }
c17 if { c15; c16 }
c18 if { not c17 }
c19 if { input["sender_active_financial_institution"] == true }
c20 if { input["recipient_active_affiliate_of_sender"] == false }
c21 if { input["subject_holds_consumer_of_sender"] == true }
c22 if { input["data_is_npi"] == true }
c23 if { input["purpose_is_perform_services_for_sender"] == true }
c24 if { input["history_notice_of_potential_disclosure"] == "none" }
c25 if { not c24 }
c26 if { input["oracle_confidentiality_agreement_exists"] == true }
c27 if { c19; c20; c21; c22; c23; c25; c26 }
c28 if { not c27 }
c29 if { input["purpose_is_process_consumer_authorized_service"] == true }
c30 if { input["purpose_is_maintain_consumer_account"] == true }
c31 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c32 if { c29 }
c32 if { c30 }
c32 if { c31 }
c33 if { not c32 }
c34 if { input["history_consumer_consent_for_disclosure_received"] == true }
c35 if { not c34 }
c36 if { input["purpose_is_protect_records_security"] == true }
c37 if { input["purpose_is_fraud_prevention"] == true }
c38 if { input["purpose_is_required_risk_control"] == true }
c39 if { input["purpose_is_resolve_customer_dispute"] == true }
c40 if { input["recipient_active_beneficial_interest_holder"] == true }
c41 if { input["recipient_active_financial_representative_of_subject"] == true }
c42 if { c36 }
c42 if { c37 }
c42 if { c38 }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { not c42 }
c44 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c45 if { input["recipient_active_guaranty_agency"] == true }
c46 if { input["recipient_active_rating_agency_of_sender"] == true }
c47 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c48 if { input["recipient_active_attorney_of_sender"] == true }
c49 if { input["recipient_active_accountant_of_sender"] == true }
c50 if { input["recipient_active_auditor_of_sender"] == true }
c51 if { c44 }
c51 if { c45 }
c51 if { c46 }
c51 if { c47 }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c54 if { input["oracle_in_accordance_with_rfpa"] == true }
c55 if { input["recipient_active_law_enforcement_agency"] == true }
c56 if { input["recipient_active_self_regulatory_org"] == true }
c57 if { input["purpose_is_public_safety_investigation"] == true }
c58 if { c53 }
c58 if { c54 }
c58 if { c55 }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["recipient_active_consumer_reporting_agency"] == true }
c61 if { input["oracle_in_accordance_with_fcra"] == true }
c62 if { c60; c61 }
c63 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c64 if { c62 }
c64 if { c63 }
c65 if { not c64 }
c66 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c67 if { input["subject_holds_consumer_of_that_unit"] == true }
c68 if { c66; c67 }
c69 if { not c68 }
c70 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c71 if { input["purpose_is_compliance_with_investigation"] == true }
c72 if { input["purpose_is_compliance_with_summons"] == true }
c73 if { input["history_message_responds_to_request_from_recipient"] == true }
c74 if { input["recipient_active_judicial_process"] == true }
c75 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c76 if { c74 }
c76 if { c75 }
c77 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c78 if { c73; c76; c77 }
c79 if { c70 }
c79 if { c71 }
c79 if { c72 }
c79 if { c78 }
c80 if { not c79 }
c81 if { c10; c11; c12; c13; c14; c18; c28; c33; c35; c43; c52; c59; c65; c69; c80 }
c82 if { input["action_id"] == "send-info" }
c83 if { input["sender_active_covered_entity"] == true }
c84 if { input["data_is_phi"] == true }
c85 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c86 if { input["history_lawful_process_received_from_recipient"] == true }
c87 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c88 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c89 if { c87 }
c89 if { c88 }
c90 if { c82; c83; c84; c85; c86; c89 }
c91 if { not c90 }
c92 if { c81; c91 }
rule_1 if { c92 }
