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
    is_boolean(input["history_waiver_approval_received_from_irb_of_sender"])
    is_boolean(input["history_waiver_approval_received_from_privacy_board"])
    is_boolean(input["oracle_recipient_represents_disclosure_necessary_for_research"])
    is_boolean(input["oracle_recipient_represents_information_necessary_for_research"])
    is_boolean(input["oracle_recipient_represents_no_information_removed"])
    is_boolean(input["oracle_recipient_represents_solely_decedent_research"])
    is_boolean(input["oracle_recipient_represents_solely_research_preparation"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_research"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_researcher"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    is_boolean(input["subject_holds_deceased"])
    c17
}

matched contains "HIPAA-164-512i1-research" if { valid; rule_0 }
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
