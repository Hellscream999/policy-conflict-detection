"""Write family E4 (HIPAA vs GLBA, transcribed from PrivacyLFP) as XACML 3.0.

usage:  python -I make_e4_xacml.py <dataset v2 folder>

writes part2_regulatory_extension/E4_privacylfp/glba_privacylfp.xml and one hipaa_164_*.xml
file per group of HIPAA sections (see HIPAA_FILES below)

The rule table below IS the transcription. Each line cites the PrivacyLFP formula it
encodes. Sources: DeYoung, Garg, Kaynar, Datta, "Logical Specification of the GLBA and
HIPAA Privacy Laws", CMU-CyLab-10-007 (2010), Chapter 3 (GLBA, pp. 17-27) and
Chapter 4 (HIPAA, pp. 28-120); and the WPES 2010 summary paper.

Method (see part2_regulatory_extension/E4_privacylfp/TRANSCRIPTION.md):
- one request = one transmission send(p1, p2, m), m carries datum t about subject q for purpose u;
- each ground predicate becomes one attribute (Boolean, or a small enum where the paper's
  predicates are ordered in time); hierarchies are not modelled;
- a positive norm becomes a Permit rule; a negative norm "phi implies psi" becomes a Deny
  rule "phi and not psi"; a clause with exceptions "core OR e1 OR ... " is denied when
  "not core and not e1 and ...";
- where the report joins a positive norm with local negative norms into a final positive
  norm (for example 164.512(a)(2), 164.512(f)(6)), the final norm is the rule.
"""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

NS = 'urn:oasis:names:tc:xacml:3.0:core:schema:wd-17'
FN = 'urn:oasis:names:tc:xacml:1.0:function:'
XS = 'http://www.w3.org/2001/XMLSchema#'
CAT = {
    'sender': 'urn:oasis:names:tc:xacml:1.0:subject-category:access-subject',
    'recipient': 'urn:oasis:names:tc:xacml:1.0:subject-category:recipient-subject',
    'data': 'urn:oasis:names:tc:xacml:3.0:attribute-category:resource',
    'subject': 'urn:oasis:names:tc:xacml:3.0:attribute-category:resource',
    'purpose': 'urn:oasis:names:tc:xacml:3.0:attribute-category:action',
    'oracle': 'urn:oasis:names:tc:xacml:3.0:attribute-category:environment',
    'history': 'urn:oasis:names:tc:xacml:3.0:attribute-category:environment',
}


# ---------- tiny expression language ----------
def T(a):            # Boolean attribute is true
    return ('bool', a, True)


def F(a):            # Boolean attribute is false
    return ('bool', a, False)


def S(a, v):         # string attribute equals v
    return ('str', a, v)


def AND(*x):
    return ('and',) + x


def OR(*x):
    return ('or',) + x


def NOT(x):
    return ('not', x)


# One helper per attribute kind (PrivacyLFP predicate -> attribute name prefix)
def SA(r): return T('sender-active-' + r)        # activerole(p1, r)
def SB(r): return T('sender-belongs-' + r)       # belongstorole(p1, r)
def RA(r): return T('recipient-active-' + r)     # activerole(p2, r)
def RB(r): return T('recipient-belongs-' + r)    # belongstorole(p2, r)
def QH(r): return T('subject-holds-' + r)        # belongstorole(q, r)
def D(c): return T('data-is-' + c)               # t in_T c
def U(p): return T('purpose-is-' + p)            # u in_U p
def O(x): return T('oracle-' + x)                # predicate left to an outside judgment
def H(x): return T('history-' + x)               # past (or future) event, collapsed to one fact


# ---------- shared pieces ----------
CE = T('sender-active-covered-entity')
PHI = T('data-is-phi')
LEO = RA('law-enforcement-official')
# GLBA trigger shared by 6802(a), (b)(1), (b)(2): institution, non-affiliate recipient, consumer, NPI
GLBA_T = [T('sender-active-financial-institution'), F('recipient-active-affiliate-of-sender'),
          T('subject-holds-consumer-of-sender'), T('data-is-npi')]

E = {  # GLBA 6802(e) general exceptions, CMU-CyLab-10-007 pp. 21-23
    'e1': OR(T('purpose-is-process-consumer-authorized-service'),
             T('purpose-is-maintain-consumer-account'),
             T('purpose-is-securitization-or-secondary-sale')),
    'e2': T('history-consumer-consent-for-disclosure-received'),
    'e3': OR(T('purpose-is-protect-records-security'), T('purpose-is-fraud-prevention'),
             T('purpose-is-required-risk-control'), T('purpose-is-resolve-customer-dispute'),
             T('recipient-active-beneficial-interest-holder'),
             T('recipient-active-financial-representative-of-subject')),
    'e4': OR(T('recipient-active-insurance-rate-advisory-org'), T('recipient-active-guaranty-agency'),
             T('recipient-active-rating-agency-of-sender'), T('recipient-active-compliance-assessor-of-sender'),
             T('recipient-active-attorney-of-sender'), T('recipient-active-accountant-of-sender'),
             T('recipient-active-auditor-of-sender')),
    # e5 exactly as the authors' formula: every part joined by OR
    'e5': OR(T('oracle-specifically-permitted-or-required-by-law'), T('oracle-in-accordance-with-rfpa'),
             T('recipient-active-law-enforcement-agency'), T('recipient-active-self-regulatory-org'),
             T('purpose-is-public-safety-investigation')),
    'e6': OR(AND(T('recipient-active-consumer-reporting-agency'), T('oracle-in-accordance-with-fcra')),
             T('history-data-came-from-consumer-report-by-cra')),
    'e7': AND(T('purpose-is-sale-merger-transfer-or-exchange-of-unit'), T('subject-holds-consumer-of-that-unit')),
    'e8': OR(T('purpose-is-compliance-with-legal-requirements'), T('purpose-is-compliance-with-investigation'),
             T('purpose-is-compliance-with-summons'),
             AND(T('history-message-responds-to-request-from-recipient'),
                 OR(T('recipient-active-judicial-process'),
                    T('recipient-active-government-regulatory-authority-of-sender')),
                 T('purpose-is-authorized-by-law-for-recipient'))),
}
# Alternative reading of 6802(e)(5) (ours, for the reviewer): the statute's "permitted or required
# under other provisions of law AND in accordance with the RFPA" qualifies the whole list.
E5_STRICT = AND(T('oracle-specifically-permitted-or-required-by-law'), T('oracle-in-accordance-with-rfpa'),
                OR(T('recipient-active-law-enforcement-agency'), T('recipient-active-self-regulatory-org'),
                   T('purpose-is-public-safety-investigation')))


def exceptions(strict_e5=False):
    return [E[k] if not (strict_e5 and k == 'e5') else E5_STRICT for k in sorted(E)]


A_OK = T('history-notice-of-disclosure-given-before-or-after')                        # 6802(a) psi
B1_OK = AND(S('history-notice-of-potential-disclosure', 'at-least-c-ago'),            # 6802(b)(1) psi
            F('history-consumer-opted-out-since-notice'))
B2 = AND(*GLBA_T, T('purpose-is-perform-services-for-sender'),                        # 6802(b)(2)
         NOT(S('history-notice-of-potential-disclosure', 'none')),
         T('oracle-confidentiality-agreement-exists'))

# HIPAA pieces used by more than one rule
# phi+164.512b1ii (p. 71-72): reports of child abuse
B1II = AND(CE, OR(RA('public-health-authority'), RA('government-authority')), RB('authorized-by-law-for-purpose'),
           PHI, U('reports-of-child-abuse'))
# phi+164.512c1 (pp. 74-75): reports of abuse, neglect or domestic violence. The public official p3
# of the last branch is folded into the two oracles about that official.
C1 = AND(CE, RB('government-authority'), RA('authorized-by-law-for-purpose'), O('believes-subject-victim-of-abuse'),
         PHI, U('reports-of-abuse'),
         OR(O('is-required-by-law'), O('individual-has-agreed'),
            AND(O('authorized-by-statute-or-regulation'),
                OR(O('believes-disclosure-necessary-to-prevent-harm'),
                   AND(QH('incapacitated'), O('official-assures-not-used-against-subject'),
                       O('official-believes-waiting-hinders-enforcement'))))))
# phi-164.512c2 (p. 75): the individual is (or is promptly) told of the report: a future event -> one fact
C2_NOTICE = H('notice-of-report-to-subject-sent-promptly')
# phi-164.512f6ii (p. 85)
F6II = NOT(O('believes-emergency-from-abuse-neglect-domestic-violence'))
# 164.510(b)(2) and (b)(3) negative norms (pp. 68-69), used inside phi+164.510b4' (p. 70)
AVAILABLE = AND(O('subject-present-or-available'), O('subject-has-capacity-for-health-decisions'))
N510B2 = OR(NOT(AVAILABLE), H('agreement-164-510b2-received-from-subject'),
            H('opportunity-to-object-164-510b2-given-no-objection-since'),
            O('prof-judgment-subject-does-not-object'))
N510B3 = OR(AVAILABLE, AND(O('prof-judgment-in-best-interest-164-510b3'), O('relevant-to-recipient-involvement')))
# the eight data classes listed in 164.512(f)(2)(i) (pp. 82-83), copied by the report into 164.512(j)(3)
F2I_CLASSES = [D('name-and-address'), D('date-and-place-of-birth'), D('social-security-number'),
               D('abo-blood-type-and-rh-factor'), D('type-of-injury'), D('date-and-time-of-treatment'),
               D('date-and-time-of-death'), D('distinguishing-physical-characteristics')]
MILITARY_FR = [O('deemed-necessary-for-military-mission'), O('command-authority-published-in-federal-register'),
               O('purpose-published-in-federal-register')]

# ---------- the transcription table ----------
# (rule id, policy, effect, formula, CMU-CyLab-10-007 page, paraphrase, condition)
RULES = [
    # ----- 164.502 (pp. 28-50) -----
    ('HIPAA-164-502a1i-to-individual', 'HIPAA', 'Permit', 'phi+ 164.502a1i', 30,
     'A covered entity may disclose PHI to the individual or to the individual\'s personal representative.',
     AND(CE, OR(RA('personal-representative-of-subject'), T('recipient-is-subject')), PHI)),
    ('HIPAA-164-502a1iii-incidental', 'HIPAA', 'Permit', 'phi+ 164.502a1iii', 30,
     'A disclosure incident to an otherwise permitted use or disclosure is permitted.',
     O('incident-to-permitted-use-or-disclosure')),
    ('HIPAA-164-502a1iv-authorization', 'HIPAA', 'Permit', 'phi+ 164.502a1iv', 31,
     'A covered entity may disclose PHI under a valid authorization from the individual (164.508).',
     AND(CE, PHI, H('authorization-164-508-obtained'))),
    ('HIPAA-164-502a2ii-secretary', 'HIPAA', 'Permit', 'phi+ 164.502a2ii', 32,
     'A covered entity may disclose PHI to the Secretary for an investigation of its compliance.',
     AND(CE, RA('secretary'), PHI, U('compliance-investigation-of-sender'))),
    ('HIPAA-164-502d1-deidentify', 'HIPAA', 'Permit', 'phi+ 164.502d1', 36,
     'A covered entity may disclose PHI to its business associate to create de-identified information.',
     AND(CE, RA('business-associate-of-sender'), PHI, U('create-deidentified-info'))),
    ('HIPAA-164-502e-business-associate', 'HIPAA', 'Permit', 'phi+ 164.502e = 502e1i and the three 502e1ii exclusions', 37,
     'A covered entity may disclose PHI to a business associate with satisfactory assurances, except in the three cases (A)-(C) where the business-associate rules do not apply.',
     AND(CE, RA('business-associate-of-sender'), PHI, H('business-associate-contract-164-504e-sent'),
         NOT(AND(CE, RA('provider-of-subject'), U('treatment'))),
         NOT(AND(SA('group-health-plan-or-its-issuer-or-hmo'), RA('sponsor-of-that-group-health-plan'),
                 O('requirements-164-504f-apply-and-met'))),
         NOT(AND(SA('agency'), RA('government-health-plan'),
                 OR(O('sender-determines-recipient-eligibility'), F('history-recipient-collected-eligibility-info')),
                 U('determine-eligibility-enrollment'))))),
    ('HIPAA-164-502g3iiA-parent-other-law', 'HIPAA', 'Permit', 'phi+ 164.502g3iiA', 44,
     'A covered entity may disclose a minor\'s PHI to a parent, guardian or person in loco parentis where other law permits it.',
     AND(CE, OR(RA('parent-of-subject'), RA('guardian-of-subject'), RA('in-loco-parentis-of-subject')), PHI,
         O('permitted-by-other-law'))),
    ('HIPAA-164-502j1-whistleblower', 'HIPAA', 'Permit', 'phi+ 164.502j1', 49,
     'A workforce member or business associate who believes conduct is unlawful or dangerous may disclose PHI to an oversight or public health body, an accreditation body, or their own attorney.',
     AND(OR(SA('workforce-member-of-a-covered-entity'), SA('business-associate-of-a-covered-entity')),
         O('believes-unlawful-unethical-or-dangerous'),
         OR(AND(OR(RA('oversight-agency'), RA('public-health-authority')), O('recipient-authorized-by-law-to-investigate')),
            AND(RA('healthcare-accreditation-organization'), U('report-unethical-conduct-allegations')),
            AND(RA('attorney-of-sender'), U('determine-legal-options-of-sender'))),
         PHI)),
    ('HIPAA-164-502j2-crime-victim-workforce', 'HIPAA', 'Permit', 'phi+ 164.502j2', 50,
     'A workforce member who is a crime victim may disclose limited information about the suspected perpetrator to a law enforcement official.',
     AND(SB('workforce-member-of-a-covered-entity'), SA('victim-of-crime'), LEO,
         QH('suspected-perpetrator-of-that-crime'), D('info-164-512f2i'))),

    # ----- 164.506 (pp. 50-55) -----
    ('HIPAA-164-506b1-consent', 'HIPAA', 'Permit', 'phi+ 164.506b1', 51,
     'A covered entity may use or disclose PHI for treatment, payment or health care operations with the individual\'s consent.',
     AND(CE, T('oracle-obtained-consent-164-506b'), PHI,
         OR(T('purpose-is-treatment'), T('purpose-is-payment'), T('purpose-is-healthcare-operations')))),
    ('HIPAA-164-506c1-own-tpo', 'HIPAA', 'Permit', 'phi+ 164.506c1', 52,
     'A covered entity may use or disclose PHI for its own treatment, payment or health care operations.',
     AND(CE, PHI, OR(T('purpose-is-own-treatment-of-sender'), T('purpose-is-own-payment-of-sender'),
                     T('purpose-is-own-healthcare-operations-of-sender')))),
    ('HIPAA-164-506c2-treatment', 'HIPAA', 'Permit', 'phi+ 164.506c2', 53,
     'A covered entity may disclose PHI to a health care provider of the subject for that provider\'s treatment.',
     AND(CE, T('recipient-active-provider-of-subject'), PHI, T('purpose-is-treatment-by-recipient'))),
    ('HIPAA-164-506c3-payment', 'HIPAA', 'Permit', 'phi+ 164.506c3', 53,
     'A covered entity may disclose PHI to another covered entity or a provider of the subject for the recipient\'s payment activities.',
     AND(CE, OR(T('recipient-active-covered-entity'), T('recipient-active-provider-of-subject')), PHI,
         T('purpose-is-payment-of-recipient'))),
    ('HIPAA-164-506c4-operations', 'HIPAA', 'Permit', 'phi+ 164.506c4', 54,
     'A covered entity may disclose PHI to another covered entity for its health care operations if both had a relationship with the subject that the PHI concerns.',
     AND(CE, T('recipient-active-covered-entity'), PHI,
         T('history-sender-had-relationship-with-subject-covering-data'),
         T('history-recipient-had-relationship-with-subject-covering-data'),
         OR(T('purpose-is-healthcare-operations-paras-1-2-of-recipient'),
            T('purpose-is-healthcare-fraud-abuse-detection'), T('purpose-is-healthcare-fraud-abuse-compliance')))),
    ('HIPAA-164-506c5-ohca', 'HIPAA', 'Permit', 'phi+ 164.506c5', 55,
     'A covered entity in an organized health care arrangement may disclose PHI to another participant for the arrangement\'s health care operations.',
     AND(CE, T('recipient-active-covered-entity'), T('sender-and-recipient-participate-in-same-ohca'), PHI,
         T('purpose-is-healthcare-operations-of-that-ohca'))),

    # ----- 164.510 (pp. 63-70) -----
    ('HIPAA-164-510a-directory', 'HIPAA', 'Permit', 'phi+ 164.510a = 510a1ii and (510a2- or (510a3i and 510a3ii-))', 63,
     'A covered entity may disclose facility directory information to clergy or to people who ask for the individual by name, if the individual had a chance to object and did not, or if that was not practicable and the disclosure is in their interest.',
     AND(CE, OR(RA('clergy'), AND(NOT(D('religious-affiliation')), H('directory-request-by-name-from-recipient'))),
         D('directory-information'), U('directory'),
         OR(H('opportunity-to-object-164-510a-given-no-objection-since'),
            AND(OR(QH('incapacitated'), QH('emergency-treatment')), O('consistent-with-prior-preference'),
                O('believes-in-best-interest-164-510a3ib'), H('opportunity-to-object-164-510a-given-once-practicable'))))),
    ('HIPAA-164-510b1i-involved-person', 'HIPAA', 'Permit', 'phi+ 164.510b1i', 66,
     'A covered entity may disclose to a family member, relative, close friend or other person the individual names the PHI relevant to that person\'s involvement.',
     AND(CE, OR(RA('family-member-of-subject'), RA('relative-of-subject'), RA('close-personal-friend-of-subject'),
                RA('identified-by-subject-164-510b')), PHI, O('relevant-to-recipient-involvement'))),
    ('HIPAA-164-510b1ii-notification', 'HIPAA', 'Permit', 'phi+ 164.510b1ii', 67,
     'A covered entity may notify a family member, personal representative or carer of the individual\'s location, condition or death, or assist in such notification.',
     AND(CE, OR(AND(OR(RA('family-member-of-subject'), RA('personal-representative-of-subject'),
                       RA('responsible-for-care-of-subject')),
                    D('location-condition-or-death'), U('notification-164-510b')),
                AND(PHI, U('assist-notification-164-510b'))))),
    ('HIPAA-164-510b4-disaster-relief', 'HIPAA', 'Permit', "phi+ 164.510b4' = 510b4 and (not prof-judgment or (510b2- and 510b3-))", 70,
     'A covered entity may disclose PHI to a disaster relief body to coordinate notifications, subject to the (b)(2)-(3) rules unless they would interfere with the emergency response.',
     AND(CE, RA('authorized-to-assist-in-disaster-relief'), PHI, U('coordinate-disclosure-under-164-510b1ii'),
         OR(NOT(O('prof-judgment-reqs-do-not-interfere-with-emergency')), AND(N510B2, N510B3)))),

    # ----- 164.512 (pp. 70-98) -----
    ('HIPAA-164-512a2-required-by-law', 'HIPAA', 'Permit', 'phi+ 164.512a2 = 512a1 and the negative norms of 512c, e, f', 71,
     'A covered entity may disclose PHI as required by law, subject to the requirements of paragraphs (c), (e) and (f).',
     AND(CE, PHI, O('is-required-by-law'), C2_NOTICE, F6II)),
    ('HIPAA-164-512b1i-public-health', 'HIPAA', 'Permit', 'phi+ 164.512b1i', 71,
     'A covered entity may disclose PHI to an authorized public health authority, or at its direction to a foreign agency, for disease control and other public health activities.',
     AND(CE, OR(AND(RA('public-health-authority'), RA('authorized-by-law-for-purpose')),
                AND(RA('foreign-government-agency'), O('disclosure-directed-by-authorized-public-health-authority'))),
         PHI, OR(U('disease-prevention-or-control'), U('public-health-surveillance'), U('public-health-investigation'),
                 U('public-health-intervention')))),
    ('HIPAA-164-512b1ii-child-abuse', 'HIPAA', 'Permit', 'phi+ 164.512b1ii', 71,
     'A covered entity may report child abuse or neglect to an authorized public health or government authority.',
     B1II),
    ('HIPAA-164-512b1iii-fda', 'HIPAA', 'Permit', 'phi+ 164.512b1iii', 72,
     'A covered entity may disclose PHI to a person responsible for an FDA-regulated product, for that product\'s quality, safety or effectiveness.',
     AND(CE, RA('responsible-for-fda-regulated-product'), PHI, U('quality-safety-effectiveness-of-that-product'))),
    ('HIPAA-164-512b1iv-disease-exposure', 'HIPAA', 'Permit', 'phi+ 164.512b1iv', 72,
     'A covered entity may notify a person at risk of contracting or spreading a disease, as part of a public health intervention.',
     AND(CE, RB('risk-of-contracting-or-spreading-disease'), PHI, U('notify-for-public-health-intervention'))),
    ('HIPAA-164-512b1v-employer', 'HIPAA', 'Permit', 'phi+ 164.512b1v', 73,
     'A provider working for or evaluating for an employer may give it findings on a workplace illness or injury of its employee, if the employee was told.',
     AND(SA('provider'), OR(SB('workforce-member-of-recipient'), SB('provides-medical-surveillance-for-recipient'),
                            SB('provides-injury-evaluation-for-recipient')),
         RA('employer'), QH('workforce-member-of-recipient'),
         OR(AND(D('workplace-injury-findings'), U('obligation-to-record-workplace-injury')),
            AND(D('medical-surveillance-findings'), U('obligation-to-perform-medical-surveillance'))),
         H('notice-of-workplace-disclosure-sent-to-subject'))),
    ('HIPAA-164-512c-abuse-report', 'HIPAA', 'Permit', 'phi+ 164.512c = 512c1 and (512c2- or 512c2i)', 74,
     'A covered entity may report a suspected victim of abuse, neglect or domestic violence to an authorized government authority, and must tell the individual unless that would put them at risk.',
     AND(C1, OR(C2_NOTICE, O('believes-notice-would-risk-subject')))),
    ('HIPAA-164-512d-health-oversight', 'HIPAA', 'Permit', 'phi+ 164.512d', 77,
     'A covered entity may disclose PHI to an authorized health oversight agency for oversight of the health care system, benefit programs or regulated entities, but not to investigate the individual for something unrelated to health care or benefits.',
     AND(CE, RB('health-oversight-agency'), RA('authorized-by-law'), PHI, U('oversight'),
         OR(O('overseen-party-is-health-care-system'), O('overseen-party-is-health-benefit-program'),
            O('overseen-party-regulated-for-health-compliance'), O('overseen-party-under-civil-rights-health-law')),
         OR(NOT(O('overseen-party-is-subject')), O('oversight-related-to-receipt-of-health-care'),
            O('oversight-related-to-public-health-benefits'), O('oversight-related-to-benefits-depending-on-health'),
            O('joint-oversight-with-such-related-oversight')))),
    ('HIPAA-164-512e1i-court-order', 'HIPAA', 'Permit', 'phi+ 164.512e1i', 78,
     'A covered entity may disclose PHI in a judicial or administrative proceeding in response to an order of a court or tribunal.',
     AND(CE, PHI, U('judicial-administrative-proceeding'),
         OR(H('order-received-from-court'), H('order-received-from-administrative-tribunal')))),
    ('HIPAA-164-512e1ii-subpoena-assurances', 'HIPAA', 'Permit', 'phi+ 164.512e1ii', 79,
     'A covered entity may answer a subpoena or other lawful process with satisfactory assurances of notice to the individual or of a protective order.',
     AND(CE, PHI, U('judicial-administrative-proceeding'), H('lawful-process-received-from-recipient'),
         OR(H('assurances-164-512e1iii-received-from-recipient'), H('assurances-164-512e1iv-received-from-recipient')))),
    ('HIPAA-164-512e1vi-subpoena-own-notice', 'HIPAA', 'Permit', 'phi+ 164.512e1vi', 80,
     'A covered entity may answer lawful process if it made reasonable efforts itself to notify the individual.',
     AND(CE, PHI, U('judicial-administrative-proceeding'), H('lawful-process-received-from-recipient'),
         O('made-reasonable-effort-to-notify'))),
    ('HIPAA-164-512f1i-required-by-law-leo', 'HIPAA', 'Permit', 'phi+ 164.512f1i', 81,
     'A covered entity may disclose PHI to a law enforcement official as required by law, other than reports covered by (b)(1)(ii) or (c)(1).',
     AND(CE, LEO, PHI, U('law-enforcement'), O('required-by-law'), NOT(B1II), NOT(C1))),
    ('HIPAA-164-512f1ii-legal-process-leo', 'HIPAA', 'Permit', 'phi+ 164.512f1ii', 82,
     'A covered entity may disclose PHI to a law enforcement official to comply with a court order, a grand jury subpoena, or a limited administrative request.',
     AND(CE, LEO, PHI, U('law-enforcement'),
         OR(O('in-compliance-with-court-order'), O('in-compliance-with-grand-jury-subpoena'),
            AND(O('in-compliance-with-administrative-request'), O('minimum-necessary'),
                O('deidentified-information-not-sufficient'))))),
    ('HIPAA-164-512f2-identify-locate', 'HIPAA', 'Permit', 'phi+ 164.512f2', 82,
     'On request, a covered entity may give a law enforcement official limited identifying data to identify or locate a suspect, fugitive, witness or missing person.',
     AND(CE, LEO, OR(*F2I_CLASSES), U('law-enforcement-identify-or-locate-subject'),
         H('request-received-from-recipient'))),
    ('HIPAA-164-512f3i-victim-agrees', 'HIPAA', 'Permit', 'phi+ 164.512f3i', 83,
     'On request, a covered entity may disclose PHI about a crime victim to a law enforcement official if the victim agrees.',
     AND(CE, LEO, OR(QH('victim-of-crime'), QH('suspected-victim-of-crime')), PHI, U('law-enforcement'),
         H('request-received-from-recipient'), H('agreement-received-from-subject'))),
    ('HIPAA-164-512f3ii-victim-emergency', 'HIPAA', 'Permit', 'phi+ 164.512f3ii', 84,
     'On request, a covered entity may disclose PHI about a crime victim who cannot agree, given the official\'s representations and the entity\'s judgment of the victim\'s interest.',
     AND(CE, LEO, OR(QH('victim-of-crime'), QH('suspected-victim-of-crime')), PHI, U('law-enforcement'),
         H('request-received-from-recipient'), QH('emergency-circumstance'),
         O('recipient-represents-needed-to-determine-crime'), O('recipient-represents-not-used-against-victim'),
         O('recipient-represents-activity-hurt-by-waiting'), O('believes-in-best-interest-of-subject'))),
    ('HIPAA-164-512f4-death-crime', 'HIPAA', 'Permit', 'phi+ 164.512f4', 84,
     'A covered entity may disclose a deceased person\'s PHI to a law enforcement official to report a death it suspects resulted from a crime.',
     AND(CE, T('recipient-active-law-enforcement-official'), T('subject-holds-deceased'), PHI,
         T('purpose-is-suspicious-death-notification-of-subject'), T('oracle-believes-death-may-be-crime'))),
    ('HIPAA-164-512f5-crime-on-premises', 'HIPAA', 'Permit', 'phi+ 164.512(f)(5)', 85,
     'A covered entity may disclose PHI to a law enforcement official that it believes is evidence of a crime on its premises.',
     AND(CE, LEO, PHI, U('report-possible-crime-on-premises-of-sender'), O('believes-evidence-of-crime-on-premises'))),
    ('HIPAA-164-512f6-emergency-crime-alert', 'HIPAA', 'Permit', 'phi+ 164.512f6 = 512f6i and 512f6ii-', 85,
     'A provider giving emergency care may alert law enforcement to a crime, unless it believes the emergency results from abuse, neglect or domestic violence.',
     AND(SA('provider'), LEO, PHI, U('alert-law-enforcement-to-crime'), O('providing-emergency-health-care-to-subject'),
         O('appears-necessary-to-alert-law-enforcement'), F6II)),
    ('HIPAA-164-512g1-coroner', 'HIPAA', 'Permit', 'phi+ 164.512g1', 86,
     'A covered entity may disclose a deceased person\'s PHI to a coroner or medical examiner for identification, cause of death, or other duties authorized by law.',
     AND(CE, OR(RA('coroner'), RA('medical-examiner')), QH('deceased'), PHI,
         OR(U('identification-of-subject'), U('determining-cause-of-death-of-subject'),
            O('authorized-by-law-for-recipient-and-purpose')))),
    ('HIPAA-164-512g2-funeral-director', 'HIPAA', 'Permit', 'phi+ 164.512g2', 86,
     'A covered entity may disclose PHI to a funeral director as needed for its duties, also shortly before an expected death.',
     AND(CE, RA('funeral-director'),
         OR(QH('deceased'), AND(H('subject-dies-within-reasonable-time'), O('early-disclosure-necessary'))),
         PHI, U('funeral-director-duties-for-subject'), O('necessary-for-duties'))),
    ('HIPAA-164-512h-organ-donation', 'HIPAA', 'Permit', 'phi+ 164.512h', 87,
     'A covered entity may disclose PHI to organ procurement and similar organizations to facilitate donation and transplantation.',
     AND(CE, OR(RA('organ-procurement-organization'), RA('organ-eye-tissue-banking-or-transplant')),
         PHI, U('facilitate-organ-eye-tissue-donation'))),
    ('HIPAA-164-512i1-research', 'HIPAA', 'Permit', 'phi+ 164.512i1', 88,
     'A covered entity may disclose a decedent\'s PHI to a researcher with an IRB or privacy board waiver and the researcher\'s representations.',
     AND(CE, RA('researcher'), QH('deceased'), PHI, U('research'),
         OR(H('waiver-approval-received-from-irb-of-sender'), H('waiver-approval-received-from-privacy-board')),
         O('recipient-represents-solely-research-preparation'), O('recipient-represents-no-information-removed'),
         O('recipient-represents-information-necessary-for-research'),
         O('recipient-represents-solely-decedent-research'),
         O('recipient-represents-disclosure-necessary-for-research'))),
    ('HIPAA-164-512j1i-serious-threat', 'HIPAA', 'Permit', 'phi+ 164.512j1i', 91,
     'A covered entity may disclose PHI to a person able to lessen a serious threat to health or safety.',
     AND(CE, PHI, U('lessen-health-threat'), O('consistent-with-applicable-law'),
         O('believes-necessary-to-lessen-health-threat'), O('believes-recipient-can-lessen-threat'))),
    ('HIPAA-164-512j1iiA-admitted-crime', 'HIPAA', 'Permit', 'phi+ 164.512j1iiA = core and 512j2i-, 512j2ii-, 512j3-', 92,
     'A covered entity may tell law enforcement about an individual\'s admitted violent crime, limited to the statement and basic identifying data, unless learned in treatment for that propensity.',
     AND(CE, LEO, PHI, U('identify-or-apprehend-subject'), O('consistent-with-applicable-law'),
         H('admission-of-crime-received-from-subject'), O('believes-crime-caused-serious-harm'),
         NOT(H('learned-while-treating-propensity-for-crime')),
         NOT(H('learned-through-request-for-propensity-treatment')),
         OR(D('from-subject-admission-statement'), *F2I_CLASSES))),
    ('HIPAA-164-512j1iiB-escaped-custody', 'HIPAA', 'Permit', 'phi+ 164.512j1iiB', 92,
     'A covered entity may disclose PHI to law enforcement to identify or catch an individual who escaped lawful custody.',
     AND(CE, LEO, PHI, U('identify-or-apprehend-subject'), O('consistent-with-applicable-law'),
         O('believes-subject-escaped-lawful-custody'))),
    ('HIPAA-164-512k1i-armed-forces', 'HIPAA', 'Permit', 'phi+ 164.512k1i', 93,
     'A covered entity may disclose PHI of Armed Forces personnel for military-mission purposes published in the Federal Register.',
     AND(CE, QH('armed-forces-personnel'), PHI, *MILITARY_FR)),
    ('HIPAA-164-512k1ii-veterans-separation', 'HIPAA', 'Permit', 'phi+ 164.512k1ii', 94,
     'A DoD or DoT component may disclose a former service member\'s PHI to Veterans Affairs for a benefits determination.',
     AND(CE, SB('component-of-dod-or-dot'), RA('dva'), H('subject-was-armed-forces-member'), PHI,
         U('eligibility-determination-for-veterans-benefits'))),
    ('HIPAA-164-512k1iii-dva-components', 'HIPAA', 'Permit', 'phi+ 164.512k1iii', 94,
     'A Veterans Affairs component may disclose PHI to other VA components that determine or provide benefits.',
     AND(CE, SA('component-of-dva'), RA('component-of-dva'), PHI,
         OR(U('eligibility-determination-for-veterans-benefits'), U('provision-of-veterans-benefits')))),
    ('HIPAA-164-512k1iv-foreign-military', 'HIPAA', 'Permit', 'phi+ 164.512k1iv', 95,
     'A covered entity may disclose PHI of foreign military personnel to their authority under the same conditions as (k)(1)(i).',
     AND(CE, QH('foreign-military-personnel'), PHI, *MILITARY_FR)),
    ('HIPAA-164-512k2-national-security', 'HIPAA', 'Permit', 'phi+ 164.512k2', 95,
     'A covered entity may disclose PHI to authorized federal officials for national security activities.',
     AND(CE, PHI, U('national-security-activities'), O('nsa-authorized-recipient'), O('nsa-authorized-purpose'))),
    ('HIPAA-164-512k3-protective-services', 'HIPAA', 'Permit', 'phi+ 164.512k3', 95,
     'A covered entity may disclose PHI to authorized federal officials for protective services or certain investigations.',
     AND(CE, RA('authorized-federal-official'), PHI,
         OR(AND(U('provision-of-protective-services'),
                OR(O('protectee-authorized-under-18usc3056'), O('protectee-authorized-under-22usc2709a3'))),
            U('conduct-investigations-18usc871-and-879')))),
    ('HIPAA-164-512k4-state-department', 'HIPAA', 'Permit', 'phi+ 164.512k4', 96,
     'A State Department component may tell State Department officials whether an individual is medically suitable, for clearance or Foreign Service purposes.',
     AND(CE, SA('component-of-dos'), RA('dos-official'), D('medical-suitability-for-purpose'),
         OR(U('security-clearance-eo-10450-and-12698'), U('foreign-service-availability-fsa-101a4-and-504'),
            U('family-accompaniment-fsa-101b5-and-904')))),
    ('HIPAA-164-512k5i-correctional', 'HIPAA', 'Permit', 'phi+ 164.512k5i', 96,
     'A covered entity may disclose an inmate\'s PHI to the correctional institution or official holding them, on the representations listed in (A)-(F).',
     AND(CE, OR(RA('correctional-institution'), LEO), QH('in-lawful-custody-of-recipient'), PHI,
         O('recipient-represents-needed-for-health-care'), O('recipient-represents-needed-for-inmate-safety'),
         O('recipient-represents-needed-for-employee-safety'), O('recipient-represents-needed-for-transport-safety'),
         O('recipient-represents-needed-for-premises-law-enforcement'),
         O('recipient-represents-needed-for-safety-security-order'))),
    ('HIPAA-164-512k6i-benefits-plan', 'HIPAA', 'Permit', 'phi+ 164.512k6i', 97,
     'A government health plan may share eligibility or enrollment PHI with another public benefits agency where statute or regulation requires or authorizes it.',
     AND(SA('health-plan'), SA('government-public-benefits-program'), RA('government-public-benefits-program'), PHI,
         O('relates-to-eligibility-enrollment-in-sender-plan'), O('required-or-authorized-by-statute-or-regulation'))),
    ('HIPAA-164-512k6ii-benefits-coordination', 'HIPAA', 'Permit', 'phi+ 164.512k6ii', 98,
     'Covered entities that administer public benefits programs serving similar people may share program PHI to coordinate or improve the programs.',
     AND(CE, SA('agency-administering-a-public-benefits-program'), RA('covered-entity'),
         RA('agency-administering-a-public-benefits-program'), PHI, O('relates-to-sender-program'),
         O('programs-serve-similar-populations'),
         OR(O('necessary-for-program-coordination'), O('necessary-to-improve-program-management')))),
    ('HIPAA-164-512l-workers-compensation', 'HIPAA', 'Permit', 'phi+ 164.512l', 98,
     'A covered entity may disclose PHI as authorized by and needed to comply with workers\' compensation laws.',
     AND(CE, PHI, O('authorized-and-necessary-for-workers-compensation'))),

    # ----- 164.514 (pp. 98-109) -----
    ('HIPAA-164-514e-limited-data-set', 'HIPAA', 'Permit', 'phi+ 164.514e1 with 514e2 and 514e3', 104,
     'A covered entity may disclose a limited data set for research, public health or operations under a data use agreement.',
     AND(CE, PHI, D('limited-data-set-164-514e2'),
         OR(U('research'), U('public-health'), T('purpose-is-healthcare-operations')),
         H('limited-data-use-agreement-received-from-recipient'))),
    ('HIPAA-164-514f1-fundraising', 'HIPAA', 'Permit', 'phi+ 164.514f1', 107,
     'A covered entity may give demographic data and dates of care to a business associate or related foundation for its fundraising.',
     AND(CE, OR(RA('business-associate-of-sender'), RA('related-foundation-of-sender')),
         OR(D('demographic-info'), D('healthcare-dates')), U('fundraising'))),

    # ----- GLBA (pp. 17-27) -----
    ('GLBA-6802a-notice-core', 'GLBA', 'Deny', 'phi- 6802a (no 6802(e))', 18,
     'A financial institution may not disclose a consumer\'s NPI to a non-affiliate without a notice of that disclosure. Ungoverned: 6802(e) left out.',
     AND(*GLBA_T, NOT(A_OK))),
    ('GLBA-6802ae-notice-governed', 'GLBA', 'Deny', 'phi- 6802ae = 6802a or e1..e8', 20,
     'The same rule with the eight 6802(e) general exceptions, as the authors combine them.',
     AND(*GLBA_T, NOT(A_OK), *[NOT(e) for e in exceptions()])),
    ('GLBA-6802b1-opt-out-core', 'GLBA', 'Deny', 'phi- 6802b1 (no 6802(b)(2), no 6802(e))', 18,
     'A financial institution may not disclose a consumer\'s NPI to a non-affiliate unless it gave an opt-out notice long enough ago and the consumer did not opt out. Ungoverned.',
     AND(*GLBA_T, NOT(B1_OK))),
    ('GLBA-6802be-opt-out-governed', 'GLBA', 'Deny', 'phi- 6802be = 6802b1 or 6802b2 or e1..e8', 21,
     'The opt-out rule with its (b)(2) service-provider exception and the eight 6802(e) exceptions, as the authors combine them.',
     AND(*GLBA_T, NOT(B1_OK), NOT(B2), *[NOT(e) for e in exceptions()])),
    ('GLBA-6802be-opt-out-governed-strict-e5', 'GLBA', 'Deny', 'phi- 6802be with our stricter reading of e5', 22,
     'As GLBA-6802be-opt-out-governed, but 6802(e)(5) needs both "permitted by other law" and "in accordance with the RFPA" (our reading of the statute).',
     AND(*GLBA_T, NOT(B1_OK), NOT(B2), *[NOT(e) for e in exceptions(strict_e5=True)])),
    ('GLBA-6802d-account-number', 'GLBA', 'Deny', 'phi- 6802d', 20,
     'A financial institution may not disclose a consumer\'s account number to a non-affiliate that will use it for marketing, unless the recipient is a consumer reporting agency.',
     AND(T('sender-active-financial-institution'), F('recipient-active-affiliate-of-sender'),
         T('subject-holds-consumer-of-sender'), T('data-is-account-number'),
         T('history-recipient-later-uses-data-for-marketing'), F('recipient-active-consumer-reporting-agency'))),
]

# One XML file per group of sections. The thesis importer accepts at most 64 attributes per
# file, and HIPAA as a whole uses more, so HIPAA is split; every file holds Policy "HIPAA",
# so the source is the same. (output file stem, rule-id prefixes)
FILES = [
    ('glba_privacylfp', ('GLBA-',)),
    ('hipaa_164_502', ('HIPAA-164-502',)),
    ('hipaa_164_506', ('HIPAA-164-506',)),
    ('hipaa_164_510', ('HIPAA-164-510',)),
    ('hipaa_164_512_a-d', ('HIPAA-164-512a', 'HIPAA-164-512b', 'HIPAA-164-512c', 'HIPAA-164-512d')),
    ('hipaa_164_512_e-f', ('HIPAA-164-512e', 'HIPAA-164-512f')),
    ('hipaa_164_512_g-j', ('HIPAA-164-512g', 'HIPAA-164-512h', 'HIPAA-164-512i', 'HIPAA-164-512j')),
    ('hipaa_164_512_k-l', ('HIPAA-164-512k', 'HIPAA-164-512l')),
    ('hipaa_164_514', ('HIPAA-164-514',)),
]
MAX_ATTRS = 64       # thesis importer / verifier limit per file and per model
ORACLE_E5 = 'oracle-specifically-permitted-or-required-by-law'


def attrs(e, acc=None):
    acc = set() if acc is None else acc
    if e[0] in ('and', 'or'):
        for x in e[1:]:
            attrs(x, acc)
    elif e[0] == 'not':
        attrs(e[1], acc)
    else:
        acc.add(e[1])
    return acc


def rules_in(prefixes):
    return [r for r in RULES if r[0].startswith(prefixes)]


def check_table():
    ids = [r[0] for r in RULES]
    assert len(ids) == len(set(ids)), 'duplicate rule id'
    placed = [r[0] for stem, pre in FILES for r in rules_in(pre)]
    assert sorted(placed) == sorted(ids), 'every rule must be in exactly one file'
    names = set().union(*(attrs(r[6]) for r in RULES))
    for a in names:   # the thesis importer's attribute-name pattern, after '-' -> '_'
        assert re.fullmatch(r'[A-Za-z][A-Za-z0-9_]{0,63}', a.replace('-', '_')), 'bad attribute name ' + a
        assert a.split('-', 1)[0] in CAT, 'unknown attribute kind ' + a
    for stem, pre in FILES:
        n = len(set().union(*(attrs(r[6]) for r in rules_in(pre))))
        assert n <= MAX_ATTRS, '%s uses %d attributes' % (stem, n)
    # every eligible pair (one HIPAA Permit, one GLBA Deny, plus the bridge) must fit one model
    for p in [r for r in RULES if r[2] == 'Permit']:
        for d in [r for r in RULES if r[2] == 'Deny']:
            n = len(attrs(p[6]) | attrs(d[6]) | {ORACLE_E5})
            assert n <= MAX_ATTRS, '%s vs %s uses %d attributes' % (p[0], d[0], n)
    return len(names)


# ---------- XACML writer ----------
def q(tag):
    return '{%s}%s' % (NS, tag)


def designator(parent, attr, dtype):
    kind = attr.split('-', 1)[0]
    ET.SubElement(parent, q('AttributeDesignator'), {
        'AttributeId': 'urn:plfp:%s:%s' % (kind, attr), 'Category': CAT[kind],
        'DataType': XS + dtype, 'MustBePresent': 'true'})


def emit(parent, e):
    op = e[0]
    if op in ('and', 'or', 'not'):
        a = ET.SubElement(parent, q('Apply'), {'FunctionId': FN + op})
        for x in (e[1:] if op != 'not' else (e[1],)):
            emit(a, x)
        return
    dtype = 'boolean' if op == 'bool' else 'string'
    a = ET.SubElement(parent, q('Apply'), {'FunctionId': FN + dtype + '-equal'})
    one = ET.SubElement(a, q('Apply'), {'FunctionId': FN + dtype + '-one-and-only'})
    designator(one, e[1], dtype)
    v = ET.SubElement(a, q('AttributeValue'), {'DataType': XS + dtype})
    v.text = ('true' if e[2] else 'false') if op == 'bool' else e[2]


def build(stem, prefixes):
    ET.register_namespace('', NS)
    root = ET.Element(q('PolicySet'), {
        'PolicySetId': 'privacylfp-' + stem.replace('_privacylfp', '').replace('_', '-'), 'Version': '2.0',
        'PolicyCombiningAlgId': 'urn:oasis:names:tc:xacml:1.0:policy-combining-algorithm:first-applicable'})
    ET.SubElement(root, q('Description')).text = (
        'HIPAA and GLBA norms transcribed from PrivacyLFP (CMU-CyLab-10-007). Generated by '
        'scripts/make_e4_xacml.py; see part2_regulatory_extension/E4_privacylfp/TRANSCRIPTION.md.')
    ET.SubElement(root, q('Target'))
    policies = {}
    for rid, pol, eff, formula, page, para, cond in rules_in(prefixes):
        if pol not in policies:
            policies[pol] = ET.SubElement(root, q('Policy'), {
                'PolicyId': pol, 'Version': '2.0',
                'RuleCombiningAlgId': 'urn:oasis:names:tc:xacml:3.0:rule-combining-algorithm:deny-overrides'})
            ET.SubElement(policies[pol], q('Description')).text = {
                'HIPAA': 'HIPAA Privacy Rule (45 CFR 164) positive norms, as formalized in PrivacyLFP.',
                'GLBA': 'GLBA (15 U.S.C. 6802) negative norms, ungoverned and governed, as formalized in PrivacyLFP.'}[pol]
            ET.SubElement(policies[pol], q('Target'))
        r = ET.SubElement(policies[pol], q('Rule'), {'RuleId': rid, 'Effect': eff})
        ET.SubElement(r, q('Description')).text = '%s (PrivacyLFP %s, CMU-CyLab-10-007 p. %d).' % (para, formula, page)
        tgt = ET.SubElement(ET.SubElement(ET.SubElement(ET.SubElement(r, q('Target')), q('AnyOf')), q('AllOf')),
                            q('Match'), {'MatchId': FN + 'string-equal'})
        ET.SubElement(tgt, q('AttributeValue'), {'DataType': XS + 'string'}).text = 'send-info'
        ET.SubElement(tgt, q('AttributeDesignator'), {
            'AttributeId': 'urn:oasis:names:tc:xacml:1.0:action:action-id',
            'Category': 'urn:oasis:names:tc:xacml:3.0:attribute-category:action',
            'DataType': XS + 'string', 'MustBePresent': 'true'})
        emit(ET.SubElement(r, q('Condition')), cond)
    ET.indent(root, '  ')
    head = ('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>\n'
            '<!-- Family E4: HIPAA vs GLBA, transcribed from PrivacyLFP (DeYoung, Garg, Kaynar, Datta,\n'
            '     CMU-CyLab-10-007, 2010; summary paper WPES 2010). GENERATED by scripts/make_e4_xacml.py:\n'
            '     edit the table there, not this file. The pairing of the two laws is ours. Transcription\n'
            '     by the dataset author, 27 Nov 2026; not yet checked by a second person or a lawyer. -->\n')
    return head + ET.tostring(root, encoding='unicode') + '\n'


if __name__ == '__main__':
    n_attrs = check_table()
    out_dir = Path(sys.argv[1]).resolve() / 'part2_regulatory_extension/E4_privacylfp'
    for stem, prefixes in FILES:
        rs = rules_in(prefixes)
        (out_dir / (stem + '.xml')).write_text(build(stem, prefixes), encoding='utf-8', newline='\n')
        print('wrote %s.xml: %d rules, %d attributes' % (stem, len(rs), len(set().union(*(attrs(r[6]) for r in rs)))))
    print('family: %d rules, %d attributes' % (len(RULES), n_attrs))
