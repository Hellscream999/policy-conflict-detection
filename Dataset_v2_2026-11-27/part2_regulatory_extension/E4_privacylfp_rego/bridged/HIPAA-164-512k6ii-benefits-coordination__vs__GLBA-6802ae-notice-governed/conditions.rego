package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_sender_program"] == true }
c7 if { input["oracle_programs_serve_similar_populations"] == true }
c8 if { input["oracle_necessary_for_program_coordination"] == true }
c9 if { input["oracle_necessary_to_improve_program_management"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { c0; c1; c2; c3; c4; c5; c6; c7; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c18 if { input["recipient_active_covered_entity"] == true }
c19 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["oracle_relates_to_sender_program"] == true }
c22 if { input["oracle_programs_serve_similar_populations"] == true }
c23 if { input["oracle_necessary_for_program_coordination"] == true }
c24 if { input["oracle_necessary_to_improve_program_management"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { c15; c16; c17; c18; c19; c20; c21; c22; c25 }
rule_0 if { c26 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c33 if { not c32 }
c34 if { input["purpose_is_process_consumer_authorized_service"] == true }
c35 if { input["purpose_is_maintain_consumer_account"] == true }
c36 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c37 if { c34 }
c37 if { c35 }
c37 if { c36 }
c38 if { not c37 }
c39 if { input["history_consumer_consent_for_disclosure_received"] == true }
c40 if { not c39 }
c41 if { input["purpose_is_protect_records_security"] == true }
c42 if { input["purpose_is_fraud_prevention"] == true }
c43 if { input["purpose_is_required_risk_control"] == true }
c44 if { input["purpose_is_resolve_customer_dispute"] == true }
c45 if { input["recipient_active_beneficial_interest_holder"] == true }
c46 if { input["recipient_active_financial_representative_of_subject"] == true }
c47 if { c41 }
c47 if { c42 }
c47 if { c43 }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { not c47 }
c49 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c50 if { input["recipient_active_guaranty_agency"] == true }
c51 if { input["recipient_active_rating_agency_of_sender"] == true }
c52 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c53 if { input["recipient_active_attorney_of_sender"] == true }
c54 if { input["recipient_active_accountant_of_sender"] == true }
c55 if { input["recipient_active_auditor_of_sender"] == true }
c56 if { c49 }
c56 if { c50 }
c56 if { c51 }
c56 if { c52 }
c56 if { c53 }
c56 if { c54 }
c56 if { c55 }
c57 if { not c56 }
c58 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c59 if { input["oracle_in_accordance_with_rfpa"] == true }
c60 if { input["recipient_active_law_enforcement_agency"] == true }
c61 if { input["recipient_active_self_regulatory_org"] == true }
c62 if { input["purpose_is_public_safety_investigation"] == true }
c63 if { c58 }
c63 if { c59 }
c63 if { c60 }
c63 if { c61 }
c63 if { c62 }
c64 if { not c63 }
c65 if { input["recipient_active_consumer_reporting_agency"] == true }
c66 if { input["oracle_in_accordance_with_fcra"] == true }
c67 if { c65; c66 }
c68 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c69 if { c67 }
c69 if { c68 }
c70 if { not c69 }
c71 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c72 if { input["subject_holds_consumer_of_that_unit"] == true }
c73 if { c71; c72 }
c74 if { not c73 }
c75 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c76 if { input["purpose_is_compliance_with_investigation"] == true }
c77 if { input["purpose_is_compliance_with_summons"] == true }
c78 if { input["history_message_responds_to_request_from_recipient"] == true }
c79 if { input["recipient_active_judicial_process"] == true }
c80 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c81 if { c79 }
c81 if { c80 }
c82 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c83 if { c78; c81; c82 }
c84 if { c75 }
c84 if { c76 }
c84 if { c77 }
c84 if { c83 }
c85 if { not c84 }
c86 if { c27; c28; c29; c30; c31; c33; c38; c40; c48; c57; c64; c70; c74; c85 }
rule_1 if { c86 }
