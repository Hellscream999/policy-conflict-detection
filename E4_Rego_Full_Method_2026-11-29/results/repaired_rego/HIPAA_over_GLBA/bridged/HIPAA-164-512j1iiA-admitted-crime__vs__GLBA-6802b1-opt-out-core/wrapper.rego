package thesis

valid if {
    is_object(input)
    count(input) == 26
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_abo_blood_type_and_rh_factor"])
    is_boolean(input["data_is_date_and_place_of_birth"])
    is_boolean(input["data_is_date_and_time_of_death"])
    is_boolean(input["data_is_date_and_time_of_treatment"])
    is_boolean(input["data_is_distinguishing_physical_characteristics"])
    is_boolean(input["data_is_from_subject_admission_statement"])
    is_boolean(input["data_is_name_and_address"])
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["data_is_social_security_number"])
    is_boolean(input["data_is_type_of_injury"])
    is_boolean(input["history_admission_of_crime_received_from_subject"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_boolean(input["history_learned_through_request_for_propensity_treatment"])
    is_boolean(input["history_learned_while_treating_propensity_for_crime"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["oracle_believes_crime_caused_serious_harm"])
    is_boolean(input["oracle_consistent_with_applicable_law"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_identify_or_apprehend_subject"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_law_enforcement_official"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c25
}

matched contains "HIPAA-164-512j1iiA-admitted-crime" if { valid; rule_0 }
matched contains "GLBA-6802b1-opt-out-core" if { valid; rule_1 }
permit if { valid; rule_0 }
default permit := false
deny if { valid; rule_1 }
default deny := false

decision := "InvalidRequest" if { not valid }
decision := "Conflict" if { valid; permit; deny }
decision := "Permit" if { valid; permit; not deny }
decision := "Deny" if { valid; deny; not permit }
decision := "NotApplicable" if { valid; not permit; not deny }
allow := decision == "Permit"
result := {"decision": decision, "matched": sort(matched), "allow": allow}
