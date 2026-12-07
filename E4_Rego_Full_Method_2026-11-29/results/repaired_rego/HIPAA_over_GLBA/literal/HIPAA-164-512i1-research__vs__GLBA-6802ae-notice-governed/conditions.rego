package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_researcher"] == true }
c4 if { input["subject_holds_deceased"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_research"] == true }
c7 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c8 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c11 if { input["oracle_recipient_represents_no_information_removed"] == true }
c12 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c13 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c14 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c15 if { c1; c2; c3; c4; c5; c6; c9; c10; c11; c12; c13; c14 }
rule_0 if { c15 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_npi"] == true }
c21 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c22 if { not c21 }
c23 if { input["purpose_is_process_consumer_authorized_service"] == true }
c24 if { input["purpose_is_maintain_consumer_account"] == true }
c25 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c26 if { c23 }
c26 if { c24 }
c26 if { c25 }
c27 if { not c26 }
c28 if { input["history_consumer_consent_for_disclosure_received"] == true }
c29 if { not c28 }
c30 if { input["purpose_is_protect_records_security"] == true }
c31 if { input["purpose_is_fraud_prevention"] == true }
c32 if { input["purpose_is_required_risk_control"] == true }
c33 if { input["purpose_is_resolve_customer_dispute"] == true }
c34 if { input["recipient_active_beneficial_interest_holder"] == true }
c35 if { input["recipient_active_financial_representative_of_subject"] == true }
c36 if { c30 }
c36 if { c31 }
c36 if { c32 }
c36 if { c33 }
c36 if { c34 }
c36 if { c35 }
c37 if { not c36 }
c38 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c39 if { input["recipient_active_guaranty_agency"] == true }
c40 if { input["recipient_active_rating_agency_of_sender"] == true }
c41 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c42 if { input["recipient_active_attorney_of_sender"] == true }
c43 if { input["recipient_active_accountant_of_sender"] == true }
c44 if { input["recipient_active_auditor_of_sender"] == true }
c45 if { c38 }
c45 if { c39 }
c45 if { c40 }
c45 if { c41 }
c45 if { c42 }
c45 if { c43 }
c45 if { c44 }
c46 if { not c45 }
c47 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c48 if { input["oracle_in_accordance_with_rfpa"] == true }
c49 if { input["recipient_active_law_enforcement_agency"] == true }
c50 if { input["recipient_active_self_regulatory_org"] == true }
c51 if { input["purpose_is_public_safety_investigation"] == true }
c52 if { c47 }
c52 if { c48 }
c52 if { c49 }
c52 if { c50 }
c52 if { c51 }
c53 if { not c52 }
c54 if { input["recipient_active_consumer_reporting_agency"] == true }
c55 if { input["oracle_in_accordance_with_fcra"] == true }
c56 if { c54; c55 }
c57 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c58 if { c56 }
c58 if { c57 }
c59 if { not c58 }
c60 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c61 if { input["subject_holds_consumer_of_that_unit"] == true }
c62 if { c60; c61 }
c63 if { not c62 }
c64 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c65 if { input["purpose_is_compliance_with_investigation"] == true }
c66 if { input["purpose_is_compliance_with_summons"] == true }
c67 if { input["history_message_responds_to_request_from_recipient"] == true }
c68 if { input["recipient_active_judicial_process"] == true }
c69 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c70 if { c68 }
c70 if { c69 }
c71 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c72 if { c67; c70; c71 }
c73 if { c64 }
c73 if { c65 }
c73 if { c66 }
c73 if { c72 }
c74 if { not c73 }
c75 if { c16; c17; c18; c19; c20; c22; c27; c29; c37; c46; c53; c59; c63; c74 }
c76 if { input["action_id"] == "send-info" }
c77 if { input["sender_active_covered_entity"] == true }
c78 if { input["recipient_active_researcher"] == true }
c79 if { input["subject_holds_deceased"] == true }
c80 if { input["data_is_phi"] == true }
c81 if { input["purpose_is_research"] == true }
c82 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c83 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c84 if { c82 }
c84 if { c83 }
c85 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c86 if { input["oracle_recipient_represents_no_information_removed"] == true }
c87 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c88 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c89 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c90 if { c76; c77; c78; c79; c80; c81; c84; c85; c86; c87; c88; c89 }
c91 if { not c90 }
c92 if { c75; c91 }
rule_1 if { c92 }
