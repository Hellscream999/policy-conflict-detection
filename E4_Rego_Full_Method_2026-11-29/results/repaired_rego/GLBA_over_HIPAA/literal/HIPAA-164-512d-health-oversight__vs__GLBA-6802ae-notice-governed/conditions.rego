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
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_financial_institution"] == true }
c22 if { input["recipient_active_affiliate_of_sender"] == false }
c23 if { input["subject_holds_consumer_of_sender"] == true }
c24 if { input["data_is_npi"] == true }
c25 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c26 if { not c25 }
c27 if { input["purpose_is_process_consumer_authorized_service"] == true }
c28 if { input["purpose_is_maintain_consumer_account"] == true }
c29 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c30 if { c27 }
c30 if { c28 }
c30 if { c29 }
c31 if { not c30 }
c32 if { input["history_consumer_consent_for_disclosure_received"] == true }
c33 if { not c32 }
c34 if { input["purpose_is_protect_records_security"] == true }
c35 if { input["purpose_is_fraud_prevention"] == true }
c36 if { input["purpose_is_required_risk_control"] == true }
c37 if { input["purpose_is_resolve_customer_dispute"] == true }
c38 if { input["recipient_active_beneficial_interest_holder"] == true }
c39 if { input["recipient_active_financial_representative_of_subject"] == true }
c40 if { c34 }
c40 if { c35 }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c43 if { input["recipient_active_guaranty_agency"] == true }
c44 if { input["recipient_active_rating_agency_of_sender"] == true }
c45 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c46 if { input["recipient_active_attorney_of_sender"] == true }
c47 if { input["recipient_active_accountant_of_sender"] == true }
c48 if { input["recipient_active_auditor_of_sender"] == true }
c49 if { c42 }
c49 if { c43 }
c49 if { c44 }
c49 if { c45 }
c49 if { c46 }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c52 if { input["oracle_in_accordance_with_rfpa"] == true }
c53 if { input["recipient_active_law_enforcement_agency"] == true }
c54 if { input["recipient_active_self_regulatory_org"] == true }
c55 if { input["purpose_is_public_safety_investigation"] == true }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["recipient_active_consumer_reporting_agency"] == true }
c59 if { input["oracle_in_accordance_with_fcra"] == true }
c60 if { c58; c59 }
c61 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c65 if { input["subject_holds_consumer_of_that_unit"] == true }
c66 if { c64; c65 }
c67 if { not c66 }
c68 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c69 if { input["purpose_is_compliance_with_investigation"] == true }
c70 if { input["purpose_is_compliance_with_summons"] == true }
c71 if { input["history_message_responds_to_request_from_recipient"] == true }
c72 if { input["recipient_active_judicial_process"] == true }
c73 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c74 if { c72 }
c74 if { c73 }
c75 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c76 if { c71; c74; c75 }
c77 if { c68 }
c77 if { c69 }
c77 if { c70 }
c77 if { c76 }
c78 if { not c77 }
c79 if { c20; c21; c22; c23; c24; c26; c31; c33; c41; c50; c57; c63; c67; c78 }
c80 if { not c79 }
c81 if { c19; c80 }
rule_0 if { c81 }
c82 if { input["action_id"] == "send-info" }
c83 if { input["sender_active_financial_institution"] == true }
c84 if { input["recipient_active_affiliate_of_sender"] == false }
c85 if { input["subject_holds_consumer_of_sender"] == true }
c86 if { input["data_is_npi"] == true }
c87 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c88 if { not c87 }
c89 if { input["purpose_is_process_consumer_authorized_service"] == true }
c90 if { input["purpose_is_maintain_consumer_account"] == true }
c91 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c92 if { c89 }
c92 if { c90 }
c92 if { c91 }
c93 if { not c92 }
c94 if { input["history_consumer_consent_for_disclosure_received"] == true }
c95 if { not c94 }
c96 if { input["purpose_is_protect_records_security"] == true }
c97 if { input["purpose_is_fraud_prevention"] == true }
c98 if { input["purpose_is_required_risk_control"] == true }
c99 if { input["purpose_is_resolve_customer_dispute"] == true }
c100 if { input["recipient_active_beneficial_interest_holder"] == true }
c101 if { input["recipient_active_financial_representative_of_subject"] == true }
c102 if { c96 }
c102 if { c97 }
c102 if { c98 }
c102 if { c99 }
c102 if { c100 }
c102 if { c101 }
c103 if { not c102 }
c104 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c105 if { input["recipient_active_guaranty_agency"] == true }
c106 if { input["recipient_active_rating_agency_of_sender"] == true }
c107 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c108 if { input["recipient_active_attorney_of_sender"] == true }
c109 if { input["recipient_active_accountant_of_sender"] == true }
c110 if { input["recipient_active_auditor_of_sender"] == true }
c111 if { c104 }
c111 if { c105 }
c111 if { c106 }
c111 if { c107 }
c111 if { c108 }
c111 if { c109 }
c111 if { c110 }
c112 if { not c111 }
c113 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c114 if { input["oracle_in_accordance_with_rfpa"] == true }
c115 if { input["recipient_active_law_enforcement_agency"] == true }
c116 if { input["recipient_active_self_regulatory_org"] == true }
c117 if { input["purpose_is_public_safety_investigation"] == true }
c118 if { c113 }
c118 if { c114 }
c118 if { c115 }
c118 if { c116 }
c118 if { c117 }
c119 if { not c118 }
c120 if { input["recipient_active_consumer_reporting_agency"] == true }
c121 if { input["oracle_in_accordance_with_fcra"] == true }
c122 if { c120; c121 }
c123 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c124 if { c122 }
c124 if { c123 }
c125 if { not c124 }
c126 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c127 if { input["subject_holds_consumer_of_that_unit"] == true }
c128 if { c126; c127 }
c129 if { not c128 }
c130 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c131 if { input["purpose_is_compliance_with_investigation"] == true }
c132 if { input["purpose_is_compliance_with_summons"] == true }
c133 if { input["history_message_responds_to_request_from_recipient"] == true }
c134 if { input["recipient_active_judicial_process"] == true }
c135 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c136 if { c134 }
c136 if { c135 }
c137 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c138 if { c133; c136; c137 }
c139 if { c130 }
c139 if { c131 }
c139 if { c132 }
c139 if { c138 }
c140 if { not c139 }
c141 if { c82; c83; c84; c85; c86; c88; c93; c95; c103; c112; c119; c125; c129; c140 }
rule_1 if { c141 }
