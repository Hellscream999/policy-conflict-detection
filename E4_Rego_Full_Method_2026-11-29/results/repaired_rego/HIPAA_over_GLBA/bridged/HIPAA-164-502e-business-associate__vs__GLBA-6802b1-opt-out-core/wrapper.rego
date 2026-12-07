package thesis

valid if {
    is_object(input)
    count(input) == 22
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_business_associate_contract_164_504e_sent"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["history_recipient_collected_eligibility_info"])
    is_boolean(input["oracle_requirements_164_504f_apply_and_met"])
    is_boolean(input["oracle_sender_determines_recipient_eligibility"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_determine_eligibility_enrollment"])
    is_boolean(input["purpose_is_treatment"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_business_associate_of_sender"])
    is_boolean(input["recipient_active_government_health_plan"])
    is_boolean(input["recipient_active_provider_of_subject"])
    is_boolean(input["recipient_active_sponsor_of_that_group_health_plan"])
    is_boolean(input["sender_active_agency"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["sender_active_group_health_plan_or_its_issuer_or_hmo"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c26
}

matched contains "HIPAA-164-502e-business-associate" if { valid; rule_0 }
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
