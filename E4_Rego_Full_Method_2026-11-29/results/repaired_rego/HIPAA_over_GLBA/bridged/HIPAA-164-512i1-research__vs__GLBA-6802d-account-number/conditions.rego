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
c37 if { input["data_is_account_number"] == true }
c38 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c39 if { input["recipient_active_consumer_reporting_agency"] == false }
c40 if { c33; c34; c35; c36; c37; c38; c39 }
c41 if { input["action_id"] == "send-info" }
c42 if { input["sender_active_covered_entity"] == true }
c43 if { input["recipient_active_researcher"] == true }
c44 if { input["subject_holds_deceased"] == true }
c45 if { input["data_is_phi"] == true }
c46 if { input["purpose_is_research"] == true }
c47 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c48 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c49 if { c47 }
c49 if { c48 }
c50 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c51 if { input["oracle_recipient_represents_no_information_removed"] == true }
c52 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c53 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c54 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c55 if { c41; c42; c43; c44; c45; c46; c49; c50; c51; c52; c53; c54 }
c56 if { not c55 }
c57 if { c40; c56 }
rule_1 if { c57 }
