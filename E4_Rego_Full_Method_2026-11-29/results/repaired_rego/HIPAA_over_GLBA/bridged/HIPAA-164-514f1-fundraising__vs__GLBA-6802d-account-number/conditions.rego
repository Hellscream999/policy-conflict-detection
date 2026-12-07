package thesis

c0 if { input["action_id"] == "send-info" }
c1 if { input["sender_active_covered_entity"] == true }
c2 if { input["recipient_active_business_associate_of_sender"] == true }
c3 if { input["recipient_active_related_foundation_of_sender"] == true }
c4 if { c2 }
c4 if { c3 }
c5 if { input["data_is_demographic_info"] == true }
c6 if { input["data_is_healthcare_dates"] == true }
c7 if { c5 }
c7 if { c6 }
c8 if { input["purpose_is_fundraising"] == true }
c9 if { c0; c1; c4; c7; c8 }
c10 if { not c9 }
c11 if { input["oracle_specifically_permitted_or_required_by_law"] == true }
c12 if { c10 }
c12 if { c11 }
c13 if { input["action_id"] == "send-info" }
c14 if { input["sender_active_covered_entity"] == true }
c15 if { input["recipient_active_business_associate_of_sender"] == true }
c16 if { input["recipient_active_related_foundation_of_sender"] == true }
c17 if { c15 }
c17 if { c16 }
c18 if { input["data_is_demographic_info"] == true }
c19 if { input["data_is_healthcare_dates"] == true }
c20 if { c18 }
c20 if { c19 }
c21 if { input["purpose_is_fundraising"] == true }
c22 if { c13; c14; c17; c20; c21 }
rule_0 if { c22 }
c23 if { input["action_id"] == "send-info" }
c24 if { input["sender_active_financial_institution"] == true }
c25 if { input["recipient_active_affiliate_of_sender"] == false }
c26 if { input["subject_holds_consumer_of_sender"] == true }
c27 if { input["data_is_account_number"] == true }
c28 if { input["history_recipient_later_uses_data_for_marketing"] == true }
c29 if { input["recipient_active_consumer_reporting_agency"] == false }
c30 if { c23; c24; c25; c26; c27; c28; c29 }
c31 if { input["action_id"] == "send-info" }
c32 if { input["sender_active_covered_entity"] == true }
c33 if { input["recipient_active_business_associate_of_sender"] == true }
c34 if { input["recipient_active_related_foundation_of_sender"] == true }
c35 if { c33 }
c35 if { c34 }
c36 if { input["data_is_demographic_info"] == true }
c37 if { input["data_is_healthcare_dates"] == true }
c38 if { c36 }
c38 if { c37 }
c39 if { input["purpose_is_fundraising"] == true }
c40 if { c31; c32; c35; c38; c39 }
c41 if { not c40 }
c42 if { c30; c41 }
rule_1 if { c42 }
