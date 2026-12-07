package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_family_member_of_subject"] == true }
c4 if { input["recipient_active_relative_of_subject"] == true }
c5 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c6 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c7 if { c3 }
c7 if { c4 }
c7 if { c5 }
c7 if { c6 }
c8 if { input["data_is_phi"] == true }
c9 if { input["oracle_relevant_to_recipient_involvement"] == true }
c10 if { c1; c2; c7; c8; c9 }
rule_0 if { c10 }
c11 if { input["action_id"] == "send-info" }
c12 if { input["sender_active_financial_institution"] == true }
c13 if { input["recipient_active_affiliate_of_sender"] == false }
c14 if { input["subject_holds_consumer_of_sender"] == true }
c15 if { input["data_is_npi"] == true }
c16 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c17 if { not c16 }
c18 if { input["purpose_is_process_consumer_authorized_service"] == true }
c19 if { input["purpose_is_maintain_consumer_account"] == true }
c20 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c21 if { c18 }
c21 if { c19 }
c21 if { c20 }
c22 if { not c21 }
c23 if { input["history_consumer_consent_for_disclosure_received"] == true }
c24 if { not c23 }
c25 if { input["purpose_is_protect_records_security"] == true }
c26 if { input["purpose_is_fraud_prevention"] == true }
c27 if { input["purpose_is_required_risk_control"] == true }
c28 if { input["purpose_is_resolve_customer_dispute"] == true }
c29 if { input["recipient_active_beneficial_interest_holder"] == true }
c30 if { input["recipient_active_financial_representative_of_subject"] == true }
c31 if { c25 }
c31 if { c26 }
c31 if { c27 }
c31 if { c28 }
c31 if { c29 }
c31 if { c30 }
c32 if { not c31 }
c33 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c34 if { input["recipient_active_guaranty_agency"] == true }
c35 if { input["recipient_active_rating_agency_of_sender"] == true }
c36 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c37 if { input["recipient_active_attorney_of_sender"] == true }
c38 if { input["recipient_active_accountant_of_sender"] == true }
c39 if { input["recipient_active_auditor_of_sender"] == true }
c40 if { c33 }
c40 if { c34 }
c40 if { c35 }
c40 if { c36 }
c40 if { c37 }
c40 if { c38 }
c40 if { c39 }
c41 if { not c40 }
c42 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c43 if { input["oracle_in_accordance_with_rfpa"] == true }
c44 if { input["recipient_active_law_enforcement_agency"] == true }
c45 if { input["recipient_active_self_regulatory_org"] == true }
c46 if { input["purpose_is_public_safety_investigation"] == true }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["recipient_active_consumer_reporting_agency"] == true }
c50 if { input["oracle_in_accordance_with_fcra"] == true }
c51 if { c49; c50 }
c52 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c56 if { input["subject_holds_consumer_of_that_unit"] == true }
c57 if { c55; c56 }
c58 if { not c57 }
c59 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c60 if { input["purpose_is_compliance_with_investigation"] == true }
c61 if { input["purpose_is_compliance_with_summons"] == true }
c62 if { input["history_message_responds_to_request_from_recipient"] == true }
c63 if { input["recipient_active_judicial_process"] == true }
c64 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c65 if { c63 }
c65 if { c64 }
c66 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c67 if { c62; c65; c66 }
c68 if { c59 }
c68 if { c60 }
c68 if { c61 }
c68 if { c67 }
c69 if { not c68 }
c70 if { c11; c12; c13; c14; c15; c17; c22; c24; c32; c41; c48; c54; c58; c69 }
c71 if { input["action_id"] == "send-info" }
c72 if { input["sender_active_covered_entity"] == true }
c73 if { input["recipient_active_family_member_of_subject"] == true }
c74 if { input["recipient_active_relative_of_subject"] == true }
c75 if { input["recipient_active_close_personal_friend_of_subject"] == true }
c76 if { input["recipient_active_identified_by_subject_164_510b"] == true }
c77 if { c73 }
c77 if { c74 }
c77 if { c75 }
c77 if { c76 }
c78 if { input["data_is_phi"] == true }
c79 if { input["oracle_relevant_to_recipient_involvement"] == true }
c80 if { c71; c72; c77; c78; c79 }
c81 if { not c80 }
c82 if { c70; c81 }
rule_1 if { c82 }
