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
rule_0 if { c12 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_financial_institution"] == true }
c15 if { input["recipient_active_affiliate_of_sender"] == false }
c16 if { input["subject_holds_consumer_of_sender"] == true }
c17 if { input["data_is_account_number"] == true }
c18 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c19 if { input["recipient_active_consumer_reporting_agency"] == false }
c20 if { c13; c14; c15; c16; c17; c18; c19 }
c21 if { input["action_id"] == "send-info" }
c22 if { input["sender_active_covered_entity"] == true }
c23 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c24 if { input["recipient_active_covered_entity"] == true }
c25 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c26 if { input["data_is_phi"] == true }
c27 if { input["oracle_relates_to_sender_program"] == true }
c28 if { input["oracle_programs_serve_similar_populations"] == true }
c29 if { input["oracle_necessary_for_program_coordination"] == true }
c30 if { input["oracle_necessary_to_improve_program_management"] == true }
c31 if { c29 }
c31 if { c30 }
c32 if { c21; c22; c23; c24; c25; c26; c27; c28; c31 }
c33 if { not c32 }
c34 if { c20; c33 }
rule_1 if { c34 }
