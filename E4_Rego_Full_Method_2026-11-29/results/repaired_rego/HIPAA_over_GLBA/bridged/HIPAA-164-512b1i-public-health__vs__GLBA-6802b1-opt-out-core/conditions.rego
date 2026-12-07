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
rule_0 if { c34 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_financial_institution"] == true }
c37 if { input["recipient_active_affiliate_of_sender"] == false }
c38 if { input["subject_holds_consumer_of_sender"] == true }
c39 if { input["data_is_npi"] == true }
c40 if { input["history_notice_of_potential_disclosure"] == "at-least-c-ago" }
c41 if { input["history_consumer_opted_out_since_notice"] == false }
c42 if { c40; c41 }
c43 if { not c42 }
c44 if { c35; c36; c37; c38; c39; c43 }
c45 if { input["action_id"] == "send-info" }
c46 if { input["sender_active_covered_entity"] == true }
c47 if { input["recipient_active_public_health_authority"] == true }
c48 if { input["recipient_active_authorized_by_law_for_purpose"] == true }
c49 if { c47; c48 }
c50 if { input["recipient_active_foreign_government_agency"] == true }
c51 if { input["oracle_disclosure_directed_by_authorized_public_health_authority"] == true }
c52 if { c50; c51 }
c53 if { c49 }
c53 if { c52 }
c54 if { input["data_is_phi"] == true }
c55 if { input["purpose_is_disease_prevention_or_control"] == true }
c56 if { input["purpose_is_public_health_surveillance"] == true }
c57 if { input["purpose_is_public_health_investigation"] == true }
c58 if { input["purpose_is_public_health_intervention"] == true }
c59 if { c55 }
c59 if { c56 }
c59 if { c57 }
c59 if { c58 }
c60 if { c45; c46; c53; c54; c59 }
c61 if { not c60 }
c62 if { c44; c61 }
rule_1 if { c62 }
