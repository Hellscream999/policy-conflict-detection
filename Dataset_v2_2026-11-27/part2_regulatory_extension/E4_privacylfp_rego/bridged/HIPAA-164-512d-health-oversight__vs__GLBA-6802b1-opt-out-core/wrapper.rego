package thesis

valid if {
    is_object(input)
    count(input) == 22
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["oracle_joint_oversight_with_such_related_oversight"])
    is_boolean(input["oracle_overseen_party_is_health_benefit_program"])
    is_boolean(input["oracle_overseen_party_is_health_care_system"])
    is_boolean(input["oracle_overseen_party_is_subject"])
    is_boolean(input["oracle_overseen_party_regulated_for_health_compliance"])
    is_boolean(input["oracle_overseen_party_under_civil_rights_health_law"])
    is_boolean(input["oracle_oversight_related_to_benefits_depending_on_health"])
    is_boolean(input["oracle_oversight_related_to_public_health_benefits"])
    is_boolean(input["oracle_oversight_related_to_receipt_of_health_care"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_oversight"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_authorized_by_law"])
    is_boolean(input["recipient_belongs_health_oversight_agency"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c21
}

matched contains "HIPAA-164-512d-health-oversight" if { valid; rule_0 }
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
