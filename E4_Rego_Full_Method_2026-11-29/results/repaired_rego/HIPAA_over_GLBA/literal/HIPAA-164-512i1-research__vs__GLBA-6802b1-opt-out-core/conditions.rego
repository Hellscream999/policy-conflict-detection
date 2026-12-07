package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_researcher"] == true }
c4 if { input["subject_holds_deceased"] == true }
c5 if { input["data_is_phi"] == true }
c6 if { input["purpose_is_research"] == true }
c7 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c8 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c9 if { c7 }
c9 if { c8 }
c10 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c11 if { input["oracle_recipient_represents_no_information_removed"] == true }
c12 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c13 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c14 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c15 if { c1; c2; c3; c4; c5; c6; c9; c10; c11; c12; c13; c14 }
rule_0 if { c15 }
c16 if { input["action_id"] == "send-info" }
c17 if { input["sender_active_financial_institution"] == true }
c18 if { input["recipient_active_affiliate_of_sender"] == false }
c19 if { input["subject_holds_consumer_of_sender"] == true }
c20 if { input["data_is_npi"] == true }
c21 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c22 if { input["history_consumer_opted_out_since_notice"] == false }
c23 if { c21; c22 }
c24 if { not c23 }
c25 if { c16; c17; c18; c19; c20; c24 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_covered_entity"] == true }
c28 if { input["recipient_active_researcher"] == true }
c29 if { input["subject_holds_deceased"] == true }
c30 if { input["data_is_phi"] == true }
c31 if { input["purpose_is_research"] == true }
c32 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c33 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c34 if { c32 }
c34 if { c33 }
c35 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c36 if { input["oracle_recipient_represents_no_information_removed"] == true }
c37 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c38 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c39 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c40 if { c26; c27; c28; c29; c30; c31; c34; c35; c36; c37; c38; c39 }
c41 if { not c40 }
c42 if { c25; c41 }
rule_1 if { c42 }
