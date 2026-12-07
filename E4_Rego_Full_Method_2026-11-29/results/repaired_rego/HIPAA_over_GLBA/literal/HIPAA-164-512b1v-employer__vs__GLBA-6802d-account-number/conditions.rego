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
c22 if { input["data_is_account_number"] == true }
c23 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c24 if { input["recipient_active_consumer_reporting_agency"] == false }
c25 if { c18; c19; c20; c21; c22; c23; c24 }
c26 if { input["action_id"] == "send-info" }
c27 if { input["sender_active_provider"] == true }
c28 if { input["sender_belongs_workforce_member_of_recipient"] == true }
c29 if { input["sender_belongs_provides_medical_surveillance_for_recipient"] == true }
c30 if { input["sender_belongs_provides_injury_evaluation_for_recipient"] == true }
c31 if { c28 }
c31 if { c29 }
c31 if { c30 }
c32 if { input["recipient_active_employer"] == true }
c33 if { input["subject_holds_workforce_member_of_recipient"] == true }
c34 if { input["data_is_workplace_injury_findings"] == true }
c35 if { input["purpose_is_obligation_to_record_workplace_injury"] == true }
c36 if { c34; c35 }
c37 if { input["data_is_medical_surveillance_findings"] == true }
c38 if { input["purpose_is_obligation_to_perform_medical_surveillance"] == true }
c39 if { c37; c38 }
c40 if { c36 }
c40 if { c39 }
c41 if { input["history_notice_of_workplace_disclosure_sent_to_subject"] == true }
c42 if { c26; c27; c31; c32; c33; c40; c41 }
c43 if { not c42 }
c44 if { c25; c43 }
rule_1 if { c44 }
