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
c22 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c23 if { input["history_consumer_opted_out_since_notice"] == false }
c24 if { c22; c23 }
c25 if { not c24 }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["purpose_is_perform_services_for_sender"] == true }
c31 if { input["history_notice_of_potential_disclosure"] == "none" }
c32 if { not c31 }
c33 if { input["oracle_confidentiality_agreement_exists"] == true }
c34 if { c26; c27; c28; c29; c30; c32; c33 }
c35 if { not c34 }
c36 if { input["purpose_is_process_consumer_authorized_service"] == true }
c37 if { input["purpose_is_maintain_consumer_account"] == true }
c38 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { not c39 }
c41 if { input["history_consumer_consent_for_disclosure_received"] == true }
c42 if { not c41 }
c43 if { input["purpose_is_protect_records_security"] == true }
c44 if { input["purpose_is_fraud_prevention"] == true }
c45 if { input["purpose_is_required_risk_control"] == true }
c46 if { input["purpose_is_resolve_customer_dispute"] == true }
c47 if { input["recipient_active_beneficial_interest_holder"] == true }
c48 if { input["recipient_active_financial_representative_of_subject"] == true }
c49 if { c43 }
c49 if { c44 }
c49 if { c45 }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c52 if { input["recipient_active_guaranty_agency"] == true }
c53 if { input["recipient_active_rating_agency_of_sender"] == true }
c54 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c55 if { input["recipient_active_attorney_of_sender"] == true }
c56 if { input["recipient_active_accountant_of_sender"] == true }
c57 if { input["recipient_active_auditor_of_sender"] == true }
c58 if { c51 }
c58 if { c52 }
c58 if { c53 }
c58 if { c54 }
c58 if { c55 }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c61 if { input["oracle_in_accordance_with_rfpa"] == true }
c62 if { input["recipient_active_law_enforcement_agency"] == true }
c63 if { input["recipient_active_self_regulatory_org"] == true }
c64 if { input["purpose_is_public_safety_investigation"] == true }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { c60; c61; c65 }
c67 if { not c66 }
c68 if { input["recipient_active_consumer_reporting_agency"] == true }
c69 if { input["oracle_in_accordance_with_fcra"] == true }
c70 if { c68; c69 }
c71 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c72 if { c70 }
c72 if { c71 }
c73 if { not c72 }
c74 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c75 if { input["subject_holds_consumer_of_that_unit"] == true }
c76 if { c74; c75 }
c77 if { not c76 }
c78 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c79 if { input["purpose_is_compliance_with_investigation"] == true }
c80 if { input["purpose_is_compliance_with_summons"] == true }
c81 if { input["history_message_responds_to_request_from_recipient"] == true }
c82 if { input["recipient_active_judicial_process"] == true }
c83 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c84 if { c82 }
c84 if { c83 }
c85 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c86 if { c81; c84; c85 }
c87 if { c78 }
c87 if { c79 }
c87 if { c80 }
c87 if { c86 }
c88 if { not c87 }
c89 if { c17; c18; c19; c20; c21; c25; c35; c40; c42; c50; c59; c67; c73; c77; c88 }
c90 if { input["action_id"] == "send-info" }
c91 if { input["sender_active_covered_entity"] == true }
c92 if { input["recipient_active_public_health_authority"] == true }
c93 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c94 if { c92; c93 }
c95 if { input["recipient_active_foreign_government_agency"] == true }
c96 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c97 if { c95; c96 }
c98 if { c94 }
c98 if { c97 }
c99 if { input["data_is_phi"] == true }
c100 if { input["purpose_is_disease_prevention_or_control"] == true }
c101 if { input["purpose_is_public_health_surveillance"] == true }
c102 if { input["purpose_is_public_health_investigation"] == true }
c103 if { input["purpose_is_public_health_intervention"] == true }
c104 if { c100 }
c104 if { c101 }
c104 if { c102 }
c104 if { c103 }
c105 if { c90; c91; c98; c99; c104 }
c106 if { not c105 }
c107 if { c89; c106 }
rule_1 if { c107 }
