package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c3 if { input["recipient_active_covered_entity"] == true }
c4 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["oracle_relates_to_sender_program"] == true }
c7 if { input["oracle_programs_serve_similar_populations"] == true }
c8 if { input["oracle_necessary_for_program_coordination"] == true }
c9 if { input["oracle_necessary_to_improve_program_management"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { c0; c1; c2; c3; c4; c5; c6; c7; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c18 if { input["recipient_active_covered_entity"] == true }
c19 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c20 if { input["data_is_phi"] == true }
c21 if { input["oracle_relates_to_sender_program"] == true }
c22 if { input["oracle_programs_serve_similar_populations"] == true }
c23 if { input["oracle_necessary_for_program_coordination"] == true }
c24 if { input["oracle_necessary_to_improve_program_management"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { c15; c16; c17; c18; c19; c20; c21; c22; c25 }
rule_0 if { c26 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_npi"] == true }
c32 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c33 if { input["history_consumer_opted_out_since_notice"] == false }
c34 if { c32; c33 }
c35 if { not c34 }
c36 if { c27; c28; c29; c30; c31; c35 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_covered_entity"] == true }
c39 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c40 if { input["recipient_active_covered_entity"] == true }
c41 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c42 if { input["data_is_phi"] == true }
c43 if { input["oracle_relates_to_sender_program"] == true }
c44 if { input["oracle_programs_serve_similar_populations"] == true }
c45 if { input["oracle_necessary_for_program_coordination"] == true }
c46 if { input["oracle_necessary_to_improve_program_management"] == true }
c47 if { c45 }
c47 if { c46 }
c48 if { c37; c38; c39; c40; c41; c42; c43; c44; c47 }
c49 if { not c48 }
c50 if { c36; c49 }
rule_1 if { c50 }
