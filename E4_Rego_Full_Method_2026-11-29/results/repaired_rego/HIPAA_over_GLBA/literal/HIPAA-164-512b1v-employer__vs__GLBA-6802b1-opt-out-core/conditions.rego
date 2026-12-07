package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_provider"] == true }
c3 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c4 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c5 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c6 if { c3 }
c6 if { c4 }
c6 if { c5 }
c7 if { input["recipient_active_employer"] == true }
c8 if { input["subject_holds_workforce_member_of_recipient"] == true }
c9 if { input["data_is_workplace_injury_findings"] == true }
c10 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c11 if { c9; c10 }
c12 if { input["data_is_medical_surveillance_findings"] == true }
c13 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c14 if { c12; c13 }
c15 if { c11 }
c15 if { c14 }
c16 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c17 if { c1; c2; c6; c7; c8; c15; c16 }
rule_0 if { c17 }
c18 if { input["action_id"] == "send-info" }
c19 if { input["sender_active_financial_institution"] == true }
c20 if { input["recipient_active_affiliate_of_sender"] == false }
c21 if { input["subject_holds_consumer_of_sender"] == true }
c22 if { input["data_is_npi"] == true }
c23 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c24 if { input["history_consumer_opted_out_since_notice"] == false }
c25 if { c23; c24 }
c26 if { not c25 }
c27 if { c18; c19; c20; c21; c22; c26 }
c28 if { input["action_id"] == "send-info" }
c29 if { input["sender_active_provider"] == true }
c30 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c31 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c32 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { input["recipient_active_employer"] == true }
c35 if { input["subject_holds_workforce_member_of_recipient"] == true }
c36 if { input["data_is_workplace_injury_findings"] == true }
c37 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c38 if { c36; c37 }
c39 if { input["data_is_medical_surveillance_findings"] == true }
c40 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c41 if { c39; c40 }
c42 if { c38 }
c42 if { c41 }
c43 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c44 if { c28; c29; c33; c34; c35; c42; c43 }
c45 if { not c44 }
c46 if { c27; c45 }
rule_1 if { c46 }
