package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c6 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c7 if { not c6 }
c8 if { input["oracle_subject_present_or_available"] == true }
c9 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c10 if { c8; c9 }
c11 if { not c10 }
c12 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c13 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c14 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c15 if { c11 }
c15 if { c12 }
c15 if { c13 }
c15 if { c14 }
c16 if { input["oracle_subject_present_or_available"] == true }
c17 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c18 if { c16; c17 }
c19 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c20 if { input["oracle_relevant_to_recipient_involvement"] == true }
c21 if { c19; c20 }
c22 if { c18 }
c22 if { c21 }
c23 if { c15; c22 }
c24 if { c7 }
c24 if { c23 }
c25 if { c1; c2; c3; c4; c5; c24 }
rule_0 if { c25 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_financial_institution"] == true }
c28 if { input["recipient_active_affiliate_of_sender"] == false }
c29 if { input["subject_holds_consumer_of_sender"] == true }
c30 if { input["data_is_npi"] == true }
c31 if { input["history_notice_of_disclosure_given_before_or_after"] == true }
c32 if { not c31 }
c33 if { input["purpose_is_process_consumer_authorized_service"] == true }
c34 if { input["purpose_is_maintain_consumer_account"] == true }
c35 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c36 if { c33 }
c36 if { c34 }
c36 if { c35 }
c37 if { not c36 }
c38 if { input["history_consumer_consent_for_disclosure_received"] == true }
c39 if { not c38 }
c40 if { input["purpose_is_protect_records_security"] == true }
c41 if { input["purpose_is_fraud_prevention"] == true }
c42 if { input["purpose_is_required_risk_control"] == true }
c43 if { input["purpose_is_resolve_customer_dispute"] == true }
c44 if { input["recipient_active_beneficial_interest_holder"] == true }
c45 if { input["recipient_active_financial_representative_of_subject"] == true }
c46 if { c40 }
c46 if { c41 }
c46 if { c42 }
c46 if { c43 }
c46 if { c44 }
c46 if { c45 }
c47 if { not c46 }
c48 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c49 if { input["recipient_active_guaranty_agency"] == true }
c50 if { input["recipient_active_rating_agency_of_sender"] == true }
c51 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c52 if { input["recipient_active_attorney_of_sender"] == true }
c53 if { input["recipient_active_accountant_of_sender"] == true }
c54 if { input["recipient_active_auditor_of_sender"] == true }
c55 if { c48 }
c55 if { c49 }
c55 if { c50 }
c55 if { c51 }
c55 if { c52 }
c55 if { c53 }
c55 if { c54 }
c56 if { not c55 }
c57 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c58 if { input["oracle_in_accordance_with_rfpa"] == true }
c59 if { input["recipient_active_law_enforcement_agency"] == true }
c60 if { input["recipient_active_self_regulatory_org"] == true }
c61 if { input["purpose_is_public_safety_investigation"] == true }
c62 if { c57 }
c62 if { c58 }
c62 if { c59 }
c62 if { c60 }
c62 if { c61 }
c63 if { not c62 }
c64 if { input["recipient_active_consumer_reporting_agency"] == true }
c65 if { input["oracle_in_accordance_with_fcra"] == true }
c66 if { c64; c65 }
c67 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c68 if { c66 }
c68 if { c67 }
c69 if { not c68 }
c70 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c71 if { input["subject_holds_consumer_of_that_unit"] == true }
c72 if { c70; c71 }
c73 if { not c72 }
c74 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c75 if { input["purpose_is_compliance_with_investigation"] == true }
c76 if { input["purpose_is_compliance_with_summons"] == true }
c77 if { input["history_message_responds_to_request_from_recipient"] == true }
c78 if { input["recipient_active_judicial_process"] == true }
c79 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c80 if { c78 }
c80 if { c79 }
c81 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c82 if { c77; c80; c81 }
c83 if { c74 }
c83 if { c75 }
c83 if { c76 }
c83 if { c82 }
c84 if { not c83 }
c85 if { c26; c27; c28; c29; c30; c32; c37; c39; c47; c56; c63; c69; c73; c84 }
c86 if { input["action_id"] == "send-info" }
c87 if { input["sender_active_covered_entity"] == true }
c88 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c89 if { input["data_is_phi"] == true }
c90 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c91 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c92 if { not c91 }
c93 if { input["oracle_subject_present_or_available"] == true }
c94 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c95 if { c93; c94 }
c96 if { not c95 }
c97 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c98 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c99 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c100 if { c96 }
c100 if { c97 }
c100 if { c98 }
c100 if { c99 }
c101 if { input["oracle_subject_present_or_available"] == true }
c102 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c103 if { c101; c102 }
c104 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c105 if { input["oracle_relevant_to_recipient_involvement"] == true }
c106 if { c104; c105 }
c107 if { c103 }
c107 if { c106 }
c108 if { c100; c107 }
c109 if { c92 }
c109 if { c108 }
c110 if { c86; c87; c88; c89; c90; c109 }
c111 if { not c110 }
c112 if { c85; c111 }
rule_1 if { c112 }
