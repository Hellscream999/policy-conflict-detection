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
c21 if { input["data_is_account_number"] == true }
c22 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c23 if { input["recipient_active_consumer_reporting_agency"] == false }
c24 if { c17; c18; c19; c20; c21; c22; c23 }
c25 if { input["action_id"] == "send-info" }
c26 if { input["sender_active_covered_entity"] == true }
c27 if { input["recipient_active_public_health_authority"] == true }
c28 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c29 if { c27; c28 }
c30 if { input["recipient_active_foreign_government_agency"] == true }
c31 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c32 if { c30; c31 }
c33 if { c29 }
c33 if { c32 }
c34 if { input["data_is_phi"] == true }
c35 if { input["purpose_is_disease_prevention_or_control"] == true }
c36 if { input["purpose_is_public_health_surveillance"] == true }
c37 if { input["purpose_is_public_health_investigation"] == true }
c38 if { input["purpose_is_public_health_intervention"] == true }
c39 if { c35 }
c39 if { c36 }
c39 if { c37 }
c39 if { c38 }
c40 if { c25; c26; c33; c34; c39 }
c41 if { not c40 }
c42 if { c24; c41 }
rule_1 if { c42 }
