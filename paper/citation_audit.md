# Citation audit — paper/main.bib

Date: 2026-07-06. Method: every bibliography entry independently verified against authoritative
records (publisher pages, DOI resolvers, ACM/IEEE digital libraries, ACL Anthology, Crossref,
OpenReview/proceedings pages, live URLs) by a fan-out of 19 verification agents, one per entry.

**Result: 19/19 VERIFIED. No fabricated references. No field discrepancies requiring correction.**

| Key | Verdict | Authoritative source checked |
|---|---|---|
| bacchelli_expectations_2013 | VERIFIED | ACM DL + IEEE DOI 10.1109/ICSE.2013.6606617 |
| tufano_using_2022 | VERIFIED | ACM DL 10.1145/3510003.3510621; ICSE'22 program |
| li_automating_2022 | VERIFIED | dblp; ACM DL 10.1145/3540250.3549081 |
| xia_automated_2023 | VERIFIED | Illinois Experts; ICSE 2023 program |
| barke_grounded_2023 | VERIFIED | Crossref 10.1145/3586030 |
| vaithilingam_expectation_2022 | VERIFIED | ACM DL 10.1145/3491101.3519665 |
| jimenez_swebench_2024 | VERIFIED | ICLR 2024 proceedings; OpenReview |
| liu_is_2023 | VERIFIED | OpenReview (NeurIPS 2023 spotlight) |
| wei_chainofthought_2022 | VERIFIED | NeurIPS 2022 proceedings; dblp |
| schwartz_green_2020 | VERIFIED | CACM 63(12) via DOI 10.1145/3381831 |
| strubell_energy_2019 | VERIFIED | ACL Anthology P19-1355 |
| luccioni_power_2024 | VERIFIED | ACM DL 10.1145/3630106.3658542; FAccT 2024 proceedings |
| wilcoxon_individual_1945 | VERIFIED | Crossref/JSTOR 10.2307/3001968 |
| mcnemar_note_1947 | VERIFIED | Springer 10.1007/BF02295996 |
| holm_simple_1979 | VERIFIED | Semantic Scholar + corroborating bibliographic sources |
| shadish_experimental_2002 | VERIFIED | Publisher/bibliographic records |
| gundersen_state_2018 | VERIFIED | AAAI paper page + OJS citation record |
| lamberti_filemark_2026 | VERIFIED | Live VS Code Marketplace listing (fetched) |
| rcore_r_2025 | VERIFIED | https://www.R-project.org/ (live) |

Cosmetic notes (not corrected — both forms acceptable): ICSE'23 title casing "Pre-trained" vs
"Pre-Trained"; SWE-bench official casing "Real-world Github"; optional fuller author first names
for liu_is_2023. Raw per-entry verification details are preserved in the session workflow journal.

**Addendum 2026-07-10 (round 6):** entry 20 `bhattacharyya_statistical_1977`
(Bhattacharyya & Johnson, *Statistical Concepts and Methods*, John Wiley & Sons, New York,
1977) VERIFIED against the Wiley product page (ISBN 9780471072041), WorldCat (OCLC 2597235),
and the Internet Archive scan. Added per author request as the ANOVA reference.

**Addendum 2026-07-11 (round 7):** entry 21 `lamberti_ai_policy_2024` (Lamberti,
*Artificial Intelligence Policy Framework for Institutions*, arXiv:2412.02834, 2024, cs.CY)
VERIFIED against the arXiv landing page and the full PDF (title page inspected; author,
year, ID confirmed). Added as the source of the paper's AI/GAI definitions.

**Addendum 2026-07-11 (round 8):** entry 22 `liang_survey_2024` (Liang, Yang & Myers,
*A Large-Scale Survey on the Usability of AI Programming Assistants: Successes and
Challenges*, ICSE 2024) VERIFIED against the ACM Digital Library (DOI 10.1145/3597503.3608128),
the ICSE 2024 research-track program, and arXiv:2303.17125. Added as the adoption citation for
the paper's opening claim.

**Addendum 2026-07-13 (round 11):** entry 23 `jaccard_distribution_1912` (Paul Jaccard,
*The Distribution of the Flora in the Alpine Zone*, New Phytologist 11(2):37--50, 1912)
VERIFIED against Wiley Online Library (DOI 10.1111/j.1469-8137.1912.tb05611.x), the NASA ADS
record (1912NewPh..11...37J), and corroborating bibliographic databases. Added as the source
of the Jaccard similarity index used in the Appendix D task-distinctness audit.

**Addendum 2026-07-13 (round 12):** entry swap. `shadish_experimental_2002` RETIRED together
with the paper's causal-inference framing (no longer cited). New entry `montgomery_design_2020`
(Douglas C. Montgomery, *Design and Analysis of Experiments*, 10th ed., John Wiley & Sons, 2020)
VERIFIED against the Wiley product page (9781119492443) and VitalSource (copyright 2020).
Cited as the experimental-design framing of the renamed Design Safeguards subsection.

**Addendum 2026-10-09 (revision R1 of TOSEM-2026-0909, metadata only):** the revision cites
`filemark_tosem/main_r1.bib`, a copy of `main.bib` (which stays as cited by the submitted
manuscript). Thirteen BibTeX metadata warnings were resolved by adding fields taken from
authoritative records, fetched on this date; no author, title, or year changed.
- `gundersen_state_2018`: pages 1644--1651 (Semantic Scholar record for DOI
  10.1609/aaai.v32i1.11503); publisher Association for the Advancement of Artificial
  Intelligence (Crossref).
- `jimenez_swebench_2024`: publisher OpenReview.net (ICLR proceedings host). ICLR papers have
  no page numbers, so one BibTeX warning remains by design.
- `lamberti_ai_policy_2024`: arXiv preprint recast as `@misc` with eprint 2412.02834 and DOI
  10.48550/arXiv.2412.02834 (arXiv abstract page: title, author, and date 2024-12-03 match).
- `liang_survey_2024`: address Lisbon, Portugal and 13 pages (Crossref: event location and
  pages 1-13).
- `liu_is_2023`: pages 21558--21572, publisher Neural Information Processing Systems
  Foundation, Inc., DOI 10.52202/075280-0943 (Crossref; OpenAlex agrees).
- `strubell_energy_2019`: publisher Association for Computational Linguistics (Crossref).
- `vaithilingam_expectation_2022`: 7 pages (Crossref: pages 1-7).
- `wei_chainofthought_2022`: publisher Neural Information Processing Systems Foundation, Inc.,
  DOI 10.52202/068431-1800 (Crossref: same title, authors, and pages 24824--24837).

**Addendum 2026-10-09 (revision R1, new entries in `main_r1.bib`):** four references added,
each VERIFIED on this date against an authoritative record.
- `clark_language_1973`: Herbert H. Clark, *The Language-as-Fixed-Effect Fallacy: A Critique of
  Language Statistics in Psychological Research*, Journal of Verbal Learning and Verbal Behavior
  12(4):335--359, 1973 (Crossref, DOI 10.1016/S0022-5371(73)80014-3). Cited for treating the
  tasks as a sample to generalize from.
- `hoenig_abuse_2001`: John M. Hoenig and Dennis M. Heisey, *The Abuse of Power: The Pervasive
  Fallacy of Power Calculations for Data Analysis*, The American Statistician 55(1):19--24, 2001
  (Crossref title and subtitle, DOI 10.1198/000313001300339897). Cited for reporting detectable
  effects instead of post hoc power.
- `card_keystroke_1980`: Stuart K. Card, Thomas P. Moran, and Allen Newell, *The Keystroke-Level
  Model for User Performance Time with Interactive Systems*, Communications of the ACM
  23(7):396--410, 1980 (Crossref, DOI 10.1145/358886.358895). The operator times used in the
  Discussion (K = 0.28 s for an average non-secretary typist, a keystroke or button press;
  P = 1.10 s; H = 0.40 s; M = 1.35 s) match the paper's operator table as reproduced, with page
  attribution (p. 399), on the Wikipedia "Keystroke-level model" page; two course pages agree on
  P, H, and M.
- `aider_editformats`: Aider documentation, *Edit formats*,
  https://aider.chat/docs/more/edit-formats.html (fetched 2026-10-09): the "diff" edit format
  "asks the LLM to specify file edits as a series of search/replace blocks", with
  `<<<<<<< SEARCH` / `=======` / `>>>>>>> REPLACE` markers. Cited for the edit-block contract.
