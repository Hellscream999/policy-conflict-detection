package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_provider"] == true }
c2 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c3 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c4 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c5 if { c2 }
c5 if { c3 }
c5 if { c4 }
c6 if { input["recipient_active_employer"] == true }
c7 if { input["subject_holds_workforce_member_of_recipient"] == true }
c8 if { input["data_is_workplace_injury_findings"] == true }
c9 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c10 if { c8; c9 }
c11 if { input["data_is_medical_surveillance_findings"] == true }
c12 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c13 if { c11; c12 }
c14 if { c10 }
c14 if { c13 }
c15 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c16 if { c0; c1; c5; c6; c7; c14; c15 }
c17 if { not c16 }
c18 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { input["action_id"] == "send-info" }
c21 if { input["sender_active_provider"] == true }
c22 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c23 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c24 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { input["recipient_active_employer"] == true }
c27 if { input["subject_holds_workforce_member_of_recipient"] == true }
c28 if { input["data_is_workplace_injury_findings"] == true }
c29 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c30 if { c28; c29 }
c31 if { input["data_is_medical_surveillance_findings"] == true }
c32 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c33 if { c31; c32 }
c34 if { c30 }
c34 if { c33 }
c35 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c36 if { c20; c21; c25; c26; c27; c34; c35 }
c37 if { input["action_id"] == "send-info" }
c38 if { input["sender_active_financial_institution"] == true }
c39 if { input["recipient_active_affiliate_of_sender"] == false }
c40 if { input["subject_holds_consumer_of_sender"] == true }
c41 if { input["data_is_npi"] == true }
c42 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c43 if { input["history_consumer_opted_out_since_notice"] == false }
c44 if { c42; c43 }
c45 if { not c44 }
c46 if { c37; c38; c39; c40; c41; c45 }
c47 if { not c46 }
c48 if { c36; c47 }
rule_0 if { c48 }
c49 if { input["action_id"] == "send-info" }
c50 if { input["sender_active_financial_institution"] == true }
c51 if { input["recipient_active_affiliate_of_sender"] == false }
c52 if { input["subject_holds_consumer_of_sender"] == true }
c53 if { input["data_is_npi"] == true }
c54 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c55 if { input["history_consumer_opted_out_since_notice"] == false }
c56 if { c54; c55 }
c57 if { not c56 }
c58 if { c49; c50; c51; c52; c53; c57 }
rule_1 if { c58 }
