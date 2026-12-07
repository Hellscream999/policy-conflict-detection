package thesis

valid if {
    is_object(input)
    count(input) == 28
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["oracle_authorized_by_statute_or_regulation"])
    is_boolean(input["oracle_believes_disclosure_necessary_to_prevent_harm"])
    is_boolean(input["oracle_believes_subject_victim_of_abuse"])
    is_boolean(input["oracle_individual_has_agreed"])
    is_boolean(input["oracle_is_required_by_law"])
    is_boolean(input["oracle_official_assures_not_used_against_subject"])
    is_boolean(input["oracle_official_believes_waiting_hinders_enforcement"])
    is_boolean(input["oracle_required_by_law"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_law_enforcement"])
    is_boolean(input["purpose_is_reports_of_abuse"])
    is_boolean(input["purpose_is_reports_of_child_abuse"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_authorized_by_law_for_purpose"])
    is_boolean(input["recipient_active_government_authority"])
    is_boolean(input["recipient_active_law_enforcement_official"])
    is_boolean(input["recipient_active_public_health_authority"])
    is_boolean(input["recipient_belongs_authorized_by_law_for_purpose"])
    is_boolean(input["recipient_belongs_government_authority"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    is_boolean(input["subject_holds_incapacitated"])
    c37
}

matched contains "HIPAA-164-512f1i-required-by-law-leo" if { valid; rule_0 }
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
