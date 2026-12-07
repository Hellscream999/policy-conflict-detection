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
c40 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c41 if { input["history_consumer_opted_out_since_notice"] == false }
c42 if { c40; c41 }
c43 if { not c42 }
c44 if { input["sender_active_financial_institution"] == true }
c45 if { input["recipient_active_affiliate_of_sender"] == false }
c46 if { input["subject_holds_consumer_of_sender"] == true }
c47 if { input["data_is_npi"] == true }
c48 if { input["purpose_is_perform_services_for_sender"] == true }
c49 if { input["history_notice_of_potential_disclosure"] == "none" }
c50 if { not c49 }
c51 if { input["oracle_confidentiality_agreement_exists"] == true }
c52 if { c44; c45; c46; c47; c48; c50; c51 }
c53 if { not c52 }
c54 if { input["purpose_is_process_consumer_authorized_service"] == true }
c55 if { input["purpose_is_maintain_consumer_account"] == true }
c56 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["history_consumer_consent_for_disclosure_received"] == true }
c60 if { not c59 }
c61 if { input["purpose_is_protect_records_security"] == true }
c62 if { input["purpose_is_fraud_prevention"] == true }
c63 if { input["purpose_is_required_risk_control"] == true }
c64 if { input["purpose_is_resolve_customer_dispute"] == true }
c65 if { input["recipient_active_beneficial_interest_holder"] == true }
c66 if { input["recipient_active_financial_representative_of_subject"] == true }
c67 if { c61 }
c67 if { c62 }
c67 if { c63 }
c67 if { c64 }
c67 if { c65 }
c67 if { c66 }
c68 if { not c67 }
c69 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c70 if { input["recipient_active_guaranty_agency"] == true }
c71 if { input["recipient_active_rating_agency_of_sender"] == true }
c72 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c73 if { input["recipient_active_attorney_of_sender"] == true }
c74 if { input["recipient_active_accountant_of_sender"] == true }
c75 if { input["recipient_active_auditor_of_sender"] == true }
c76 if { c69 }
c76 if { c70 }
c76 if { c71 }
c76 if { c72 }
c76 if { c73 }
c76 if { c74 }
c76 if { c75 }
c77 if { not c76 }
c78 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c79 if { input["oracle_in_accordance_with_rfpa"] == true }
c80 if { input["recipient_active_law_enforcement_agency"] == true }
c81 if { input["recipient_active_self_regulatory_org"] == true }
c82 if { input["purpose_is_public_safety_investigation"] == true }
c83 if { c78 }
c83 if { c79 }
c83 if { c80 }
c83 if { c81 }
c83 if { c82 }
c84 if { not c83 }
c85 if { input["recipient_active_consumer_reporting_agency"] == true }
c86 if { input["oracle_in_accordance_with_fcra"] == true }
c87 if { c85; c86 }
c88 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c89 if { c87 }
c89 if { c88 }
c90 if { not c89 }
c91 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c92 if { input["subject_holds_consumer_of_that_unit"] == true }
c93 if { c91; c92 }
c94 if { not c93 }
c95 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c96 if { input["purpose_is_compliance_with_investigation"] == true }
c97 if { input["purpose_is_compliance_with_summons"] == true }
c98 if { input["history_message_responds_to_request_from_recipient"] == true }
c99 if { input["recipient_active_judicial_process"] == true }
c100 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c101 if { c99 }
c101 if { c100 }
c102 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c103 if { c98; c101; c102 }
c104 if { c95 }
c104 if { c96 }
c104 if { c97 }
c104 if { c103 }
c105 if { not c104 }
c106 if { c35; c36; c37; c38; c39; c43; c53; c58; c60; c68; c77; c84; c90; c94; c105 }
rule_1 if { c106 }
