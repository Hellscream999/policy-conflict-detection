package thesis

valid if {
    is_object(input)
    count(input) == 19
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["oracle_recipient_represents_needed_for_employee_safety"])
    is_boolean(input["oracle_recipient_represents_needed_for_health_care"])
    is_boolean(input["oracle_recipient_represents_needed_for_inmate_safety"])
    is_boolean(input["oracle_recipient_represents_needed_for_premises_law_enforcement"])
    is_boolean(input["oracle_recipient_represents_needed_for_safety_security_order"])
    is_boolean(input["oracle_recipient_represents_needed_for_transport_safety"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_correctional_institution"])
    is_boolean(input["recipient_active_law_enforcement_official"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    is_boolean(input["subject_holds_in_lawful_custody_of_recipient"])
    c16
}

matched contains "HIPAA-164-512k5i-correctional" if { valid; rule_0 }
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
