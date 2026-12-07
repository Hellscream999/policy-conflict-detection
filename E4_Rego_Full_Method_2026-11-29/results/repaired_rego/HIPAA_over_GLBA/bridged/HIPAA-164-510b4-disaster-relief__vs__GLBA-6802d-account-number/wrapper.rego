package thesis

valid if {
    is_object(input)
    count(input) == 20
    is_string(input["action_id"])
    input["action_id"] in {"send-info", "__OTHER__"}
    is_boolean(input["data_is_account_number"])
    is_boolean(input["data_is_phi"])
    is_boolean(input["history_agreement_164_510b2_received_from_subject"])
    is_boolean(input["history_opportunity_to_object_164_510b2_given_no_objection_since"])
    is_boolean(input["history_recipient_later_uses_data_for_marketing"])
    is_boolean(input["oracle_prof_judgment_in_best_interest_164_510b3"])
    is_boolean(input["oracle_prof_judgment_reqs_do_not_interfere_with_emergency"])
    is_boolean(input["oracle_prof_judgment_subject_does_not_object"])
    is_boolean(input["oracle_relevant_to_recipient_involvement"])
    is_boolean(input["oracle_specifically_permitted_or_required_by_law"])
    is_boolean(input["oracle_subject_has_capacity_for_health_decisions"])
    is_boolean(input["oracle_subject_present_or_available"])
    is_boolean(input["purpose_is_coordinate_disclosure_under_164_510b1ii"])
    is_boolean(input["recipient_active_affiliate_of_sender"])
    is_boolean(input["recipient_active_authorized_to_assist_in_disaster_relief"])
    is_boolean(input["recipient_active_consumer_reporting_agency"])
    is_boolean(input["sender_active_covered_entity"])
    is_boolean(input["sender_active_financial_institution"])
    is_boolean(input["subject_holds_consumer_of_sender"])
    c27
}

matched contains "HIPAA-164-510b4-disaster-relief" if { valid; rule_0 }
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
