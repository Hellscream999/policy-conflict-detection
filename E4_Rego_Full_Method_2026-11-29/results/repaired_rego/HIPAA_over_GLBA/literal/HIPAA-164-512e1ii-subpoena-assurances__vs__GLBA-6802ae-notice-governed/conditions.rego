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
c15 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c16 if { not c15 }
c17 if { input["purpose_is_process_consumer_authorized_service"] == true }
c18 if { input["purpose_is_maintain_consumer_account"] == true }
c19 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c20 if { c17 }
c20 if { c18 }
c20 if { c19 }
c21 if { not c20 }
c22 if { input["history_consumer_consent_for_disclosure_received"] == true }
c23 if { not c22 }
c24 if { input["purpose_is_protect_records_security"] == true }
c25 if { input["purpose_is_fraud_prevention"] == true }
c26 if { input["purpose_is_required_risk_control"] == true }
c27 if { input["purpose_is_resolve_customer_dispute"] == true }
c28 if { input["recipient_active_beneficial_interest_holder"] == true }
c29 if { input["recipient_active_financial_representative_of_subject"] == true }
c30 if { c24 }
c30 if { c25 }
c30 if { c26 }
c30 if { c27 }
c30 if { c28 }
c30 if { c29 }
c31 if { not c30 }
c32 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c33 if { input["recipient_active_guaranty_agency"] == true }
c34 if { input["recipient_active_rating_agency_of_sender"] == true }
c35 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c36 if { input["recipient_active_attorney_of_sender"] == true }
c37 if { input["recipient_active_accountant_of_sender"] == true }
c38 if { input["recipient_active_auditor_of_sender"] == true }
c39 if { c32 }
c39 if { c33 }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { not c39 }
c41 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c42 if { input["oracle_in_accordance_with_rfpa"] == true }
c43 if { input["recipient_active_law_enforcement_agency"] == true }
c44 if { input["recipient_active_self_regulatory_org"] == true }
c45 if { input["purpose_is_public_safety_investigation"] == true }
c46 if { c41 }
c46 if { c42 }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["recipient_active_consumer_reporting_agency"] == true }
c49 if { input["oracle_in_accordance_with_fcra"] == true }
c50 if { c48; c49 }
c51 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c55 if { input["subject_holds_consumer_of_that_unit"] == true }
c56 if { c54; c55 }
c57 if { not c56 }
c58 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c59 if { input["purpose_is_compliance_with_investigation"] == true }
c60 if { input["purpose_is_compliance_with_summons"] == true }
c61 if { input["history_message_responds_to_request_from_recipient"] == true }
c62 if { input["recipient_active_judicial_process"] == true }
c63 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c64 if { c62 }
c64 if { c63 }
c65 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c66 if { c61; c64; c65 }
c67 if { c58 }
c67 if { c59 }
c67 if { c60 }
c67 if { c66 }
c68 if { not c67 }
c69 if { c10; c11; c12; c13; c14; c16; c21; c23; c31; c40; c47; c53; c57; c68 }
c70 if { input["action_id"] == "send-info" }
c71 if { input["sender_active_covered_entity"] == true }
c72 if { input["data_is_phi"] == true }
c73 if { input["purpose_is_judicial_administrative_proceeding"] == true }
c74 if { input["history_lawful_process_received_from_recipient"] == true }
c75 if { input["history_assurances_164_512e1iii_received_from_recipient"] == true }
c76 if { input["history_assurances_164_512e1iv_received_from_recipient"] == true }
c77 if { c75 }
c77 if { c76 }
c78 if { c70; c71; c72; c73; c74; c77 }
c79 if { not c78 }
c80 if { c69; c79 }
rule_1 if { c80 }
