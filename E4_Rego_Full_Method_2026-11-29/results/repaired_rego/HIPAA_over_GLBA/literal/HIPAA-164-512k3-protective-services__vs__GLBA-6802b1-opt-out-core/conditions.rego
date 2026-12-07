package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_authorized_federal_official"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_provision_of_protective_services"] == true }
c6 if { input["oracle_protectee_authorized_under_18usc3056"] == true }
c7 if { input["oracle_protectee_authorized_under_22usc2709a3"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { c5; c8 }
c10 if { input["purpose_is_conduct_investigations_18usc871_and_879"] == true }
c11 if { c9 }
c11 if { c10 }
c12 if { c1; c2; c3; c4; c11 }
rule_0 if { c12 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_npi"] == true }
c18 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c19 if { input["history_consumer_opted_out_since_notice"] == false }
c20 if { c18; c19 }
c21 if { not c20 }
c22 if { c13; c14; c15; c16; c17; c21 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_covered_entity"] == true }
c25 if { input["recipient_active_authorized_federal_official"] == true }
c26 if { input["data_is_phi"] == true }
c27 if { input["purpose_is_provision_of_protective_services"] == true }
c28 if { input["oracle_protectee_authorized_under_18usc3056"] == true }
c29 if { input["oracle_protectee_authorized_under_22usc2709a3"] == true }
c30 if { c28 }
c30 if { c29 }
c31 if { c27; c30 }
c32 if { input["purpose_is_conduct_investigations_18usc871_and_879"] == true }
c33 if { c31 }
c33 if { c32 }
c34 if { c23; c24; c25; c26; c33 }
c35 if { not c34 }
c36 if { c22; c35 }
rule_1 if { c36 }
