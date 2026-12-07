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
c20 if { input["data_is_account_number"] == true }
c21 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c22 if { input["recipient_active_consumer_reporting_agency"] == false }
c23 if { c16; c17; c18; c19; c20; c21; c22 }
c24 if { input["action_id"] == "send-info" }
c25 if { input["sender_active_covered_entity"] == true }
c26 if { input["recipient_active_researcher"] == true }
c27 if { input["subject_holds_deceased"] == true }
c28 if { input["data_is_phi"] == true }
c29 if { input["purpose_is_research"] == true }
c30 if { input["history_waiver_approval_received_from_irb_of_sender"] == true }
c31 if { input["history_waiver_approval_received_from_privacy_board"] == true }
c32 if { c30 }
c32 if { c31 }
c33 if { input["oracle_recipient_represents_solely_research_preparation"] == true }
c34 if { input["oracle_recipient_represents_no_information_removed"] == true }
c35 if { input["oracle_recipient_represents_information_necessary_for_research"] == true }
c36 if { input["oracle_recipient_represents_solely_decedent_research"] == true }
c37 if { input["oracle_recipient_represents_disclosure_necessary_for_research"] == true }
c38 if { c24; c25; c26; c27; c28; c29; c32; c33; c34; c35; c36; c37 }
c39 if { not c38 }
c40 if { c23; c39 }
rule_1 if { c40 }
