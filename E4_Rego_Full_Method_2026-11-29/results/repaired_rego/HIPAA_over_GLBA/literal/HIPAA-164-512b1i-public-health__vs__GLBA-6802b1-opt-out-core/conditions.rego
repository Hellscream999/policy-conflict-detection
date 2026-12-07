package thesis

c0 if { true }
c1 if { input["action_id"] == "send-info" }
c2 if { input["sender_active_covered_entity"] == true }
c3 if { input["recipient_active_public_health_authority"] == true }
c4 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c5 if { c3; c4 }
c6 if { input["recipient_active_foreign_government_agency"] == true }
c7 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c8 if { c6; c7 }
c9 if { c5 }
c9 if { c8 }
c10 if { input["data_is_phi"] == true }
c11 if { input["purpose_is_disease_prevention_or_control"] == true }
c12 if { input["purpose_is_public_health_surveillance"] == true }
c13 if { input["purpose_is_public_health_investigation"] == true }
c14 if { input["purpose_is_public_health_intervention"] == true }
c15 if { c11 }
c15 if { c12 }
c15 if { c13 }
c15 if { c14 }
c16 if { c1; c2; c9; c10; c15 }
rule_0 if { c16 }
c17 if { input["action_id"] == "send-info" }
c18 if { input["sender_active_financial_institution"] == true }
c19 if { input["recipient_active_affiliate_of_sender"] == false }
c20 if { input["subject_holds_consumer_of_sender"] == true }
c21 if { input["data_is_npi"] == true }
c22 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c23 if { input["history_consumer_opted_out_since_notice"] == false }
c24 if { c22; c23 }
c25 if { not c24 }
c26 if { c17; c18; c19; c20; c21; c25 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_covered_entity"] == true }
c29 if { input["recipient_active_public_health_authority"] == true }
c30 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c31 if { c29; c30 }
c32 if { input["recipient_active_foreign_government_agency"] == true }
c33 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c34 if { c32; c33 }
c35 if { c31 }
c35 if { c34 }
c36 if { input["data_is_phi"] == true }
c37 if { input["purpose_is_disease_prevention_or_control"] == true }
c38 if { input["purpose_is_public_health_surveillance"] == true }
c39 if { input["purpose_is_public_health_investigation"] == true }
c40 if { input["purpose_is_public_health_intervention"] == true }
c41 if { c37 }
c41 if { c38 }
c41 if { c39 }
c41 if { c40 }
c42 if { c27; c28; c35; c36; c41 }
c43 if { not c42 }
c44 if { c26; c43 }
rule_1 if { c44 }
