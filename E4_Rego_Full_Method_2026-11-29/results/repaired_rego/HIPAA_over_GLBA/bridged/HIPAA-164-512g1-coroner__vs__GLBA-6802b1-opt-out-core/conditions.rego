package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_coroner"] == true }
c3 if { input["recipient_active_medical_examiner"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["subject_holds_deceased"] == true }
c6 if { input["data_is_phi"] == true }
c7 if { input["purpose_is_identification_of_subject"] == true }
c8 if { input["purpose_is_determining_cause_of_death_of_subject"] == true }
c9 if { input["oracle_authorized_by_law_for_recipient_and_purpose"] == true }
c10 if { c7 }
c10 if { c8 }
c10 if { c9 }
c11 if { c0; c1; c4; c5; c6; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_active_coroner"] == true }
c18 if { input["recipient_active_medical_examiner"] == true }
c19 if { c17 }
c19 if { c18 }
c20 if { input["subject_holds_deceased"] == true }
c21 if { input["data_is_phi"] == true }
c22 if { input["purpose_is_identification_of_subject"] == true }
c23 if { input["purpose_is_determining_cause_of_death_of_subject"] == true }
c24 if { input["oracle_authorized_by_law_for_recipient_and_purpose"] == true }
c25 if { c22 }
c25 if { c23 }
c25 if { c24 }
c26 if { c15; c16; c19; c20; c21; c25 }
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
c39 if { input["recipient_active_coroner"] == true }
c40 if { input["recipient_active_medical_examiner"] == true }
c41 if { c39 }
c41 if { c40 }
c42 if { input["subject_holds_deceased"] == true }
c43 if { input["data_is_phi"] == true }
c44 if { input["purpose_is_identification_of_subject"] == true }
c45 if { input["purpose_is_determining_cause_of_death_of_subject"] == true }
c46 if { input["oracle_authorized_by_law_for_recipient_and_purpose"] == true }
c47 if { c44 }
c47 if { c45 }
c47 if { c46 }
c48 if { c37; c38; c41; c42; c43; c47 }
c49 if { not c48 }
c50 if { c36; c49 }
rule_1 if { c50 }
