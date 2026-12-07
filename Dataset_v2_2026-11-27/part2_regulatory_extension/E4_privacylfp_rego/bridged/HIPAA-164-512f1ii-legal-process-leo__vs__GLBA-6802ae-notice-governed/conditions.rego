package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_law_enforcement_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_law_enforcement"] == true }
c5 if { input["oracle_in_compliance_with_court_order"] == true }
c6 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c7 if { input["oracle_in_compliance_with_administrative_request"] == true }
c8 if { input["oracle_minimum_necessary"] == true }
c9 if { input["oracle_deidentified_information_not_sufficient"] == true }
c10 if { c7; c8; c9 }
c11 if { c5 }
c11 if { c6 }
c11 if { c10 }
c12 if { c0; c1; c2; c3; c4; c11 }
c13 if { not c12 }
c14 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c15 if { c13 }
c15 if { c14 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_covered_entity"] == true }
c18 if { input["recipient_active_law_enforcement_official"] == true }
c19 if { input["data_is_phi"] == true }
c20 if { input["purpose_is_law_enforcement"] == true }
c21 if { input["oracle_in_compliance_with_court_order"] == true }
c22 if { input["oracle_in_compliance_with_grand_jury_subpoena"] == true }
c23 if { input["oracle_in_compliance_with_administrative_request"] == true }
c24 if { input["oracle_minimum_necessary"] == true }
c25 if { input["oracle_deidentified_information_not_sufficient"] == true }
c26 if { c23; c24; c25 }
c27 if { c21 }
c27 if { c22 }
c27 if { c26 }
c28 if { c16; c17; c18; c19; c20; c27 }
rule_0 if { c28 }
c29 if { input["action_id"] == "send-info" }
c30 if { input["sender_active_financial_institution"] == true }
c31 if { input["recipient_active_affiliate_of_sender"] == false }
c32 if { input["subject_holds_consumer_of_sender"] == true }
c33 if { input["data_is_npi"] == true }
c34 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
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
c65 if { c60 }
c65 if { c61 }
c65 if { c62 }
c65 if { c63 }
c65 if { c64 }
c66 if { not c65 }
c67 if { input["recipient_active_consumer_reporting_agency"] == true }
c68 if { input["oracle_in_accordance_with_fcra"] == true }
c69 if { c67; c68 }
c70 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c71 if { c69 }
c71 if { c70 }
c72 if { not c71 }
c73 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c74 if { input["subject_holds_consumer_of_that_unit"] == true }
c75 if { c73; c74 }
c76 if { not c75 }
c77 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c78 if { input["purpose_is_compliance_with_investigation"] == true }
c79 if { input["purpose_is_compliance_with_summons"] == true }
c80 if { input["history_message_responds_to_request_from_recipient"] == true }
c81 if { input["recipient_active_judicial_process"] == true }
c82 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c83 if { c81 }
c83 if { c82 }
c84 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c85 if { c80; c83; c84 }
c86 if { c77 }
c86 if { c78 }
c86 if { c79 }
c86 if { c85 }
c87 if { not c86 }
c88 if { c29; c30; c31; c32; c33; c35; c40; c42; c50; c59; c66; c72; c76; c87 }
rule_1 if { c88 }
