package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c5 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c6 if { not c5 }
c7 if { input["oracle_subject_present_or_available"] == true }
c8 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c9 if { c7; c8 }
c10 if { not c9 }
c11 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c12 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c13 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c14 if { c10 }
c14 if { c11 }
c14 if { c12 }
c14 if { c13 }
c15 if { input["oracle_subject_present_or_available"] == true }
c16 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c17 if { c15; c16 }
c18 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c19 if { input["oracle_relevant_to_recipient_involvement"] == true }
c20 if { c18; c19 }
c21 if { c17 }
c21 if { c20 }
c22 if { c14; c21 }
c23 if { c6 }
c23 if { c22 }
c24 if { c0; c1; c2; c3; c4; c23 }
c25 if { not c24 }
c26 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c27 if { c25 }
c27 if { c26 }
c28 if { input["action_id"] == "send-info" }
c29 if { input["sender_active_covered_entity"] == true }
c30 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c31 if { input["data_is_phi"] == true }
c32 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c33 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c34 if { not c33 }
c35 if { input["oracle_subject_present_or_available"] == true }
c36 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c37 if { c35; c36 }
c38 if { not c37 }
c39 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c40 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c41 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c42 if { c38 }
c42 if { c39 }
c42 if { c40 }
c42 if { c41 }
c43 if { input["oracle_subject_present_or_available"] == true }
c44 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c45 if { c43; c44 }
c46 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c47 if { input["oracle_relevant_to_recipient_involvement"] == true }
c48 if { c46; c47 }
c49 if { c45 }
c49 if { c48 }
c50 if { c42; c49 }
c51 if { c34 }
c51 if { c50 }
c52 if { c28; c29; c30; c31; c32; c51 }
rule_0 if { c52 }
c53 if { input["action_id"] == "send-info" }
c54 if { input["sender_active_financial_institution"] == true }
c55 if { input["recipient_active_affiliate_of_sender"] == false }
c56 if { input["subject_holds_consumer_of_sender"] == true }
c57 if { input["data_is_npi"] == true }
c58 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c59 if { input["history_consumer_opted_out_since_notice"] == false }
c60 if { c58; c59 }
c61 if { not c60 }
c62 if { input["sender_active_financial_institution"] == true }
c63 if { input["recipient_active_affiliate_of_sender"] == false }
c64 if { input["subject_holds_consumer_of_sender"] == true }
c65 if { input["data_is_npi"] == true }
c66 if { input["purpose_is_perform_services_for_sender"] == true }
c67 if { input["history_notice_of_potential_disclosure"] == "none" }
c68 if { not c67 }
c69 if { input["oracle_confidentiality_agreement_exists"] == true }
c70 if { c62; c63; c64; c65; c66; c68; c69 }
c71 if { not c70 }
c72 if { input["purpose_is_process_consumer_authorized_service"] == true }
c73 if { input["purpose_is_maintain_consumer_account"] == true }
c74 if { input["purpose_is_securitization_or_secondary_sale"] == true }
c75 if { c72 }
c75 if { c73 }
c75 if { c74 }
c76 if { not c75 }
c77 if { input["history_consumer_consent_for_disclosure_received"] == true }
c78 if { not c77 }
c79 if { input["purpose_is_protect_records_security"] == true }
c80 if { input["purpose_is_fraud_prevention"] == true }
c81 if { input["purpose_is_required_risk_control"] == true }
c82 if { input["purpose_is_resolve_customer_dispute"] == true }
c83 if { input["recipient_active_beneficial_interest_holder"] == true }
c84 if { input["recipient_active_financial_representative_of_subject"] == true }
c85 if { c79 }
c85 if { c80 }
c85 if { c81 }
c85 if { c82 }
c85 if { c83 }
c85 if { c84 }
c86 if { not c85 }
c87 if { input["recipient_active_insurance_rate_advisory_org"] == true }
c88 if { input["recipient_active_guaranty_agency"] == true }
c89 if { input["recipient_active_rating_agency_of_sender"] == true }
c90 if { input["recipient_active_compliance_assessor_of_sender"] == true }
c91 if { input["recipient_active_attorney_of_sender"] == true }
c92 if { input["recipient_active_accountant_of_sender"] == true }
c93 if { input["recipient_active_auditor_of_sender"] == true }
c94 if { c87 }
c94 if { c88 }
c94 if { c89 }
c94 if { c90 }
c94 if { c91 }
c94 if { c92 }
c94 if { c93 }
c95 if { not c94 }
c96 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c97 if { input["oracle_in_accordance_with_rfpa"] == true }
c98 if { input["recipient_active_law_enforcement_agency"] == true }
c99 if { input["recipient_active_self_regulatory_org"] == true }
c100 if { input["purpose_is_public_safety_investigation"] == true }
c101 if { c98 }
c101 if { c99 }
c101 if { c100 }
c102 if { c96; c97; c101 }
c103 if { not c102 }
c104 if { input["recipient_active_consumer_reporting_agency"] == true }
c105 if { input["oracle_in_accordance_with_fcra"] == true }
c106 if { c104; c105 }
c107 if { input["history_data_came_from_consumer_report_by_cra"] == true }
c108 if { c106 }
c108 if { c107 }
c109 if { not c108 }
c110 if { input["purpose_is_sale_merger_transfer_or_exchange_of_unit"] == true }
c111 if { input["subject_holds_consumer_of_that_unit"] == true }
c112 if { c110; c111 }
c113 if { not c112 }
c114 if { input["purpose_is_compliance_with_legal_requirements"] == true }
c115 if { input["purpose_is_compliance_with_investigation"] == true }
c116 if { input["purpose_is_compliance_with_summons"] == true }
c117 if { input["history_message_responds_to_request_from_recipient"] == true }
c118 if { input["recipient_active_judicial_process"] == true }
c119 if { input["recipient_active_government_regulatory_authority_of_sender"] == true }
c120 if { c118 }
c120 if { c119 }
c121 if { input["purpose_is_authorized_by_law_for_recipient"] == true }
c122 if { c117; c120; c121 }
c123 if { c114 }
c123 if { c115 }
c123 if { c116 }
c123 if { c122 }
c124 if { not c123 }
c125 if { c53; c54; c55; c56; c57; c61; c71; c76; c78; c86; c95; c103; c109; c113; c124 }
c126 if { input["action_id"] == "send-info" }
c127 if { input["sender_active_covered_entity"] == true }
c128 if { input["recipient_active_authorized_to_assist_in_disaster_relief"] == true }
c129 if { input["data_is_phi"] == true }
c130 if { input["purpose_is_coordinate_disclosure_under_164_510b1ii"] == true }
c131 if { input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"] == true }
c132 if { not c131 }
c133 if { input["oracle_subject_present_or_available"] == true }
c134 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c135 if { c133; c134 }
c136 if { not c135 }
c137 if { input["history_agreement_164_510b2_received_from_subject"] == true }
c138 if { input["history_opportunity_to_object_164_510b2_given_no_objection_since"] == true }
c139 if { input["oracle_prof_judgment_subject_does_not_object"] == true }
c140 if { c136 }
c140 if { c137 }
c140 if { c138 }
c140 if { c139 }
c141 if { input["oracle_subject_present_or_available"] == true }
c142 if { input["oracle_subject_has_capacity_for_health_decisions"] == true }
c143 if { c141; c142 }
c144 if { input["oracle_prof_judgment_in_best_interest_164_510b3"] == true }
c145 if { input["oracle_relevant_to_recipient_involvement"] == true }
c146 if { c144; c145 }
c147 if { c143 }
c147 if { c146 }
c148 if { c140; c147 }
c149 if { c132 }
c149 if { c148 }
c150 if { c126; c127; c128; c129; c130; c149 }
c151 if { not c150 }
c152 if { c125; c151 }
rule_1 if { c152 }
