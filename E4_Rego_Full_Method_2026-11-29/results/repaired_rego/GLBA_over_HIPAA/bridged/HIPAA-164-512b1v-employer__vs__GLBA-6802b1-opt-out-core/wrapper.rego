package thesis

valid if {
    is_object(input)
    count(input) == 19
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_medical_surveillance_findings"])
    is_boolean(input["data_is_npi"])
    is_boolean(input["data_is_workplace_injury_findings"])
    is_boolean(input["history_consumer_opted_out_since_notice"])
    is_string(input["history_notice_of_potential_disclosure"])
    input["history_notice_of_potential_disclosure"] in {"at-least-c-ago", "none", "__OTHER__"}
    is_boolean(input["history_notice_of_workplace_disclosure_sent_to_subject"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["purpose_is_obligation_to_perform_medical_surveillance"])
    is_boolean(input["purpose_is_obligation_to_record_workplace_injury"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_employer"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["sender_active_provider"])
    is_boolean(input["sender_belongs_provides_injury_evaluation_for_recipient"])
    is_boolean(input["sender_belongs_provides_medical_surveillance_for_recipient"])
    is_boolean(input["sender_belongs_workforce_member_of_recipient"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    is_boolean(input["subject_holds_workforce_member_of_recipient"])
    c19
}

matched contains "HIPAA-164-512b1v-employer" if { valid; rule_0 }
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
