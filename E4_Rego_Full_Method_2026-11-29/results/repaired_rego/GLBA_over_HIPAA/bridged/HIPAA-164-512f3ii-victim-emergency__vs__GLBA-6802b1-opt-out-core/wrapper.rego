package thesis

valid if {
    is_object(input)
    count(input) == 20
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["history_request_received_from_recipient"])
    is_boolean(input["oracle_believes_in_best_interest_of_subject"])
    is_boolean(input["oracle_recipient_represents_activity_hurt_by_waiting"])
    is_boolean(input["oracle_recipient_represents_needed_to_determine_crime"])
    is_boolean(input["oracle_recipient_represents_not_used_against_victim"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_law_enforcement"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_law_enforcement_official"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    is_boolean(input["subject_holds_emergency_circumstance"])
    is_boolean(input["subject_holds_suspected_victim_of_crime"])
    is_boolean(input["subject_holds_victim_of_crime"])
    c17
}

matched contains "HIPAA-164-512f3ii-victim-emergency" if { valid; rule_0 }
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
