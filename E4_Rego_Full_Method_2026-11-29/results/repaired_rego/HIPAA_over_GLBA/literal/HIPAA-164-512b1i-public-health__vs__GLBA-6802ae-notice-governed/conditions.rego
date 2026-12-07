package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_public_health_authority"] == true }
c4 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c5 if { c3; c4 }
c6 if { input["recipient_active_foreign_government_agency"] == true }
c7 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c8 if { c6; c7 }
c9 if { c5 }
c9 if { c8 }
c10 if { input["data_is_phi"] == true }
c11 if { input["purpose_is_disease_prevention_or_control"] == true }
c12 if { input["purpose_is_public_health_surveillance"] == true }
c13 if { input["purpose_is_public_health_investigation"] == true }
c14 if { input["purpose_is_public_health_intervention"] == true }
c15 if { c11 }
c15 if { c12 }
c15 if { c13 }
c15 if { c14 }
c16 if { c1; c2; c9; c10; c15 }
rule_0 if { c16 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_financial_institution"] == true }
c19 if { input["recipient_active_affiliate_of_sender"] == false }
c20 if { input["subject_holds_consumer_of_sender"] == true }
c21 if { input["data_is_npi"] == true }
c22 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c23 if { not c22 }
c24 if { input["purpose_is_process_consumer_authorized_service"] == true }
c25 if { input["purpose_is_maintain_consumer_account"] == true }
c26 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c27 if { c24 }
c27 if { c25 }
c27 if { c26 }
c28 if { not c27 }
c29 if { input["history_consumer_consent_for_disclosure_received"] == true }
c30 if { not c29 }
c31 if { input["purpose_is_protect_records_security"] == true }
c32 if { input["purpose_is_fraud_prevention"] == true }
c33 if { input["purpose_is_required_risk_control"] == true }
c34 if { input["purpose_is_resolve_customer_dispute"] == true }
c35 if { input["recipient_active_beneficial_interest_holder"] == true }
c36 if { input["recipient_active_financial_representative_of_subject"] == true }
c37 if { c31 }
c37 if { c32 }
c37 if { c33 }
c37 if { c34 }
c37 if { c35 }
c37 if { c36 }
c38 if { not c37 }
c39 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c40 if { input["recipient_active_guaranty_agency"] == true }
c41 if { input["recipient_active_rating_agency_of_sender"] == true }
c42 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c43 if { input["recipient_active_attorney_of_sender"] == true }
c44 if { input["recipient_active_accountant_of_sender"] == true }
c45 if { input["recipient_active_auditor_of_sender"] == true }
c46 if { c39 }
c46 if { c40 }
c46 if { c41 }
c46 if { c42 }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c49 if { input["oracle_in_accordance_with_rfpa"] == true }
c50 if { input["recipient_active_law_enforcement_agency"] == true }
c51 if { input["recipient_active_self_regulatory_org"] == true }
c52 if { input["purpose_is_public_safety_investigation"] == true }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["recipient_active_consumer_reporting_agency"] == true }
c56 if { input["oracle_in_accordance_with_fcra"] == true }
c57 if { c55; c56 }
c58 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c59 if { c57 }
c59 if { c58 }
c60 if { not c59 }
c61 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c62 if { input["subject_holds_consumer_of_that_unit"] == true }
c63 if { c61; c62 }
c64 if { not c63 }
c65 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c66 if { input["purpose_is_compliance_with_investigation"] == true }
c67 if { input["purpose_is_compliance_with_summons"] == true }
c68 if { input["history_message_responds_to_request_from_recipient"] == true }
c69 if { input["recipient_active_judicial_process"] == true }
c70 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c71 if { c69 }
c71 if { c70 }
c72 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c73 if { c68; c71; c72 }
c74 if { c65 }
c74 if { c66 }
c74 if { c67 }
c74 if { c73 }
c75 if { not c74 }
c76 if { c17; c18; c19; c20; c21; c23; c28; c30; c38; c47; c54; c60; c64; c75 }
c77 if { input["action_id"] == "send-info" }
c78 if { input["sender_active_covered_entity"] == true }
c79 if { input["recipient_active_public_health_authority"] == true }
c80 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c81 if { c79; c80 }
c82 if { input["recipient_active_foreign_government_agency"] == true }
c83 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c84 if { c82; c83 }
c85 if { c81 }
c85 if { c84 }
c86 if { input["data_is_phi"] == true }
c87 if { input["purpose_is_disease_prevention_or_control"] == true }
c88 if { input["purpose_is_public_health_surveillance"] == true }
c89 if { input["purpose_is_public_health_investigation"] == true }
c90 if { input["purpose_is_public_health_intervention"] == true }
c91 if { c87 }
c91 if { c88 }
c91 if { c89 }
c91 if { c90 }
c92 if { c77; c78; c85; c86; c91 }
c93 if { not c92 }
c94 if { c76; c93 }
rule_1 if { c94 }
