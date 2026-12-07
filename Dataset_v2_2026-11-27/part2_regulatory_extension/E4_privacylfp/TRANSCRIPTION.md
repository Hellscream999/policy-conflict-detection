# E4: HIPAA vs GLBA, transcribed from PrivacyLFP (option B)

## Sources

| Role | Work | Copy used |
|---|---|---|
| **Main source** | DeYoung, Garg, Kaynar, Datta, *Logical Specification of the GLBA and HIPAA Privacy Laws*, CMU-CyLab-10-007, 29 Apr 2010, 128 pages; KiltHub doi 10.1184/R1/6467960.v1 | KiltHub PDF, downloaded 27 Nov 2026 |
| Summary paper | DeYoung, Garg, Jia, Kaynar, Datta, *Experiences in the Logical Specification of the HIPAA and GLBA Privacy Laws*, WPES 2010, doi 10.1145/1866919.1866930 | authors' PDF, downloaded 27 Nov 2026 |

- **Hashes:** both are in `../../../Dataset_v2_sources_2026-11-27/MANIFEST.md`.
- **Neither PDF is part of the dataset.** One is "In Copyright" and the other is © ACM.
- **What the dataset holds:** our encoding, this table (which rewords the sources and cites page numbers), and the generator script.

Page numbers below are the report's printed page numbers. Add 2 to get the PDF page.

**Status, 27 Nov 2026.** The transcription was done by the dataset author and has not yet been checked by a second person or a lawyer.

## Coverage

The summary paper counts 99 norms and exceptions: GLBA has 5 negative norms and 10 exceptions, and HIPAA has 84 in total. The report also labels the pieces that make up a norm and some helper formulas, so our count of HIPAA labels (107) is higher than 84.

| Law | Encoded as rules | Used inside a rule | Not encoded |
|---|---|---|---|
| GLBA (report Ch. 3, pp. 17–27) | **6 Deny rules** from 12 of the 15 formulas: §6802(a), (b)(1), (b)(2), (d), (e)(1)–(e)(8) | §6802(b)(2) and (e)(1)–(e)(8), inside the governed rules | 3 that cannot be one request: §6802(c), §6803(a), §6803(d)(1) |
| HIPAA (report Ch. 4, pp. 28–120) | **58 Permit rules**: every final positive norm that fits one request, in §§164.502, 164.506, 164.510, 164.512 and 164.514 | 22 pieces (local negative norms, exceptions and drafts), listed under "How the HIPAA labels are used" | 27: negative norms, helper definitions and the access-request deadlines of §164.524 |

**Why §164.506 came first:** it covers treatment, payment and health care operations. Those are the disclosures a health insurer makes every day, and a health insurer is the clearest kind of entity that is both a HIPAA covered entity and a GLBA financial institution.

## Files

| File | What it is |
|---|---|
| `../../scripts/make_e4_xacml.py` | **The transcription itself.** It is a table with one line per rule, naming the formula and the report page it encodes. It writes the XML files below; edit the table, not the XML. |
| `glba_privacylfp.xml` | 6 Deny rules, as one source: 3 ungoverned, 3 governed. |
| `hipaa_164_502.xml` | 9 Permit rules (§164.502). |
| `hipaa_164_506.xml` | 6 Permit rules (§164.506). |
| `hipaa_164_510.xml` | 4 Permit rules (§164.510). |
| `hipaa_164_512_a-d.xml` | 8 Permit rules (§164.512(a)–(d)). |
| `hipaa_164_512_e-f.xml` | 11 Permit rules (§164.512(e)–(f)). |
| `hipaa_164_512_g-j.xml` | 7 Permit rules (§164.512(g)–(j)). |
| `hipaa_164_512_k-l.xml` | 11 Permit rules (§164.512(k)–(l)). |
| `hipaa_164_514.xml` | 2 Permit rules (§164.514(e)–(f)). |

Every HIPAA file holds the Policy `HIPAA`, so HIPAA is one source.

**Why there are nine files.** The family uses 305 attributes: 304 from the formulas (HIPAA 260, GLBA 45, one shared) plus the action attribute that every rule's Target sets. The thesis importer and verifier accept at most 64 attributes per file or model. So HIPAA is split by section into files of at most 61 attributes, and the ground-truth script checks each pair in its own model. The largest pair model has 63 attributes (`HIPAA-164-512f1i-required-by-law-leo` vs `GLBA-6802be-opt-out-governed`). The generator refuses to write a file or a pair over the limit. Hitting this limit is itself a finding about the tool: a real-law transcription goes far past it.

## Method

**One request.** A request is one transmission `send(p1, p2, m)`: sender p1, recipient p2, and a message carrying datum t about subject q for purpose u.

**Attributes.** Each ground predicate becomes one attribute, with a prefix that says what kind it is:

| Prefix | Stands for | Examples |
|---|---|---|
| `sender_active_`, `recipient_active_` | a role the sender or recipient is active in (`activerole`) | `sender_active_covered_entity`, `recipient_active_affiliate_of_sender` |
| `sender_belongs_`, `recipient_belongs_` | a role the sender or recipient belongs to (`belongstorole`); the report keeps the two apart, and so do we | `recipient_belongs_government_authority` |
| `data_`, `subject_` | the kind of datum, or a role the subject holds | `data_is_phi`, `data_is_npi`, `subject_holds_consumer_of_sender` |
| `purpose_` | the purpose u is (a sub-purpose of) this one | `purpose_is_treatment_by_recipient`, `purpose_is_fraud_prevention` |
| `history_` | a past event, or a future one, collapsed into a fact about this request | `history_consumer_opted_out_since_notice`, `history_request_received_from_recipient` |
| `oracle_` | a predicate the authors leave to an outside judgment, such as a belief, a representation or "required by law" | `oracle_specifically_permitted_or_required_by_law`, `oracle_is_required_by_law` |

**One enum.** `history_notice_of_potential_disclosure` takes one of three values:
- `none`;
- `at-least-c-ago`;
- any other value, which means "sent, but less than c ago".

Using a single attribute keeps true the fact that a notice sent at least c ago was also sent at some earlier time. §6802(b)(1) needs the first condition and §6802(b)(2) needs the second.

**What is not modelled.** The role, data and purpose hierarchies are not modelled: each "is a sub-X of" test is one independent Boolean. Predicates with parameters, such as "provider of q", become one Boolean about this request. A third party bound by ∃ (another agency, a product, a board) is folded into Booleans about this request, so the link that it is the same party is lost; the fidelity table says where.

**Attribute names are shared only where the report uses the same predicate.** Within HIPAA, for example, `oracle_is_required_by_law` (§164.512(a)(1) and (c)(1)) is one attribute, but `oracle_required_by_law` (§164.512(f)(1)(i)) is another, because the report names it differently. Across the two laws, exactly one predicate is the same: `activerole(p2, attorney(p1))`, in §164.502(j)(1) and §6802(e)(4).

**How norms become rules.**
- A positive norm becomes a Permit rule.
- A negative norm "φ ⊃ ψ" becomes a Deny rule with the condition "φ and not ψ".
- A clause with exceptions, "core ∨ exception₁ ∨ …", is denied when the core is denied and no exception holds.
- Where the report joins a positive norm with local negative norms into a final positive norm (for example φ⁺164.512a2 or φ⁺164.512f6), the final norm is the rule.

**Reading the PDF.** The PDF's text layer moves the "once" operator ◇ away from the predicate it applies to. Where its position matters (§164.512(g)(2), (k)(1)(ii), and the final §164.510(b)(4) norm), we read the page image.

## Fidelity, formula by formula

"Exact up to flattening" means the rule says the same as the formula once each predicate is a Boolean. "Approximate" means something more is lost, as stated.

| # | Formula (report page) | Rule ID | Fidelity | What was lost, or why |
|---|---|---|---|---|
| G1 | φ⁻6802a, notice (18) | `GLBA-6802a-notice-core` | approximate | "A notice of the disclosure was or will be sent" (a past or future event) becomes one fact. **Ungoverned:** §6802(e) left out. |
| G2 | φ⁻6802ae = 6802a ∨ e1…e8 (20) | `GLBA-6802ae-notice-governed` | approximate | As G1, with the exceptions G6–G13 below. |
| G3 | φ⁻6802b1, opt-out (18–19) | `GLBA-6802b1-opt-out-core` | approximate | The "since" condition with two frozen times and a delay c becomes the notice enum plus `history_consumer_opted_out_since_notice`. Lost: the link that the opt-out concerns the same notice. **Ungoverned.** |
| G4 | φ⁻6802be = (6802b1 ∨ 6802b2) ∨ e1…e8 (19, 21) | `GLBA-6802be-opt-out-governed` | approximate | As G3, with G5 and G6–G13. |
| G4′ | the same, with our stricter reading of e5 | `GLBA-6802be-opt-out-governed-strict-e5` | **our variant** | See "The §6802(e)(5) reading" below. |
| G5 | φ⁺6802b2, service-provider exception (19) | inside G4 | approximate | "A notice was sent at some earlier time" becomes notice ≠ `none`. The confidentiality agreement is an oracle. |
| G6 | φ⁺6802e1, transactions the consumer asked for (21) | inside G2 and G4 | approximate | "Extends credit on behalf of p′" and "maintain the account with p′" become one purpose Boolean. |
| G7 | φ⁺6802e2, consumer consent (21) | inside G2 and G4 | approximate | A past consent message becomes one fact. |
| G8 | φ⁺6802e3, records security, fraud, risk control, disputes, beneficial interest, fiduciary (22) | inside G2 and G4 | exact up to flattening | — |
| G9 | φ⁺6802e4, rating bodies, guaranty funds, assessors, attorneys, accountants, auditors (22) | inside G2 and G4 | exact up to flattening | The attorney predicate is shared with H15. |
| G10 | φ⁺6802e5, other law and RFPA, law enforcement, self-regulatory bodies, public safety (22) | inside G2 and G4 | exact up to flattening | Transcribed as the authors wrote it, with every part joined by OR. |
| G11 | φ⁺6802e6, consumer reporting (23) | inside G2 and G4 | approximate | "The datum came from a consumer report by a reporting agency" (a past event) becomes one fact. |
| G12 | φ⁺6802e7, sale or merger of a business unit (23) | inside G2 and G4 | approximate | The two existentially bound units become two Booleans, so we lose the link that they are the same unit. |
| G13 | φ⁺6802e8, legal compliance, investigations, judicial process (23) | inside G2 and G4 | approximate | "This message answers an earlier request from the recipient" becomes one fact. |
| G14 | φ⁻6802d, account numbers for marketing (20) | `GLBA-6802d-account-number` | approximate | "The recipient later uses the number for marketing" (a future event) becomes one fact. The law gives §6802(d) no §6802(e) exceptions, so there is no governed version. |
| G15 | φ⁻6802c, reuse by the recipient (19–20) | — | dropped | It refers back to the whole law: lawful only if the institution could make the disclosure directly. That is a greatest fixed point over `maysend`, so a single-request rule cannot express it. |
| G16 | φ⁻6803a, annual notice (24) | — | dropped | It is a recurring 365-day obligation that starts when someone becomes a customer. It does not govern one transmission. |
| G17 | φ⁺6803d1, CPA exemption (26) | — | dropped | It is an exception only to G16. |
| G18 | `hlsend` macro, §6809(9) (27) | all GLBA rules | approximate | A legal representative acting for the consumer is treated as the consumer. |
| H1 | φ⁺164.506b1, consent (51) | `HIPAA-164-506b1-consent` | approximate | The consent is an oracle. Treatment, payment and operations are generic purposes. |
| H2 | φ⁺164.506c1, own treatment, payment or operations (52) | `HIPAA-164-506c1-own-tpo` | approximate | Flattening only. The report also mentions a stricter reading ("within the organisation"); we use the authors' main formula. |
| H3 | φ⁺164.506c2, treatment by a provider (53) | `HIPAA-164-506c2-treatment` | approximate | Flattening of "provider of q" and "treatment by p2". |
| H4 | φ⁺164.506c3, payment of the recipient (53) | `HIPAA-164-506c3-payment` | approximate | Flattening. |
| H5 | φ⁺164.506c4, operations of another covered entity (54) | `HIPAA-164-506c4-operations` | approximate | "Each had a relationship with q that t pertains to" (a past event) becomes one fact per side. |
| H6 | φ⁺164.506c5, organised health care arrangement (55) | `HIPAA-164-506c5-ohca` | approximate | "Some arrangement p in which both take part" becomes one fact. |
| H7 | φ⁺164.512f4, a death possibly from crime (84) | `HIPAA-164-512f4-death-crime` | approximate | The belief is an oracle. The report's purpose is "suspicious death notification"; the summary paper says "death notification". We follow the report. |
| H8 | φ⁺164.502a1i, to the individual (30) | `HIPAA-164-502a1i-to-individual` | exact up to flattening | The macro "p2 is q or q's personal representative" becomes two Booleans. |
| H9 | φ⁺164.502a1iii, incidental disclosures (30) | `HIPAA-164-502a1iii-incidental` | exact up to flattening | The whole norm is one predicate left to an oracle, so the rule has no other condition. |
| H10 | φ⁺164.502a1iv, authorization (31) | `HIPAA-164-502a1iv-authorization` | approximate | "A valid authorization was received" (a macro, p. 58, with validity conditions on pp. 57–62) becomes one fact. |
| H11 | φ⁺164.502a2ii, the Secretary (32) | `HIPAA-164-502a2ii-secretary` | exact up to flattening | — |
| H12 | φ⁺164.502d1, de-identification by a business associate (36) | `HIPAA-164-502d1-deidentify` | exact up to flattening | — |
| H13 | φ⁺164.502e = 502e1i ∧ φ⁻502e1iiA ∧ φ⁻502e1iiB ∧ φ⁻502e1iiC (37–40) | `HIPAA-164-502e-business-associate` | approximate | The assurances macro (a contract sent earlier, p. 40) becomes one fact. In (B), the plan and its issuer or HMO become one sender Boolean, and φ⁺164.504f, which the report cites but does not define, is an oracle. In (C), the condition that the two agencies differ is not modelled. |
| H14 | φ⁺164.502g3iiA, parent where other law permits (44) | `HIPAA-164-502g3iiA-parent-other-law` | approximate | "Permitted by other law" is an oracle. It is a different predicate from GLBA's "specifically permitted or required by law", so the two are not linked (question 5 below). |
| H15 | φ⁺164.502j1, whistleblowers (49) | `HIPAA-164-502j1-whistleblower` | approximate | The covered entity the sender works for is folded into "of a covered entity". The attorney branch uses the same predicate as GLBA §6802(e)(4), so this attribute is shared. |
| H16 | φ⁺164.502j2, workforce members who are crime victims (50) | `HIPAA-164-502j2-crime-victim-workforce` | approximate | The crime c is lost: "victim of a crime" and "suspected perpetrator of that crime" are two Booleans. The data class info-164.512f2i stays one class, as in the report. |
| H17 | φ⁺164.510a = 510a1ii ∧ (φ⁻510a2 ∨ (510a3i ∧ φ⁻510a3ii)) (63–66) | `HIPAA-164-510a-directory` | approximate | The past request by name, the "since" condition of (a)(2), and the "until" obligation of (a)(3)(ii) each become one fact. The "not practicable" macro is expanded: the subject is incapacitated or in emergency treatment. |
| H18 | φ⁺164.510b1i, people involved in care (66) | `HIPAA-164-510b1i-involved-person` | exact up to flattening | "Relevant to the person's involvement" is an oracle. |
| H19 | φ⁺164.510b1ii, notification (67) | `HIPAA-164-510b1ii-notification` | exact up to flattening | — |
| H20 | φ⁺164.510b4′ = 510b4 ∧ (¬prof-judgment ∨ (φ⁻510b2 ∧ φ⁻510b3)) (69–70) | `HIPAA-164-510b4-disaster-relief` | approximate | The agreement and "no objection since" macros of (b)(2) each become one fact. "Available" and "has capacity" are oracles. |
| H21 | φ⁺164.512a2 = 512a1 ∧ φ⁻512c2 ∧ φ⁻512f6ii (70–71) | `HIPAA-164-512a2-required-by-law` | approximate | The report joins the negative norms of (c), (e) and (f) to (a)(1); (e) has none. The prompt notice of (c)(2), a future event, becomes one fact. φ⁺164.512a1 alone is not a separate rule. |
| H22 | φ⁺164.512b1i, public health authorities (71) | `HIPAA-164-512b1i-public-health` | approximate | The authorized public health authority is folded in: either the recipient is that authority, or a foreign agency acting at its direction (an oracle). |
| H23 | φ⁺164.512b1ii, child abuse reports (71–72) | `HIPAA-164-512b1ii-child-abuse` | exact up to flattening | — |
| H24 | φ⁺164.512b1iii, FDA-regulated products (72) | `HIPAA-164-512b1iii-fda` | approximate | The product p is lost. |
| H25 | φ⁺164.512b1iv, disease exposure (72) | `HIPAA-164-512b1iv-disease-exposure` | exact up to flattening | — |
| H26 | φ⁺164.512b1v, employers (73) | `HIPAA-164-512b1v-employer` | approximate | The notice to the employee (a past message) becomes one fact. |
| H27 | φ⁺164.512c = 512c1 ∧ (φ⁻512c2 ∨ 512c2i ∨ 512c2ii) (74–75) | `HIPAA-164-512c-abuse-report` | approximate | The public official p3 is folded into two oracles. The prompt notice becomes one fact. The report gives no formula for (c)(2)(ii), so that branch is left out and the rule is narrower. |
| H28 | φ⁺164.512d, health oversight (77) | `HIPAA-164-512d-health-oversight` | approximate | The overseen party p3 becomes oracles about it, so the link that it is one party is lost. "Some related activity u′ that is u or overseen jointly with u" is split into "u is related" or "joint oversight with a related activity". Two drafts, φ⁺164.512d1 (pp. 76–77), are superseded by this formula. |
| H29 | φ⁺164.512e1i, court orders (78) | `HIPAA-164-512e1i-court-order` | approximate | The order (a past message from a court or tribunal) becomes one fact per kind of sender. |
| H30 | φ⁺164.512e1ii, subpoena with assurances (79) | `HIPAA-164-512e1ii-subpoena-assurances` | approximate | The lawful process and the two assurance macros of (e)(1)(iii)–(iv) (pp. 79–80) each become one fact. |
| H31 | φ⁺164.512e1vi, subpoena with own notice effort (80) | `HIPAA-164-512e1vi-subpoena-own-notice` | approximate | As H30 for the lawful process. The reasonable effort is an oracle. |
| H32 | φ⁺164.512f1i, required by law, to law enforcement (81) | `HIPAA-164-512f1i-required-by-law-leo` | approximate | The report writes ¬φ⁺164.512c1i but defines no (c)(1)(i) formula, so we read it as ¬φ⁺164.512c1. "Required by law" here is a different predicate name from (a)(1)'s "is required by law", so they are separate attributes, as in the report. |
| H33 | φ⁺164.512f1ii, court order, grand jury, administrative request (82) | `HIPAA-164-512f1ii-legal-process-leo` | exact up to flattening | — |
| H34 | φ⁺164.512f2, identify or locate (82–83) | `HIPAA-164-512f2-identify-locate` | approximate | The request (a past message) becomes one fact. The rule has no PHI condition; the eight data classes are listed, as in the report. |
| H35 | φ⁺164.512f3i, crime victim who agrees (83) | `HIPAA-164-512f3i-victim-agrees` | approximate | The request and the victim's agreement each become one fact. |
| H36 | φ⁺164.512f3ii, crime victim who cannot agree (84) | `HIPAA-164-512f3ii-victim-emergency` | approximate | As H35 for the request. The representations and the belief are oracles. |
| H37 | φ⁺164.512(f)(5), crime on the premises (85) | `HIPAA-164-512f5-crime-on-premises` | exact up to flattening | The belief is an oracle. |
| H38 | φ⁺164.512f6 = 512f6i ∧ φ⁻512f6ii, emergency care (85) | `HIPAA-164-512f6-emergency-crime-alert` | exact up to flattening | — |
| H39 | φ⁺164.512g1, coroners and medical examiners (86) | `HIPAA-164-512g1-coroner` | exact up to flattening | — |
| H40 | φ⁺164.512g2, funeral directors (86) | `HIPAA-164-512g2-funeral-director` | approximate | "The individual dies within a reasonable time c" (a future event) becomes one fact. |
| H41 | φ⁺164.512h, organ donation (87) | `HIPAA-164-512h-organ-donation` | exact up to flattening | — |
| H42 | φ⁺164.512i1, research on decedents (88) | `HIPAA-164-512i1-research` | approximate | The waiver approval (a message from an IRB or privacy board, with the conditions on pp. 88–90) becomes one fact per kind of board. The report's constraint on who may sit on a privacy board (p. 88) is not modelled. |
| H43 | φ⁺164.512j1i, serious threats (91) | `HIPAA-164-512j1i-serious-threat` | exact up to flattening | — |
| H44 | φ⁺164.512j1iiA = core ∧ φ⁻512j2i ∧ φ⁻512j2ii ∧ φ⁻512j3, admitted violent crime (91–93) | `HIPAA-164-512j1iiA-admitted-crime` | approximate | The admission (a past message) becomes one fact, and "the datum comes from that statement" becomes one data class. The report marks the law enforcement recipient with "???": the text does not name the recipient, and the authors chose law enforcement. We follow them. |
| H45 | φ⁺164.512j1iiB, escape from custody (92) | `HIPAA-164-512j1iiB-escaped-custody` | exact up to flattening | The same "???" recipient as H44. |
| H46 | φ⁺164.512k1i, Armed Forces (93) | `HIPAA-164-512k1i-armed-forces` | approximate | The military authority p3 is lost: its three conditions become three oracles. |
| H47 | φ⁺164.512k1ii, separation from service (94) | `HIPAA-164-512k1ii-veterans-separation` | approximate | "Was once a member of the Armed Forces" (◇, checked on the page image) becomes one fact. |
| H48 | φ⁺164.512k1iii, VA components (94) | `HIPAA-164-512k1iii-dva-components` | exact up to flattening | — |
| H49 | φ⁺164.512k1iv, foreign military (95) | `HIPAA-164-512k1iv-foreign-military` | approximate | As H46. |
| H50 | φ⁺164.512k2, national security (95) | `HIPAA-164-512k2-national-security` | exact up to flattening | — |
| H51 | φ⁺164.512k3, protective services (95) | `HIPAA-164-512k3-protective-services` | approximate | The protected person p3 is lost. |
| H52 | φ⁺164.512k4, State Department (96) | `HIPAA-164-512k4-state-department` | exact up to flattening | The datum is "medical suitability", not PHI, as in the report. |
| H53 | φ⁺164.512k5i, correctional institutions (96–97) | `HIPAA-164-512k5i-correctional` | exact up to flattening | The six representations are joined by AND, as in the report (the regulation's list ends with "and"). |
| H54 | φ⁺164.512k6i, government health plans (97) | `HIPAA-164-512k6i-benefits-plan` | exact up to flattening | The sender is a health plan; there is no covered-entity condition, as in the report. |
| H55 | φ⁺164.512k6ii, benefit programs (98) | `HIPAA-164-512k6ii-benefits-coordination` | approximate | The two programs p3 and p4 are lost. |
| H56 | φ⁺164.512l, workers' compensation (98) | `HIPAA-164-512l-workers-compensation` | exact up to flattening | — |
| H57 | φ⁺164.514e1 with ϕ164.514e2 and ϕ164.514e3, limited data sets (104–105) | `HIPAA-164-514e-limited-data-set` | approximate | The 17 conditions of (e)(2) (no names, restricted addresses, 16 kinds of identifier left out) become one data class, so that each pair stays under 64 attributes. The data use agreement (a past message, p. 106) becomes one fact. |
| H58 | φ⁺164.514f1, fundraising (107) | `HIPAA-164-514f1-fundraising` | exact up to flattening | The report defines (f)(2) as a separate macro, ϕ164.514f2, and does not join it to (f)(1). We follow the formula as written. |

How each law combines its norms (pp. 17 and 28):
- a transmission is lawful when one positive norm and every negative norm hold;
- GLBA has an implicit "always" positive norm;
- under HIPAA, anything not permitted is unlawful.

These are default decisions, not rules. The thesis compares only explicit Permit rules against explicit Deny rules.

### How the HIPAA labels are used

**Used inside a rule (22).** 502e1i, 502e1iiA, 502e1iiB, 502e1iiC (in H13); 510a1ii, 510a2, 510a3i, 510a3ii (H17); 510b4, 510b2, 510b3 (H20); 512a1 (H21); 512c1, 512c2, 512c2i (H27, and 512c1 again in H32); the two drafts of 512d1 (superseded by H28); 512f6i, 512f6ii (H38); the core of 512j1iiA, 512j2i, 512j2ii, 512j3 (H44). 512c2 and 512f6ii are also in H21, and 512b1ii (H23) is also in H32.

**Not encoded (27).**

| Formulas (pages) | Why |
|---|---|
| φ⁻164.502b and φ⁻164.502b1, with the exceptions φ⁺164.502b2i–b2vi (32–35) | A negative norm (minimum necessary) and its exceptions. |
| φ⁻164.502g3iiB (44) | A negative norm. |
| φ⁻164.508a2, with φ⁺164.508a2iB, a2iC and a2ii (56) | A negative norm (psychotherapy notes) and its exceptions. |
| φ⁻164.508a3i, with φ⁺164.508a3iA and a3iB (57) | A negative norm (marketing) and its exceptions. |
| φ⁻164.514g (108) | A negative norm. |
| φ⁻164.524b2i and b2ii (114–115) | They apply to requests for access, a different kind of message in the top-level formula (p. 28), and they set response deadlines. |
| ϕ164.514b1, b2 and c (99–101) | They define de-identified information. That is a constraint on data classes, not a norm. |
| ϕ164.514d2–d5 (101–103) | They define "believes minimum necessary", which only φ⁻164.502b1 uses. |
| ϕ164.514f2 (107) | A macro the report does not attach to any norm. |

**Why negative norms are not encoded.** The thesis compares a Permit rule from one source with a Deny rule from another. Every GLBA rule here is a Deny rule, so a HIPAA Deny rule would form no eligible pair. They can be added if GLBA positive norms are ever added.

## The §6802(e)(5) reading

The statute, as quoted on report p. 22, allows disclosure "to the extent specifically permitted or required under other provisions of law and in accordance with the Right to Financial Privacy Act", to law enforcement, self-regulatory organisations, or for public-safety investigations.

**The authors' formula joins all five parts with OR.** So either oracle alone ("permitted by other law", or "in accordance with the RFPA") is enough.

**Our stricter variant (G4′)** reads the statute as "(permitted by other law AND in accordance with the RFPA) AND (one of the three recipients or purposes)".

**Which reading is right is a question for the legal reviewer.** Both are in the dataset.

## Two variants of the family

| Variant | Extra assumption | Why |
|---|---|---|
| **literal** | none | Exactly the formulas. The two laws share only the attorney predicate (H15 and G9). |
| **bridged** | If a HIPAA norm permits the disclosure, then `oracle_specifically_permitted_or_required_by_law` is true. In the verifier this is a constraint on valid requests (`validity`). | It models the reading that a HIPAA permission is "permitted under other provisions of law" in the sense of §6802(e)(5). **This assumption is ours and needs the reviewer.** |

## Ground truth (`../../ground_truth/E4_privacylfp_pairs.csv`)

There are 58 HIPAA Permit rules × 6 GLBA Deny rules = 348 pairs per variant, 696 in all. The expected verdicts were written into `build_ground_truth.py` before the run (27 Nov 2026, 3,464 s).

| GLBA Deny rule | literal | bridged |
|---|---|---|
| `GLBA-6802a-notice-core` (ungoverned) | 58 SAT | 58 SAT |
| `GLBA-6802ae-notice-governed` | 58 SAT | **58 UNSAT** |
| `GLBA-6802b1-opt-out-core` (ungoverned) | 58 SAT | 58 SAT |
| `GLBA-6802be-opt-out-governed` | 58 SAT | **58 UNSAT** |
| `GLBA-6802be-opt-out-governed-strict-e5` | 58 SAT | 58 SAT |
| `GLBA-6802d-account-number` | 58 SAT | 58 SAT |
| **Total** | **348 SAT** | **232 SAT, 116 UNSAT** |

**Agreement.** Z3 and our own check agree on all 696 pairs, all 580 SAT witnesses replay (both rules apply), and all 696 match the expected verdicts. On each pair model on its own, the thesis verifier's label is CONFLICTS_PRESENT for the 580 SAT pairs and CROSS_SOURCE_CONFLICT_FREE_WITHIN_SCOPE for the 116 UNSAT pairs.
- **How our check ran.** Our check listed every request for 320 pairs (161 literal, 159 bridged). The other 376 had too many requests to list (from about 2 × 10⁶ up to about 1.4 × 10¹⁹), so it used an exact pruned search over the same domains.
- **Checking the pruned search.** On the 451 pairs where both methods could run (all 131 v1 pairs and the 320 E4 pairs above), it agreed with full enumeration every time (`../../scripts/check_pruned_search.py`, 27 Nov 2026).

## What this shows

These are statements about the transcribed formulas, **not legal conclusions**.

1. **Without a link between the laws, every HIPAA permission overlaps every GLBA denial, even with all eight §6802(e) exceptions.** All 348 literal pairs are SAT. PrivacyLFP leaves "permitted by other law" to an oracle, so nothing in the formulas connects the two laws.
   - In the first E4 draft I expected the governed side to come out UNSAT. That expectation was wrong, and the 58-rule run confirms it.
2. **The bridge removes the overlap for the governed §6802(a) and §6802(b) rules, for all 58 HIPAA rules.** It does not remove it for the ungoverned ones or for §6802(d), which has no §6802(e) exceptions.
3. **The reading of §6802(e)(5) decides the verdict.** Under the stricter reading, all 58 pairs stay SAT even with the bridge, because the RFPA condition is not implied. This is the same kind of effect as the thesis's governed and ungoverned v1 families: a translation choice flips SAT to UNSAT.
4. **Tool limit.** The family needs 305 attributes, nearly five times the 64 the thesis importer and verifier accept. One pair alone can need 63. The family only fits by splitting it into nine files and checking each pair in its own model.

## For the reviewer and a second checker

**For the legal reviewer:**
1. Is the bridge right? Does a HIPAA permission count as "specifically permitted … under other provisions of law"?
2. Which reading of §6802(e)(5) is right, the authors' OR or the stricter one?
3. Should HIPAA's "law enforcement official" count as GLBA's "law enforcement agency"? We did not link them.
4. Should HIPAA consent (§164.506(b)) count as GLBA consent (§6802(e)(2))? We did not link them.
5. Should HIPAA's own "permitted by other law" and "required by law" oracles (for example H14 and H21) be the same as GLBA's "specifically permitted or required under other provisions of law"? We did not link them, because the report names them differently. Linking them would make the pairs of those HIPAA rules with the two governed GLBA rules UNSAT even in the literal variant.

**For a second checker:** check each row of the fidelity table (G1–G18, H1–H58) against the report pages given, and the "How the HIPAA labels are used" lists against the report's labels.

**Next:** GLBA positive norms, so that HIPAA negative norms can form eligible pairs (see "Why negative norms are not encoded"); and the reviewer's answers to the five questions, each of which can be added as a variant in `build_ground_truth.py`.
