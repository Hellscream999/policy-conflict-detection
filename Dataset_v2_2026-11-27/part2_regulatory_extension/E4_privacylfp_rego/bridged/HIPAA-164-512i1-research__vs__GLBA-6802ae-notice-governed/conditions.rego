package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_researcher"] == true }
c3 if { input["subject_holds_deceased"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_research"] == true }
c6 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c7 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c10 if { input["oracle_recipient_represents_no_information_removed"] == true }
c11 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c12 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c13 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c14 if { c0; c1; c2; c3; c4; c5; c8; c9; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c17 if { c15 }
c17 if { c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_researcher"] == true }
c21 if { input["subject_holds_deceased"] == true }
c22 if { input["data_is_phi"] == true }
c23 if { input["purpose_is_research"] == true }
c24 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c25 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c26 if { c24 }
c26 if { c25 }
c27 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c28 if { input["oracle_recipient_represents_no_information_removed"] == true }
c29 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c30 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c31 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c32 if { c18; c19; c20; c21; c22; c23; c26; c27; c28; c29; c30; c31 }
rule_0 if { c32 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_financial_institution"] == true }
c35 if { input["recipient_active_affiliate_of_sender"] == false }
c36 if { input["subject_holds_consumer_of_sender"] == true }
c37 if { input["data_is_npi"] == true }
c38 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c39 if { not c38 }
c40 if { input["purpose_is_process_consumer_authorized_service"] == true }
c41 if { input["purpose_is_maintain_consumer_account"] == true }
c42 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c43 if { c40 }
c43 if { c41 }
c43 if { c42 }
c44 if { not c43 }
c45 if { input["history_consumer_consent_for_disclosure_received"] == true }
c46 if { not c45 }
c47 if { input["purpose_is_protect_records_security"] == true }
c48 if { input["purpose_is_fraud_prevention"] == true }
c49 if { input["purpose_is_required_risk_control"] == true }
c50 if { input["purpose_is_resolve_customer_dispute"] == true }
c51 if { input["recipient_active_beneficial_interest_holder"] == true }
c52 if { input["recipient_active_financial_representative_of_subject"] == true }
c53 if { c47 }
c53 if { c48 }
c53 if { c49 }
c53 if { c50 }
c53 if { c51 }
c53 if { c52 }
c54 if { not c53 }
c55 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c56 if { input["recipient_active_guaranty_agency"] == true }
c57 if { input["recipient_active_rating_agency_of_sender"] == true }
c58 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c59 if { input["recipient_active_attorney_of_sender"] == true }
c60 if { input["recipient_active_accountant_of_sender"] == true }
c61 if { input["recipient_active_auditor_of_sender"] == true }
c62 if { c55 }
c62 if { c56 }
c62 if { c57 }
c62 if { c58 }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c65 if { input["oracle_in_accordance_with_rfpa"] == true }
c66 if { input["recipient_active_law_enforcement_agency"] == true }
c67 if { input["recipient_active_self_regulatory_org"] == true }
c68 if { input["purpose_is_public_safety_investigation"] == true }
c69 if { c64 }
c69 if { c65 }
c69 if { c66 }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["recipient_active_consumer_reporting_agency"] == true }
c72 if { input["oracle_in_accordance_with_fcra"] == true }
c73 if { c71; c72 }
c74 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c75 if { c73 }
c75 if { c74 }
c76 if { not c75 }
c77 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c78 if { input["subject_holds_consumer_of_that_unit"] == true }
c79 if { c77; c78 }
c80 if { not c79 }
c81 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c82 if { input["purpose_is_compliance_with_investigation"] == true }
c83 if { input["purpose_is_compliance_with_summons"] == true }
c84 if { input["history_message_responds_to_request_from_recipient"] == true }
c85 if { input["recipient_active_judicial_process"] == true }
c86 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c87 if { c85 }
c87 if { c86 }
c88 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c89 if { c84; c87; c88 }
c90 if { c81 }
c90 if { c82 }
c90 if { c83 }
c90 if { c89 }
c91 if { not c90 }
c92 if { c33; c34; c35; c36; c37; c39; c44; c46; c54; c63; c70; c76; c80; c91 }
rule_1 if { c92 }
