package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_researcher"] == true }
c3 if { input["subject_holds_deceased"] == true }
c4 if { input["data_is_phi"] == true }
c5 if { input["purpose_is_research"] == true }
c6 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c7 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c8 if { c6 }
c8 if { c7 }
c9 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c10 if { input["oracle_recipient_represents_no_information_removed"] == true }
c11 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c12 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c13 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c14 if { c0; c1; c2; c3; c4; c5; c8; c9; c10; c11; c12; c13 }
c15 if { not c14 }
c16 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c17 if { c15 }
c17 if { c16 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_covered_entity"] == true }
c20 if { input["recipient_active_researcher"] == true }
c21 if { input["subject_holds_deceased"] == true }
c22 if { input["data_is_phi"] == true }
c23 if { input["purpose_is_research"] == true }
c24 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c25 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c26 if { c24 }
c26 if { c25 }
c27 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c28 if { input["oracle_recipient_represents_no_information_removed"] == true }
c29 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c30 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c31 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c32 if { c18; c19; c20; c21; c22; c23; c26; c27; c28; c29; c30; c31 }
rule_0 if { c32 }
c33 if { input["action_id"] == "send-info" }
c34 if { input["sender_active_financial_institution"] == true }
c35 if { input["recipient_active_affiliate_of_sender"] == false }
c36 if { input["subject_holds_consumer_of_sender"] == true }
c37 if { input["data_is_npi"] == true }
c38 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c39 if { input["history_consumer_opted_out_since_notice"] == false }
c40 if { c38; c39 }
c41 if { not c40 }
c42 if { c33; c34; c35; c36; c37; c41 }
c43 if { input["action_id"] == "send-info" }
c44 if { input["sender_active_covered_entity"] == true }
c45 if { input["recipient_active_researcher"] == true }
c46 if { input["subject_holds_deceased"] == true }
c47 if { input["data_is_phi"] == true }
c48 if { input["purpose_is_research"] == true }
c49 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c50 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c51 if { c49 }
c51 if { c50 }
c52 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c53 if { input["oracle_recipient_represents_no_information_removed"] == true }
c54 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c55 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c56 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c57 if { c43; c44; c45; c46; c47; c48; c51; c52; c53; c54; c55; c56 }
c58 if { not c57 }
c59 if { c42; c58 }
rule_1 if { c59 }
