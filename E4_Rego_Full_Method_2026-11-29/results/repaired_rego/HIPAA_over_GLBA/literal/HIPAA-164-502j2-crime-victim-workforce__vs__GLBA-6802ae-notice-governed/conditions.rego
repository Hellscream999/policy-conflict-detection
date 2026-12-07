package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c3 if { input["sender_active_victim_of_crime"] == true }
c4 if { input["recipient_active_law_enforcement_official"] == true }
c5 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c6 if { input["data_is_info_164_512f2i"] == true }
c7 if { c1; c2; c3; c4; c5; c6 }
rule_0 if { c7 }
c8 if { input["action_id"] == "send-info" }
c9 if { input["sender_active_financial_institution"] == true }
c10 if { input["recipient_active_affiliate_of_sender"] == false }
c11 if { input["subject_holds_consumer_of_sender"] == true }
c12 if { input["data_is_npi"] == true }
c13 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c14 if { not c13 }
c15 if { input["purpose_is_process_consumer_authorized_service"] == true }
c16 if { input["purpose_is_maintain_consumer_account"] == true }
c17 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c18 if { c15 }
c18 if { c16 }
c18 if { c17 }
c19 if { not c18 }
c20 if { input["history_consumer_consent_for_disclosure_received"] == true }
c21 if { not c20 }
c22 if { input["purpose_is_protect_records_security"] == true }
c23 if { input["purpose_is_fraud_prevention"] == true }
c24 if { input["purpose_is_required_risk_control"] == true }
c25 if { input["purpose_is_resolve_customer_dispute"] == true }
c26 if { input["recipient_active_beneficial_interest_holder"] == true }
c27 if { input["recipient_active_financial_representative_of_subject"] == true }
c28 if { c22 }
c28 if { c23 }
c28 if { c24 }
c28 if { c25 }
c28 if { c26 }
c28 if { c27 }
c29 if { not c28 }
c30 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c31 if { input["recipient_active_guaranty_agency"] == true }
c32 if { input["recipient_active_rating_agency_of_sender"] == true }
c33 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c34 if { input["recipient_active_attorney_of_sender"] == true }
c35 if { input["recipient_active_accountant_of_sender"] == true }
c36 if { input["recipient_active_auditor_of_sender"] == true }
c37 if { c30 }
c37 if { c31 }
c37 if { c32 }
c37 if { c33 }
c37 if { c34 }
c37 if { c35 }
c37 if { c36 }
c38 if { not c37 }
c39 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c40 if { input["oracle_in_accordance_with_rfpa"] == true }
c41 if { input["recipient_active_law_enforcement_agency"] == true }
c42 if { input["recipient_active_self_regulatory_org"] == true }
c43 if { input["purpose_is_public_safety_investigation"] == true }
c44 if { c39 }
c44 if { c40 }
c44 if { c41 }
c44 if { c42 }
c44 if { c43 }
c45 if { not c44 }
c46 if { input["recipient_active_consumer_reporting_agency"] == true }
c47 if { input["oracle_in_accordance_with_fcra"] == true }
c48 if { c46; c47 }
c49 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c50 if { c48 }
c50 if { c49 }
c51 if { not c50 }
c52 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c53 if { input["subject_holds_consumer_of_that_unit"] == true }
c54 if { c52; c53 }
c55 if { not c54 }
c56 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c57 if { input["purpose_is_compliance_with_investigation"] == true }
c58 if { input["purpose_is_compliance_with_summons"] == true }
c59 if { input["history_message_responds_to_request_from_recipient"] == true }
c60 if { input["recipient_active_judicial_process"] == true }
c61 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c62 if { c60 }
c62 if { c61 }
c63 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c64 if { c59; c62; c63 }
c65 if { c56 }
c65 if { c57 }
c65 if { c58 }
c65 if { c64 }
c66 if { not c65 }
c67 if { c8; c9; c10; c11; c12; c14; c19; c21; c29; c38; c45; c51; c55; c66 }
c68 if { input["action_id"] == "send-info" }
c69 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c70 if { input["sender_active_victim_of_crime"] == true }
c71 if { input["recipient_active_law_enforcement_official"] == true }
c72 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c73 if { input["data_is_info_164_512f2i"] == true }
c74 if { c68; c69; c70; c71; c72; c73 }
c75 if { not c74 }
c76 if { c67; c75 }
rule_1 if { c76 }
