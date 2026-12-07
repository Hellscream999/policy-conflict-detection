package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_provider"] == true }
c2 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c3 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c4 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c5 if { c2 }
c5 if { c3 }
c5 if { c4 }
c6 if { input["recipient_active_employer"] == true }
c7 if { input["subject_holds_workforce_member_of_recipient"] == true }
c8 if { input["data_is_workplace_injury_findings"] == true }
c9 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c10 if { c8; c9 }
c11 if { input["data_is_medical_surveillance_findings"] == true }
c12 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c13 if { c11; c12 }
c14 if { c10 }
c14 if { c13 }
c15 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c16 if { c0; c1; c5; c6; c7; c14; c15 }
c17 if { not c16 }
c18 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_provider"] == true }
c22 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c23 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c24 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { input["recipient_active_employer"] == true }
c27 if { input["subject_holds_workforce_member_of_recipient"] == true }
c28 if { input["data_is_workplace_injury_findings"] == true }
c29 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c30 if { c28; c29 }
c31 if { input["data_is_medical_surveillance_findings"] == true }
c32 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c33 if { c31; c32 }
c34 if { c30 }
c34 if { c33 }
c35 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c36 if { c20; c21; c25; c26; c27; c34; c35 }
rule_0 if { c36 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_financial_institution"] == true }
c39 if { input["recipient_active_affiliate_of_sender"] == false }
c40 if { input["subject_holds_consumer_of_sender"] == true }
c41 if { input["data_is_npi"] == true }
c42 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c43 if { not c42 }
c44 if { input["purpose_is_process_consumer_authorized_service"] == true }
c45 if { input["purpose_is_maintain_consumer_account"] == true }
c46 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["history_consumer_consent_for_disclosure_received"] == true }
c50 if { not c49 }
c51 if { input["purpose_is_protect_records_security"] == true }
c52 if { input["purpose_is_fraud_prevention"] == true }
c53 if { input["purpose_is_required_risk_control"] == true }
c54 if { input["purpose_is_resolve_customer_dispute"] == true }
c55 if { input["recipient_active_beneficial_interest_holder"] == true }
c56 if { input["recipient_active_financial_representative_of_subject"] == true }
c57 if { c51 }
c57 if { c52 }
c57 if { c53 }
c57 if { c54 }
c57 if { c55 }
c57 if { c56 }
c58 if { not c57 }
c59 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c60 if { input["recipient_active_guaranty_agency"] == true }
c61 if { input["recipient_active_rating_agency_of_sender"] == true }
c62 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c63 if { input["recipient_active_attorney_of_sender"] == true }
c64 if { input["recipient_active_accountant_of_sender"] == true }
c65 if { input["recipient_active_auditor_of_sender"] == true }
c66 if { c59 }
c66 if { c60 }
c66 if { c61 }
c66 if { c62 }
c66 if { c63 }
c66 if { c64 }
c66 if { c65 }
c67 if { not c66 }
c68 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c69 if { input["oracle_in_accordance_with_rfpa"] == true }
c70 if { input["recipient_active_law_enforcement_agency"] == true }
c71 if { input["recipient_active_self_regulatory_org"] == true }
c72 if { input["purpose_is_public_safety_investigation"] == true }
c73 if { c68 }
c73 if { c69 }
c73 if { c70 }
c73 if { c71 }
c73 if { c72 }
c74 if { not c73 }
c75 if { input["recipient_active_consumer_reporting_agency"] == true }
c76 if { input["oracle_in_accordance_with_fcra"] == true }
c77 if { c75; c76 }
c78 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c79 if { c77 }
c79 if { c78 }
c80 if { not c79 }
c81 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c82 if { input["subject_holds_consumer_of_that_unit"] == true }
c83 if { c81; c82 }
c84 if { not c83 }
c85 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c86 if { input["purpose_is_compliance_with_investigation"] == true }
c87 if { input["purpose_is_compliance_with_summons"] == true }
c88 if { input["history_message_responds_to_request_from_recipient"] == true }
c89 if { input["recipient_active_judicial_process"] == true }
c90 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c91 if { c89 }
c91 if { c90 }
c92 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c93 if { c88; c91; c92 }
c94 if { c85 }
c94 if { c86 }
c94 if { c87 }
c94 if { c93 }
c95 if { not c94 }
c96 if { c37; c38; c39; c40; c41; c43; c48; c50; c58; c67; c74; c80; c84; c95 }
rule_1 if { c96 }
