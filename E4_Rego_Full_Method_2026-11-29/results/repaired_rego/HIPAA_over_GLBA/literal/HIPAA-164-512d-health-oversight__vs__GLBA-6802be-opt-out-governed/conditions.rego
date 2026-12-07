package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_belongs_health_oversight_agency"] == true }
c4 if { input["recipient_active_authorized_by_law"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_oversight"] == true }
c7 if { input["oracle_overseen_party_is_health_care_system"] == true }
c8 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c9 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c10 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c11 if { c7 }
c11 if { c8 }
c11 if { c9 }
c11 if { c10 }
c12 if { input["oracle_overseen_party_is_subject"] == true }
c13 if { not c12 }
c14 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c15 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c16 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c17 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c18 if { c13 }
c18 if { c14 }
c18 if { c15 }
c18 if { c16 }
c18 if { c17 }
c19 if { c1; c2; c3; c4; c5; c6; c11; c18 }
rule_0 if { c19 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_npi"] == true }
c25 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c26 if { input["history_consumer_opted_out_since_notice"] == false }
c27 if { c25; c26 }
c28 if { not c27 }
c29 if { input["sender_active_financial_institution"] == true }
c30 if { input["recipient_active_affiliate_of_sender"] == false }
c31 if { input["subject_holds_consumer_of_sender"] == true }
c32 if { input["data_is_npi"] == true }
c33 if { input["purpose_is_perform_services_for_sender"] == true }
c34 if { input["history_notice_of_potential_disclosure"] == "none" }
c35 if { not c34 }
c36 if { input["oracle_confidentiality_agreement_exists"] == true }
c37 if { c29; c30; c31; c32; c33; c35; c36 }
c38 if { not c37 }
c39 if { input["purpose_is_process_consumer_authorized_service"] == true }
c40 if { input["purpose_is_maintain_consumer_account"] == true }
c41 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { not c42 }
c44 if { input["history_consumer_consent_for_disclosure_received"] == true }
c45 if { not c44 }
c46 if { input["purpose_is_protect_records_security"] == true }
c47 if { input["purpose_is_fraud_prevention"] == true }
c48 if { input["purpose_is_required_risk_control"] == true }
c49 if { input["purpose_is_resolve_customer_dispute"] == true }
c50 if { input["recipient_active_beneficial_interest_holder"] == true }
c51 if { input["recipient_active_financial_representative_of_subject"] == true }
c52 if { c46 }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c55 if { input["recipient_active_guaranty_agency"] == true }
c56 if { input["recipient_active_rating_agency_of_sender"] == true }
c57 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c58 if { input["recipient_active_attorney_of_sender"] == true }
c59 if { input["recipient_active_accountant_of_sender"] == true }
c60 if { input["recipient_active_auditor_of_sender"] == true }
c61 if { c54 }
c61 if { c55 }
c61 if { c56 }
c61 if { c57 }
c61 if { c58 }
c61 if { c59 }
c61 if { c60 }
c62 if { not c61 }
c63 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c64 if { input["oracle_in_accordance_with_rfpa"] == true }
c65 if { input["recipient_active_law_enforcement_agency"] == true }
c66 if { input["recipient_active_self_regulatory_org"] == true }
c67 if { input["purpose_is_public_safety_investigation"] == true }
c68 if { c63 }
c68 if { c64 }
c68 if { c65 }
c68 if { c66 }
c68 if { c67 }
c69 if { not c68 }
c70 if { input["recipient_active_consumer_reporting_agency"] == true }
c71 if { input["oracle_in_accordance_with_fcra"] == true }
c72 if { c70; c71 }
c73 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { not c74 }
c76 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c77 if { input["subject_holds_consumer_of_that_unit"] == true }
c78 if { c76; c77 }
c79 if { not c78 }
c80 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c81 if { input["purpose_is_compliance_with_investigation"] == true }
c82 if { input["purpose_is_compliance_with_summons"] == true }
c83 if { input["history_message_responds_to_request_from_recipient"] == true }
c84 if { input["recipient_active_judicial_process"] == true }
c85 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c86 if { c84 }
c86 if { c85 }
c87 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c88 if { c83; c86; c87 }
c89 if { c80 }
c89 if { c81 }
c89 if { c82 }
c89 if { c88 }
c90 if { not c89 }
c91 if { c20; c21; c22; c23; c24; c28; c38; c43; c45; c53; c62; c69; c75; c79; c90 }
c92 if { input["action_id"] == "send-info" }
c93 if { input["sender_active_covered_entity"] == true }
c94 if { input["recipient_belongs_health_oversight_agency"] == true }
c95 if { input["recipient_active_authorized_by_law"] == true }
c96 if { input["data_is_phi"] == true }
c97 if { input["purpose_is_oversight"] == true }
c98 if { input["oracle_overseen_party_is_health_care_system"] == true }
c99 if { input["oracle_overseen_party_is_health_benefit_program"] == true }
c100 if { input["oracle_overseen_party_regulated_for_health_compliance"] == true }
c101 if { input["oracle_overseen_party_under_civil_rights_health_law"] == true }
c102 if { c98 }
c102 if { c99 }
c102 if { c100 }
c102 if { c101 }
c103 if { input["oracle_overseen_party_is_subject"] == true }
c104 if { not c103 }
c105 if { input["oracle_oversight_related_to_receipt_of_health_care"] == true }
c106 if { input["oracle_oversight_related_to_public_health_benefits"] == true }
c107 if { input["oracle_oversight_related_to_benefits_depending_on_health"] == true }
c108 if { input["oracle_joint_oversight_with_such_related_oversight"] == true }
c109 if { c104 }
c109 if { c105 }
c109 if { c106 }
c109 if { c107 }
c109 if { c108 }
c110 if { c92; c93; c94; c95; c96; c97; c102; c109 }
c111 if { not c110 }
c112 if { c91; c111 }
rule_1 if { c112 }
