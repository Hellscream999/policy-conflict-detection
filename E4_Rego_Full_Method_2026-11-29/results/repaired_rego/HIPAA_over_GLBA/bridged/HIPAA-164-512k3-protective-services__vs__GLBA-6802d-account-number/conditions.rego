package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_authorized_federal_official"] == true }
c3 if { input["data_is_phi"] == true }
c4 if { input["purpose_is_provision_of_protective_services"] == true }
c5 if { input["oracle_protectee_authorized_under_18usc3056"] == true }
c6 if { input["oracle_protectee_authorized_under_22usc2709a3"] == true }
c7 if { c5 }
c7 if { c6 }
c8 if { c4; c7 }
c9 if { input["purpose_is_conduct_investigations_18usc871_and_879"] == true }
c10 if { c8 }
c10 if { c9 }
c11 if { c0; c1; c2; c3; c10 }
c12 if { not c11 }
c13 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c14 if { c12 }
c14 if { c13 }
c15 if { input["action_id"] == "send-info" }
c16 if { input["sender_active_covered_entity"] == true }
c17 if { input["recipient_active_authorized_federal_official"] == true }
c18 if { input["data_is_phi"] == true }
c19 if { input["purpose_is_provision_of_protective_services"] == true }
c20 if { input["oracle_protectee_authorized_under_18usc3056"] == true }
c21 if { input["oracle_protectee_authorized_under_22usc2709a3"] == true }
c22 if { c20 }
c22 if { c21 }
c23 if { c19; c22 }
c24 if { input["purpose_is_conduct_investigations_18usc871_and_879"] == true }
c25 if { c23 }
c25 if { c24 }
c26 if { c15; c16; c17; c18; c25 }
rule_0 if { c26 }
c27 if { input["action_id"] == "send-info" }
c28 if { input["sender_active_financial_institution"] == true }
c29 if { input["recipient_active_affiliate_of_sender"] == false }
c30 if { input["subject_holds_consumer_of_sender"] == true }
c31 if { input["data_is_account_number"] == true }
c32 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c33 if { input["recipient_active_consumer_reporting_agency"] == false }
c34 if { c27; c28; c29; c30; c31; c32; c33 }
c35 if { input["action_id"] == "send-info" }
c36 if { input["sender_active_covered_entity"] == true }
c37 if { input["recipient_active_authorized_federal_official"] == true }
c38 if { input["data_is_phi"] == true }
c39 if { input["purpose_is_provision_of_protective_services"] == true }
c40 if { input["oracle_protectee_authorized_under_18usc3056"] == true }
c41 if { input["oracle_protectee_authorized_under_22usc2709a3"] == true }
c42 if { c40 }
c42 if { c41 }
c43 if { c39; c42 }
c44 if { input["purpose_is_conduct_investigations_18usc871_and_879"] == true }
c45 if { c43 }
c45 if { c44 }
c46 if { c35; c36; c37; c38; c45 }
c47 if { not c46 }
c48 if { c34; c47 }
rule_1 if { c48 }
