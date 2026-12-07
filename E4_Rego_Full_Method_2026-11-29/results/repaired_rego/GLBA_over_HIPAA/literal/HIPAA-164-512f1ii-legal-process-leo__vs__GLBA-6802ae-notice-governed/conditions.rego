package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_law_enforcement"] == true }
c6 if { input["oracle_in_compliance_with_court_order"] == true }
c7 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c8 if { input["oracle_in_compliance_with_administrative_request"] == true }
c9 if { input["oracle_minimum_necessary"] == true }
c10 if { input["oracle_deidentified_information_not_sufficient"] == true }
c11 if { c8; c9; c10 }
c12 if { c6 }
c12 if { c7 }
c12 if { c11 }
c13 if { c1; c2; c3; c4; c5; c12 }
c14 if { input["action_id"] == "send-info" }
c15 if { input["sender_active_financial_institution"] == true }
c16 if { input["recipient_active_affiliate_of_sender"] == false }
c17 if { input["subject_holds_consumer_of_sender"] == true }
c18 if { input["data_is_npi"] == true }
c19 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c20 if { not c19 }
c21 if { input["purpose_is_process_consumer_authorized_service"] == true }
c22 if { input["purpose_is_maintain_consumer_account"] == true }
c23 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c24 if { c21 }
c24 if { c22 }
c24 if { c23 }
c25 if { not c24 }
c26 if { input["history_consumer_consent_for_disclosure_received"] == true }
c27 if { not c26 }
c28 if { input["purpose_is_protect_records_security"] == true }
c29 if { input["purpose_is_fraud_prevention"] == true }
c30 if { input["purpose_is_required_risk_control"] == true }
c31 if { input["purpose_is_resolve_customer_dispute"] == true }
c32 if { input["recipient_active_beneficial_interest_holder"] == true }
c33 if { input["recipient_active_financial_representative_of_subject"] == true }
c34 if { c28 }
c34 if { c29 }
c34 if { c30 }
c34 if { c31 }
c34 if { c32 }
c34 if { c33 }
c35 if { not c34 }
c36 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c37 if { input["recipient_active_guaranty_agency"] == true }
c38 if { input["recipient_active_rating_agency_of_sender"] == true }
c39 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c40 if { input["recipient_active_attorney_of_sender"] == true }
c41 if { input["recipient_active_accountant_of_sender"] == true }
c42 if { input["recipient_active_auditor_of_sender"] == true }
c43 if { c36 }
c43 if { c37 }
c43 if { c38 }
c43 if { c39 }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c46 if { input["oracle_in_accordance_with_rfpa"] == true }
c47 if { input["recipient_active_law_enforcement_agency"] == true }
c48 if { input["recipient_active_self_regulatory_org"] == true }
c49 if { input["purpose_is_public_safety_investigation"] == true }
c50 if { c45 }
c50 if { c46 }
c50 if { c47 }
c50 if { c48 }
c50 if { c49 }
c51 if { not c50 }
c52 if { input["recipient_active_consumer_reporting_agency"] == true }
c53 if { input["oracle_in_accordance_with_fcra"] == true }
c54 if { c52; c53 }
c55 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c59 if { input["subject_holds_consumer_of_that_unit"] == true }
c60 if { c58; c59 }
c61 if { not c60 }
c62 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c63 if { input["purpose_is_compliance_with_investigation"] == true }
c64 if { input["purpose_is_compliance_with_summons"] == true }
c65 if { input["history_message_responds_to_request_from_recipient"] == true }
c66 if { input["recipient_active_judicial_process"] == true }
c67 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c68 if { c66 }
c68 if { c67 }
c69 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c70 if { c65; c68; c69 }
c71 if { c62 }
c71 if { c63 }
c71 if { c64 }
c71 if { c70 }
c72 if { not c71 }
c73 if { c14; c15; c16; c17; c18; c20; c25; c27; c35; c44; c51; c57; c61; c72 }
c74 if { not c73 }
c75 if { c13; c74 }
rule_0 if { c75 }
c76 if { input["action_id"] == "send-info" }
c77 if { input["sender_active_financial_institution"] == true }
c78 if { input["recipient_active_affiliate_of_sender"] == false }
c79 if { input["subject_holds_consumer_of_sender"] == true }
c80 if { input["data_is_npi"] == true }
c81 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c82 if { not c81 }
c83 if { input["purpose_is_process_consumer_authorized_service"] == true }
c84 if { input["purpose_is_maintain_consumer_account"] == true }
c85 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c86 if { c83 }
c86 if { c84 }
c86 if { c85 }
c87 if { not c86 }
c88 if { input["history_consumer_consent_for_disclosure_received"] == true }
c89 if { not c88 }
c90 if { input["purpose_is_protect_records_security"] == true }
c91 if { input["purpose_is_fraud_prevention"] == true }
c92 if { input["purpose_is_required_risk_control"] == true }
c93 if { input["purpose_is_resolve_customer_dispute"] == true }
c94 if { input["recipient_active_beneficial_interest_holder"] == true }
c95 if { input["recipient_active_financial_representative_of_subject"] == true }
c96 if { c90 }
c96 if { c91 }
c96 if { c92 }
c96 if { c93 }
c96 if { c94 }
c96 if { c95 }
c97 if { not c96 }
c98 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c99 if { input["recipient_active_guaranty_agency"] == true }
c100 if { input["recipient_active_rating_agency_of_sender"] == true }
c101 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c102 if { input["recipient_active_attorney_of_sender"] == true }
c103 if { input["recipient_active_accountant_of_sender"] == true }
c104 if { input["recipient_active_auditor_of_sender"] == true }
c105 if { c98 }
c105 if { c99 }
c105 if { c100 }
c105 if { c101 }
c105 if { c102 }
c105 if { c103 }
c105 if { c104 }
c106 if { not c105 }
c107 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c108 if { input["oracle_in_accordance_with_rfpa"] == true }
c109 if { input["recipient_active_law_enforcement_agency"] == true }
c110 if { input["recipient_active_self_regulatory_org"] == true }
c111 if { input["purpose_is_public_safety_investigation"] == true }
c112 if { c107 }
c112 if { c108 }
c112 if { c109 }
c112 if { c110 }
c112 if { c111 }
c113 if { not c112 }
c114 if { input["recipient_active_consumer_reporting_agency"] == true }
c115 if { input["oracle_in_accordance_with_fcra"] == true }
c116 if { c114; c115 }
c117 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c118 if { c116 }
c118 if { c117 }
c119 if { not c118 }
c120 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c121 if { input["subject_holds_consumer_of_that_unit"] == true }
c122 if { c120; c121 }
c123 if { not c122 }
c124 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c125 if { input["purpose_is_compliance_with_investigation"] == true }
c126 if { input["purpose_is_compliance_with_summons"] == true }
c127 if { input["history_message_responds_to_request_from_recipient"] == true }
c128 if { input["recipient_active_judicial_process"] == true }
c129 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c130 if { c128 }
c130 if { c129 }
c131 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c132 if { c127; c130; c131 }
c133 if { c124 }
c133 if { c125 }
c133 if { c126 }
c133 if { c132 }
c134 if { not c133 }
c135 if { c76; c77; c78; c79; c80; c82; c87; c89; c97; c106; c113; c119; c123; c134 }
rule_1 if { c135 }
