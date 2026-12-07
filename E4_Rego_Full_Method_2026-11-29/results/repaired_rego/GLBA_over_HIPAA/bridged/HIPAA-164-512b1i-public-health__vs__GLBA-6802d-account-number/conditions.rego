package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_public_health_authority"] == true }
c3 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c4 if { c2; c3 }
c5 if { input["recipient_active_foreign_government_agency"] == true }
c6 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c7 if { c5; c6 }
c8 if { c4 }
c8 if { c7 }
c9 if { input["data_is_phi"] == true }
c10 if { input["purpose_is_disease_prevention_or_control"] == true }
c11 if { input["purpose_is_public_health_surveillance"] == true }
c12 if { input["purpose_is_public_health_investigation"] == true }
c13 if { input["purpose_is_public_health_intervention"] == true }
c14 if { c10 }
c14 if { c11 }
c14 if { c12 }
c14 if { c13 }
c15 if { c0; c1; c8; c9; c14 }
c16 if { not c15 }
c17 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c18 if { c16 }
c18 if { c17 }
c19 if { input["action_id"] == "send-info" }
c20 if { input["sender_active_covered_entity"] == true }
c21 if { input["recipient_active_public_health_authority"] == true }
c22 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c23 if { c21; c22 }
c24 if { input["recipient_active_foreign_government_agency"] == true }
c25 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c26 if { c24; c25 }
c27 if { c23 }
c27 if { c26 }
c28 if { input["data_is_phi"] == true }
c29 if { input["purpose_is_disease_prevention_or_control"] == true }
c30 if { input["purpose_is_public_health_surveillance"] == true }
c31 if { input["purpose_is_public_health_investigation"] == true }
c32 if { input["purpose_is_public_health_intervention"] == true }
c33 if { c29 }
c33 if { c30 }
c33 if { c31 }
c33 if { c32 }
c34 if { c19; c20; c27; c28; c33 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_financial_institution"] == true }
c37 if { input["recipient_active_affiliate_of_sender"] == false }
c38 if { input["subject_holds_consumer_of_sender"] == true }
c39 if { input["data_is_account_number"] == true }
c40 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c41 if { input["recipient_active_consumer_reporting_agency"] == false }
c42 if { c35; c36; c37; c38; c39; c40; c41 }
c43 if { not c42 }
c44 if { c34; c43 }
rule_0 if { c44 }
c45 if { input["action_id"] == "send-info" }
c46 if { input["sender_active_financial_institution"] == true }
c47 if { input["recipient_active_affiliate_of_sender"] == false }
c48 if { input["subject_holds_consumer_of_sender"] == true }
c49 if { input["data_is_account_number"] == true }
c50 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c51 if { input["recipient_active_consumer_reporting_agency"] == false }
c52 if { c45; c46; c47; c48; c49; c50; c51 }
rule_1 if { c52 }
