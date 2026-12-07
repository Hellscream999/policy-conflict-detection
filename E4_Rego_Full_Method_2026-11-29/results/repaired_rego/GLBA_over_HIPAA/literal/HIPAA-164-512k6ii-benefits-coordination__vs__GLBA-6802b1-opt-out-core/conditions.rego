package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c4 if { input["recipient_active_covered_entity"] == true }
c5 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["oracle_relates_to_sender_program"] == true }
c8 if { input["oracle_programs_serve_similar_populations"] == true }
c9 if { input["oracle_necessary_for_program_coordination"] == true }
c10 if { input["oracle_necessary_to_improve_program_management"] == true }
c11 if { c9 }
c11 if { c10 }
c12 if { c1; c2; c3; c4; c5; c6; c7; c8; c11 }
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
c23 if { not c22 }
c24 if { c12; c23 }
rule_0 if { c24 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_financial_institution"] == true }
c27 if { input["recipient_active_affiliate_of_sender"] == false }
c28 if { input["subject_holds_consumer_of_sender"] == true }
c29 if { input["data_is_npi"] == true }
c30 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c31 if { input["history_consumer_opted_out_since_notice"] == false }
c32 if { c30; c31 }
c33 if { not c32 }
c34 if { c25; c26; c27; c28; c29; c33 }
rule_1 if { c34 }
