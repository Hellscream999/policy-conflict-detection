package thesis

valid if {
    is_object(input)
    count(input) == 13
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_demographic_info"])
    is_boolean(input["data_is_healthcare_dates"])
    is_boolean(input["data_is_npi"])
    is_boolean(input["history_notice_of_disclosure_given_before_or_after"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_fundraising"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_business_associate_of_sender"])
    is_boolean(input["recipient_active_related_foundation_of_sender"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c12
}

matched contains "HIPAA-164-514f1-fundraising" if { valid; rule_0 }
matched contains "GLBA-6802a-notice-core" if { valid; rule_1 }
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
