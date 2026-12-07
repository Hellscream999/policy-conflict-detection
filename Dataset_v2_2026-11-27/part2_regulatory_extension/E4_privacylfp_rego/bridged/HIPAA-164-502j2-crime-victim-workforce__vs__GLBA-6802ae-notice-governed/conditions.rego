package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c2 if { input["sender_active_victim_of_crime"] == true }
c3 if { input["recipient_active_law_enforcement_official"] == true }
c4 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c5 if { input["data_is_info_164_512f2i"] == true }
c6 if { c0; c1; c2; c3; c4; c5 }
c7 if { not c6 }
c8 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["action_id"] == "send-info" }
c11 if { input["sender_belongs_workforce_member_of_a_covered_entity"] == true }
c12 if { input["sender_active_victim_of_crime"] == true }
c13 if { input["recipient_active_law_enforcement_official"] == true }
c14 if { input["subject_holds_suspected_perpetrator_of_that_crime"] == true }
c15 if { input["data_is_info_164_512f2i"] == true }
c16 if { c10; c11; c12; c13; c14; c15 }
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
rule_1 if { c76 }
