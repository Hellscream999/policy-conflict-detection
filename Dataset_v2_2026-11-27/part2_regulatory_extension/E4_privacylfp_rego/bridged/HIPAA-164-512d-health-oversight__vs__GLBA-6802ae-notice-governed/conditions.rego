package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_belongs_health_oversight_agency"] == true }
c3 if { input["recipient_active_authorized_by_law"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_oversight"] == true }
c6 if { input["oracle_overseen_party_is_health_care_system"] == true }
c7 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c8 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c9 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c10 if { c6 }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { input["oracle_overseen_party_is_subject"] == true }
c12 if { not c11 }
c13 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c14 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c15 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c16 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c17 if { c12 }
c17 if { c13 }
c17 if { c14 }
c17 if { c15 }
c17 if { c16 }
c18 if { c0; c1; c2; c3; c4; c5; c10; c17 }
c19 if { not c18 }
c20 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c21 if { c19 }
c21 if { c20 }
c22 if { input["action_id"] == "send-info" }
c23 if { input["sender_active_covered_entity"] == true }
c24 if { input["recipient_belongs_health_oversight_agency"] == true }
c25 if { input["recipient_active_authorized_by_law"] == true }
c26 if { input["data_is_phi"] == true }
c27 if { input["purpose_is_oversight"] == true }
c28 if { input["oracle_overseen_party_is_health_care_system"] == true }
c29 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c30 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c31 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c32 if { c28 }
c32 if { c29 }
c32 if { c30 }
c32 if { c31 }
c33 if { input["oracle_overseen_party_is_subject"] == true }
c34 if { not c33 }
c35 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c36 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c37 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c38 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c39 if { c34 }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { c22; c23; c24; c25; c26; c27; c32; c39 }
rule_0 if { c40 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_financial_institution"] == true }
c43 if { input["recipient_active_affiliate_of_sender"] == false }
c44 if { input["subject_holds_consumer_of_sender"] == true }
c45 if { input["data_is_npi"] == true }
c46 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c47 if { not c46 }
c48 if { input["purpose_is_process_consumer_authorized_service"] == true }
c49 if { input["purpose_is_maintain_consumer_account"] == true }
c50 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c51 if { c48 }
c51 if { c49 }
c51 if { c50 }
c52 if { not c51 }
c53 if { input["history_consumer_consent_for_disclosure_received"] == true }
c54 if { not c53 }
c55 if { input["purpose_is_protect_records_security"] == true }
c56 if { input["purpose_is_fraud_prevention"] == true }
c57 if { input["purpose_is_required_risk_control"] == true }
c58 if { input["purpose_is_resolve_customer_dispute"] == true }
c59 if { input["recipient_active_beneficial_interest_holder"] == true }
c60 if { input["recipient_active_financial_representative_of_subject"] == true }
c61 if { c55 }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c64 if { input["recipient_active_guaranty_agency"] == true }
c65 if { input["recipient_active_rating_agency_of_sender"] == true }
c66 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c67 if { input["recipient_active_attorney_of_sender"] == true }
c68 if { input["recipient_active_accountant_of_sender"] == true }
c69 if { input["recipient_active_auditor_of_sender"] == true }
c70 if { c63 }
c70 if { c64 }
c70 if { c65 }
c70 if { c66 }
c70 if { c67 }
c70 if { c68 }
c70 if { c69 }
c71 if { not c70 }
c72 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c73 if { input["oracle_in_accordance_with_rfpa"] == true }
c74 if { input["recipient_active_law_enforcement_agency"] == true }
c75 if { input["recipient_active_self_regulatory_org"] == true }
c76 if { input["purpose_is_public_safety_investigation"] == true }
c77 if { c72 }
c77 if { c73 }
c77 if { c74 }
c77 if { c75 }
c77 if { c76 }
c78 if { not c77 }
c79 if { input["recipient_active_consumer_reporting_agency"] == true }
c80 if { input["oracle_in_accordance_with_fcra"] == true }
c81 if { c79; c80 }
c82 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c83 if { c81 }
c83 if { c82 }
c84 if { not c83 }
c85 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c86 if { input["subject_holds_consumer_of_that_unit"] == true }
c87 if { c85; c86 }
c88 if { not c87 }
c89 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c90 if { input["purpose_is_compliance_with_investigation"] == true }
c91 if { input["purpose_is_compliance_with_summons"] == true }
c92 if { input["history_message_responds_to_request_from_recipient"] == true }
c93 if { input["recipient_active_judicial_process"] == true }
c94 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c95 if { c93 }
c95 if { c94 }
c96 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c97 if { c92; c95; c96 }
c98 if { c89 }
c98 if { c90 }
c98 if { c91 }
c98 if { c97 }
c99 if { not c98 }
c100 if { c41; c42; c43; c44; c45; c47; c52; c54; c62; c71; c78; c84; c88; c99 }
rule_1 if { c100 }
