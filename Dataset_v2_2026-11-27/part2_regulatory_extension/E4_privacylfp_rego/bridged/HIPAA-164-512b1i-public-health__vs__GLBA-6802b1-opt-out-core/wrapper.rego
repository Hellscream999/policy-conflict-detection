package thesis

valid if {
    is_object(input)
    count(input) == 18
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["oracle_disclosure_directed_by_authorized_public_health_authority"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_disease_prevention_or_control"])
    is_boolean(input["purpose_is_public_health_intervention"])
    is_boolean(input["purpose_is_public_health_investigation"])
    is_boolean(input["purpose_is_public_health_surveillance"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_authorized_by_law_for_purpose"])
    is_boolean(input["recipient_active_foreign_government_agency"])
    is_boolean(input["recipient_active_public_health_authority"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c18
}

matched contains "HIPAA-164-512b1i-public-health" if { valid; rule_0 }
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
