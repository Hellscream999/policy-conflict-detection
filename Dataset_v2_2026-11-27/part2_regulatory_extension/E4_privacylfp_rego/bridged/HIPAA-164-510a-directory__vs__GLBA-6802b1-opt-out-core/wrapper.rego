package thesis

valid if {
    is_object(input)
    count(input) == 20
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_directory_information"])
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_religious_affiliation"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_boolean(input["history_directory_request_by_name_from_recipient"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["history_opportunity_to_object_164_510a_given_no_objection_since"])
    is_boolean(input["history_opportunity_to_object_164_510a_given_once_practicable"])
    is_boolean(input["oracle_believes_in_best_interest_164_510a3ib"])
    is_boolean(input["oracle_consistent_with_prior_preference"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_directory"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_clergy"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    is_boolean(input["subject_holds_emergency_treatment"])
    is_boolean(input["subject_holds_incapacitated"])
    c22
}

matched contains "HIPAA-164-510a-directory" if { valid; rule_0 }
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
