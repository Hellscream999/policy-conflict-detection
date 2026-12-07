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
c31 if { input["data_is_account_number"] == true }
c32 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c33 if { input["recipient_active_consumer_reporting_agency"] == false }
c34 if { c27; c28; c29; c30; c31; c32; c33 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_covered_entity"] == true }
c37 if { input["sender_active_agency_administering_a_public_benefits_program"] == true }
c38 if { input["recipient_active_covered_entity"] == true }
c39 if { input["recipient_active_agency_administering_a_public_benefits_program"] == true }
c40 if { input["data_is_phi"] == true }
c41 if { input["oracle_relates_to_sender_program"] == true }
c42 if { input["oracle_programs_serve_similar_populations"] == true }
c43 if { input["oracle_necessary_for_program_coordination"] == true }
c44 if { input["oracle_necessary_to_improve_program_management"] == true }
c45 if { c43 }
c45 if { c44 }
c46 if { c35; c36; c37; c38; c39; c40; c41; c42; c45 }
c47 if { not c46 }
c48 if { c34; c47 }
rule_1 if { c48 }
