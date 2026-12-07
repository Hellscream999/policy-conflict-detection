package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_component_of_dva"] == true }
c3 if { input["recipient_active_component_of_dva"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_eligibility_determination_for_veterans_benefits"] == true }
c6 if { input["purpose_is_provision_of_veterans_benefits"] == true }
c7 if { c5 }
c7 if { c6 }
c8 if { c0; c1; c2; c3; c4; c7 }
c9 if { not c8 }
c10 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c11 if { c9 }
c11 if { c10 }
c12 if { input["action_id"] == "send-info" }
c13 if { input["sender_active_covered_entity"] == true }
c14 if { input["sender_active_component_of_dva"] == true }
c15 if { input["recipient_active_component_of_dva"] == true }
c16 if { input["data_is_phi"] == true }
c17 if { input["purpose_is_eligibility_determination_for_veterans_benefits"] == true }
c18 if { input["purpose_is_provision_of_veterans_benefits"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { c12; c13; c14; c15; c16; c19 }
rule_0 if { c20 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_financial_institution"] == true }
c23 if { input["recipient_active_affiliate_of_sender"] == false }
c24 if { input["subject_holds_consumer_of_sender"] == true }
c25 if { input["data_is_npi"] == true }
c26 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c27 if { input["history_consumer_opted_out_since_notice"] == false }
c28 if { c26; c27 }
c29 if { not c28 }
c30 if { c21; c22; c23; c24; c25; c29 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["sender_active_component_of_dva"] == true }
c34 if { input["recipient_active_component_of_dva"] == true }
c35 if { input["data_is_phi"] == true }
c36 if { input["purpose_is_eligibility_determination_for_veterans_benefits"] == true }
c37 if { input["purpose_is_provision_of_veterans_benefits"] == true }
c38 if { c36 }
c38 if { c37 }
c39 if { c31; c32; c33; c34; c35; c38 }
c40 if { not c39 }
c41 if { c30; c40 }
rule_1 if { c41 }
