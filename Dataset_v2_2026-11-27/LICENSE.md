# Licences (draft: not final until the researcher, supervisor and PSUT agree)

| Files | Licence | Notes |
|---|---|---|
| `part2_regulatory_extension/`, `ground_truth/`, `DATASHEET.md` (Part 1 itself is in `../data/policies/`) | **Proposed: CC BY 4.0** (https://creativecommons.org/licenses/by/4.0/) | Our own work. The repository currently ships Part 1 under MIT; the choice between MIT and CC BY 4.0 is still open. Add the full legal code before release. |
| `scripts/build_ground_truth.py` | MIT (as in the thesis repository) | Our own code. |
| `part2_regulatory_extension/E4_privacylfp/`, `scripts/make_e4_xacml.py` | **Proposed: CC BY 4.0** for the data, MIT for the script (our own encoding) | The rules are our transcription of formulas published by DeYoung et al. (CMU-CyLab-10-007 and WPES 2010), which we cite. The table rewords the sources and cites pages; the only quotation is a short passage of US statute text, which is public. **Neither PDF is included** (the report is "In Copyright", the paper © 2010 ACM). |

## Regulatory texts in Parts 1 and 2

The dataset holds clause numbers and short paraphrases, not full legal texts.

| Source | What the dataset holds |
|---|---|
| EU law (GDPR, AMLD/AMLR, DORA) | Clause IDs and paraphrases. Short quotes with attribution are probably allowed under Decision 2011/833/EU, but **check the EUR-Lex legal notice** before quoting. |
| NIST SP 800-63B | Clause IDs and paraphrases. NIST says its SP publications are not subject to US copyright, and asks for attribution. |
| PCI DSS | **Requirement numbers and our own paraphrase only.** The standard is "All Rights Reserved". |
| SOX and other US statutes | Public works; cited by section. |

## Not included

The thesis repository's `data/policies/` also holds Continue-A, KMarket and GEYSERS. Those files come from other projects and their licences are unclear, so they are not part of this dataset.
