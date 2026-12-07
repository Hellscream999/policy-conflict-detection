package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_responsible_for_fda_regulated_product"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_quality_safety_effectiveness_of_that_product"] == true }
c6 if { c1; c2; c3; c4; c5 }
rule_0 if { c6 }
c7 if { input["action_id"] == "send-info" }
c8 if { input["sender_active_financial_institution"] == true }
c9 if { input["recipient_active_affiliate_of_sender"] == false }
c10 if { input["subject_holds_consumer_of_sender"] == true }
c11 if { input["data_is_npi"] == true }
c12 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c13 if { not c12 }
c14 if { input["purpose_is_process_consumer_authorized_service"] == true }
c15 if { input["purpose_is_maintain_consumer_account"] == true }
c16 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c17 if { c14 }
c17 if { c15 }
c17 if { c16 }
c18 if { not c17 }
c19 if { input["history_consumer_consent_for_disclosure_received"] == true }
c20 if { not c19 }
c21 if { input["purpose_is_protect_records_security"] == true }
c22 if { input["purpose_is_fraud_prevention"] == true }
c23 if { input["purpose_is_required_risk_control"] == true }
c24 if { input["purpose_is_resolve_customer_dispute"] == true }
c25 if { input["recipient_active_beneficial_interest_holder"] == true }
c26 if { input["recipient_active_financial_representative_of_subject"] == true }
c27 if { c21 }
c27 if { c22 }
c27 if { c23 }
c27 if { c24 }
c27 if { c25 }
c27 if { c26 }
c28 if { not c27 }
c29 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c30 if { input["recipient_active_guaranty_agency"] == true }
c31 if { input["recipient_active_rating_agency_of_sender"] == true }
c32 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c33 if { input["recipient_active_attorney_of_sender"] == true }
c34 if { input["recipient_active_accountant_of_sender"] == true }
c35 if { input["recipient_active_auditor_of_sender"] == true }
c36 if { c29 }
c36 if { c30 }
c36 if { c31 }
c36 if { c32 }
c36 if { c33 }
c36 if { c34 }
c36 if { c35 }
c37 if { not c36 }
c38 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c39 if { input["oracle_in_accordance_with_rfpa"] == true }
c40 if { input["recipient_active_law_enforcement_agency"] == true }
c41 if { input["recipient_active_self_regulatory_org"] == true }
c42 if { input["purpose_is_public_safety_investigation"] == true }
c43 if { c38 }
c43 if { c39 }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["recipient_active_consumer_reporting_agency"] == true }
c46 if { input["oracle_in_accordance_with_fcra"] == true }
c47 if { c45; c46 }
c48 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c49 if { c47 }
c49 if { c48 }
c50 if { not c49 }
c51 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c52 if { input["subject_holds_consumer_of_that_unit"] == true }
c53 if { c51; c52 }
c54 if { not c53 }
c55 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c56 if { input["purpose_is_compliance_with_investigation"] == true }
c57 if { input["purpose_is_compliance_with_summons"] == true }
c58 if { input["history_message_responds_to_request_from_recipient"] == true }
c59 if { input["recipient_active_judicial_process"] == true }
c60 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c61 if { c59 }
c61 if { c60 }
c62 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c63 if { c58; c61; c62 }
c64 if { c55 }
c64 if { c56 }
c64 if { c57 }
c64 if { c63 }
c65 if { not c64 }
c66 if { c7; c8; c9; c10; c11; c13; c18; c20; c28; c37; c44; c50; c54; c65 }
c67 if { input["action_id"] == "send-info" }
c68 if { input["sender_active_covered_entity"] == true }
c69 if { input["recipient_active_responsible_for_fda_regulated_product"] == true }
c70 if { input["data_is_phi"] == true }
c71 if { input["purpose_is_quality_safety_effectiveness_of_that_product"] == true }
c72 if { c67; c68; c69; c70; c71 }
c73 if { not c72 }
c74 if { c66; c73 }
rule_1 if { c74 }
