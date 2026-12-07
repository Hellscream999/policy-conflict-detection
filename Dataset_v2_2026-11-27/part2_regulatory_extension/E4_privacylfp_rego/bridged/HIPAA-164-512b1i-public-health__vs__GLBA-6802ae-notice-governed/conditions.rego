package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_public_health_authority"] == true }
c3 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c4 if { c2; c3 }
c5 if { input["recipient_active_foreign_government_agency"] == true }
c6 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c7 if { c5; c6 }
c8 if { c4 }
c8 if { c7 }
c9 if { input["data_is_phi"] == true }
c10 if { input["purpose_is_disease_prevention_or_control"] == true }
c11 if { input["purpose_is_public_health_surveillance"] == true }
c12 if { input["purpose_is_public_health_investigation"] == true }
c13 if { input["purpose_is_public_health_intervention"] == true }
c14 if { c10 }
c14 if { c11 }
c14 if { c12 }
c14 if { c13 }
c15 if { c0; c1; c8; c9; c14 }
c16 if { not c15 }
c17 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c18 if { c16 }
c18 if { c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_covered_entity"] == true }
c21 if { input["recipient_active_public_health_authority"] == true }
c22 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c23 if { c21; c22 }
c24 if { input["recipient_active_foreign_government_agency"] == true }
c25 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c26 if { c24; c25 }
c27 if { c23 }
c27 if { c26 }
c28 if { input["data_is_phi"] == true }
c29 if { input["purpose_is_disease_prevention_or_control"] == true }
c30 if { input["purpose_is_public_health_surveillance"] == true }
c31 if { input["purpose_is_public_health_investigation"] == true }
c32 if { input["purpose_is_public_health_intervention"] == true }
c33 if { c29 }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { c19; c20; c27; c28; c33 }
rule_0 if { c34 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_financial_institution"] == true }
c37 if { input["recipient_active_affiliate_of_sender"] == false }
c38 if { input["subject_holds_consumer_of_sender"] == true }
c39 if { input["data_is_npi"] == true }
c40 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c41 if { not c40 }
c42 if { input["purpose_is_process_consumer_authorized_service"] == true }
c43 if { input["purpose_is_maintain_consumer_account"] == true }
c44 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["history_consumer_consent_for_disclosure_received"] == true }
c48 if { not c47 }
c49 if { input["purpose_is_protect_records_security"] == true }
c50 if { input["purpose_is_fraud_prevention"] == true }
c51 if { input["purpose_is_required_risk_control"] == true }
c52 if { input["purpose_is_resolve_customer_dispute"] == true }
c53 if { input["recipient_active_beneficial_interest_holder"] == true }
c54 if { input["recipient_active_financial_representative_of_subject"] == true }
c55 if { c49 }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c58 if { input["recipient_active_guaranty_agency"] == true }
c59 if { input["recipient_active_rating_agency_of_sender"] == true }
c60 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c61 if { input["recipient_active_attorney_of_sender"] == true }
c62 if { input["recipient_active_accountant_of_sender"] == true }
c63 if { input["recipient_active_auditor_of_sender"] == true }
c64 if { c57 }
c64 if { c58 }
c64 if { c59 }
c64 if { c60 }
c64 if { c61 }
c64 if { c62 }
c64 if { c63 }
c65 if { not c64 }
c66 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c67 if { input["oracle_in_accordance_with_rfpa"] == true }
c68 if { input["recipient_active_law_enforcement_agency"] == true }
c69 if { input["recipient_active_self_regulatory_org"] == true }
c70 if { input["purpose_is_public_safety_investigation"] == true }
c71 if { c66 }
c71 if { c67 }
c71 if { c68 }
c71 if { c69 }
c71 if { c70 }
c72 if { not c71 }
c73 if { input["recipient_active_consumer_reporting_agency"] == true }
c74 if { input["oracle_in_accordance_with_fcra"] == true }
c75 if { c73; c74 }
c76 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c77 if { c75 }
c77 if { c76 }
c78 if { not c77 }
c79 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c80 if { input["subject_holds_consumer_of_that_unit"] == true }
c81 if { c79; c80 }
c82 if { not c81 }
c83 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c84 if { input["purpose_is_compliance_with_investigation"] == true }
c85 if { input["purpose_is_compliance_with_summons"] == true }
c86 if { input["history_message_responds_to_request_from_recipient"] == true }
c87 if { input["recipient_active_judicial_process"] == true }
c88 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c89 if { c87 }
c89 if { c88 }
c90 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c91 if { c86; c89; c90 }
c92 if { c83 }
c92 if { c84 }
c92 if { c85 }
c92 if { c91 }
c93 if { not c92 }
c94 if { c35; c36; c37; c38; c39; c41; c46; c48; c56; c65; c72; c78; c82; c93 }
rule_1 if { c94 }
