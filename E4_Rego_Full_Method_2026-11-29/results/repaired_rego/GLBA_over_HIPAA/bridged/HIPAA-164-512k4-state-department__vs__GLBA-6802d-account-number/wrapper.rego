package thesis

valid if {
    is_object(input)
    count(input) == 15
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_account_number"])
    is_boolean(input["data_is_medical_suitability_for_purpose"])
    is_boolean(input["history_recipient_later_uses_data_for_marketing"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_family_accompaniment_fsa_101b5_and_904"])
    is_boolean(input["purpose_is_foreign_service_availability_fsa_101a4_and_504"])
    is_boolean(input["purpose_is_security_clearance_eo_10450_and_12698"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_consumer_reporting_agency"])
    is_boolean(input["recipient_active_dos_official"])
    is_boolean(input["sender_active_component_of_dos"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c12
}

matched contains "HIPAA-164-512k4-state-department" if { valid; rule_0 }
matched contains "GLBA-6802d-account-number" if { valid; rule_1 }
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
