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

**Addendum 2026-10-22 (author's review round 1, Statistical Methods appendix):** ten
references added to `main_r1.bib`, each VERIFIED on this date against its Crossref record
(`api.crossref.org/works/<DOI>`), with the gaps in Crossref filled from the publisher or a
library catalogue as noted.
- `matthews_serial_1990`: J. N. Matthews, D. G. Altman, M. J. Campbell, P. Royston, *Analysis
  of Serial Measurements in Medical Research*, BMJ 300(6719):230--235, 1990 (Crossref, DOI
  10.1136/bmj.300.6719.230). Cited for the two-stage summary-measures analysis.
- `good_permutation_2005`: Phillip I. Good, *Permutation, Parametric and Bootstrap Tests of
  Hypotheses*, 3rd ed., Springer Series in Statistics, Springer, New York, 2005 (Crossref
  title, series, year, ISBN 038720279X, DOI 10.1007/b138696; Crossref lists no author, so
  the author and edition come from library catalogue records and the publisher listing).
  Cited for the sign-flip permutation test.
- `field_bootstrapping_2007`: C. A. Field and A. H. Welsh, *Bootstrapping Clustered Data*,
  Journal of the Royal Statistical Society Series B 69(3):369--390, 2007 (Crossref, DOI
  10.1111/j.1467-9868.2007.00593.x). Cited for the cluster bootstrap.
- `bates_lme4_2015`: Douglas Bates, Martin Maechler, Ben Bolker, Steve Walker, *Fitting
  Linear Mixed-Effects Models Using lme4*, Journal of Statistical Software 67(1):1--48, 2015
  (Crossref, DOI 10.18637/jss.v067.i01; pages from the JSS record and the package's
  citation file). Cited for the mixed-model fitting.
- `chung_nondegenerate_2013`: Yeojin Chung, Sophia Rabe-Hesketh, Vincent Dorie, Andrew
  Gelman, Jingchen Liu, *A Nondegenerate Penalized Likelihood Estimator for Variance
  Parameters in Multilevel Models*, Psychometrika 78(4):685--709, 2013 (Crossref, DOI
  10.1007/s11336-013-9328-2). Cited for blme's penalized (non-singular) fits; blme 1.0.8's
  `blmer` default `cov.prior = wishart` checked with `args(blme::blmer)`.
- `gelman_weakly_2008`: Andrew Gelman, Aleks Jakulin, Maria Grazia Pittau, Yu-Sung Su, *A
  Weakly Informative Default Prior Distribution for Logistic and Other Regression Models*,
  The Annals of Applied Statistics 2(4):1360--1383, 2008 (Crossref, DOI 10.1214/08-AOAS191).
  Cited for the normal(2.5) prior of the diagnostic logistic fits.
- `baayen_mixed_2008`: R. H. Baayen, D. J. Davidson, D. M. Bates, *Mixed-Effects Modeling
  with Crossed Random Effects for Subjects and Items*, Journal of Memory and Language
  59(4):390--412, 2008 (Crossref, DOI 10.1016/j.jml.2007.12.005). Cited for tasks as random
  items.
- `killip_icc_2004`: Shersten Killip, Ziyad Mahfoud, Kevin Pearce, *What Is an Intracluster
  Correlation Coefficient? Crucial Concepts for Primary Care Researchers*, Annals of Family
  Medicine 2(3):204--208, 2004 (Crossref, DOI 10.1370/afm.141; Crossref lists only the
  first author, the full author list is from the journal's article page). Cited for the
  intraclass correlation and design effect.
- `bloom_mde_1995`: Howard S. Bloom, *Minimum Detectable Effects: A Simple Way to Report the
  Statistical Power of Experimental Designs*, Evaluation Review 19(5):547--556, 1995
  (Crossref, DOI 10.1177/0193841X9501900504). Cited for minimum detectable effects.
- `gomila_logistic_2021`: Robin Gomila, *Logistic or Linear? Estimating Causal Effects of
  Experimental Treatments on Binary Outcomes Using Regression Analysis*, Journal of
  Experimental Psychology: General 150(4):700--709, 2021 (Crossref, DOI 10.1037/xge0000920).
  Cited for the linear probability model.

Re-verified the same day (author comment 20 and comment 4):
- `card_keystroke_1980`: the Crossref record matches the bib entry exactly (Communications
  of the ACM 23(7):396--410, 1980, DOI 10.1145/358886.358895). The operator times were
  checked against a second source, David Kieras, *Using the Keystroke-Level Model to
  Estimate Execution Times* (University of Michigan, 1993), which gives K = 0.28 s for an
  average nonsecretarial typist (40 wpm), P = 1.1 s, and H = 0.4 s, as used; M is 1.35 s in
  Card et al. and 1.2 s in Kieras, and Kieras counts a mouse-button press as 0.1 s rather
  than a keystroke. With Kieras's values one anchored comment also takes about 5 s, so the
  estimate stands. The paper now names the typist class exactly ("average non-secretary
  typist, 40 words per minute"). Kieras's guide is not cited in the paper.
- `aider_editformats`: Aider's home page (https://aider.chat/, fetched 2026-10-22) describes
  it as "AI pair programming in your terminal" that commits its changes with git, and its
  repository (https://github.com/Aider-AI/aider) carries the Apache-2.0 license, which
  supports the paper's new definition of Aider as an open-source tool for AI pair
  programming in the terminal.
- References dropped from the reference list because the paper no longer cites them (the
  run-level tests were removed): `mcnemar_note_1947`, `bhattacharyya_statistical_1977`.
  Their entries stay in `main_r1.bib`.


**Addendum 2026-10-23 (author's review round 2):** seven references added to `main_r1.bib`,
each VERIFIED on this date against its Crossref record.
- `thabane_sensitivity_2013`: Thabane et al., *A tutorial on sensitivity analyses in clinical
  trials: the what, why, when and how*, BMC Medical Research Methodology 13:92, 2013 (DOI
  10.1186/1471-2288-13-92). Cited for repeating a test under different assumptions.
- `barr_random_2013`: Barr, Levy, Scheepers, Tily, *Random effects structure for confirmatory
  hypothesis testing: Keep it maximal*, Journal of Memory and Language 68(3):255--278, 2013
  (DOI 10.1016/j.jml.2012.11.001). Cited for keeping the random arm slope.
- `kenward_small_1997`: Kenward and Roger, *Small Sample Inference for Fixed Effects from
  Restricted Maximum Likelihood*, Biometrics 53(3):983--997, 1997 (DOI 10.2307/2533558;
  Crossref gives the first page only, the end page is from the standard citation).
- `halekoh_kenward_2014`: Halekoh and Hojsgaard, *A Kenward-Roger Approximation and Parametric
  Bootstrap Methods for Tests in Linear Mixed Models: The R Package pbkrtest*, Journal of
  Statistical Software 59(9):1--30, 2014 (DOI 10.18637/jss.v059.i09; pages from the package's
  citation file).
- `pustejovsky_small_2018`: Pustejovsky and Tipton, *Small-Sample Methods for Cluster-Robust
  Variance Estimation and Hypothesis Testing in Fixed Effects Models*, Journal of Business &
  Economic Statistics 36(4):672--683, 2018 (DOI 10.1080/07350015.2016.1247004).
- `welch_comparison_1951`: Welch, *On the Comparison of Several Mean Values: An Alternative
  Approach*, Biometrika 38(3-4):330--336, 1951 (DOI 10.1093/biomet/38.3-4.330).
- `kruskal_ranks_1952`: Kruskal and Wallis, *Use of Ranks in One-Criterion Variance Analysis*,
  Journal of the American Statistical Association 47(260):583--621, 1952 (DOI
  10.1080/01621459.1952.10483441).

Also checked: Montgomery's split-plot textbook example (a paper mill, three pulp preparation
methods on whole batches and four cooking temperatures on samples within a batch), which
course notes from Penn State STAT 503 and Purdue STAT 514 reproduce from the book (Section
14.4 of the 8th edition); the paper cites the 10th edition without a section number.
References no longer cited after the switch to the frequentist check: `chung_nondegenerate_2013`
and `gelman_weakly_2008` (entries kept in `main_r1.bib`).

## Addendum 2026-10-28 (FileMark round 3): count models and the transformation

Verified against Crossref metadata (DOI resolves to the record) before being added to
`main_r1.bib` and cited in Appendices A.5 and B.

| Key | Reference | Verified | Used for |
|---|---|---|---|
| box_analysis_1964 | Box, G. E. P. and Cox, D. R. (1964). An Analysis of Transformations. J. R. Stat. Soc. B 26(2):211-243. DOI 10.1111/j.2517-6161.1964.tb00553.x | Crossref | Box-Cox exponent per model (Appendix B) |
| verhoef_quasipoisson_2007 | Ver Hoef, J. M. and Boveng, P. L. (2007). Quasi-Poisson vs. Negative Binomial Regression: How Should We Model Overdispersed Count Data? Ecology 88(11):2766-2772. DOI 10.1890/07-0043.1 | Crossref | Quasi-Poisson backup (Appendix A.5) |
| dunn_randomized_1996 | Dunn, P. K. and Smyth, G. K. (1996). Randomized Quantile Residuals. J. Comput. Graph. Stat. 5(3):236-244. DOI 10.1080/10618600.1996.10474708 | Crossref | Negative-binomial residual diagnostics (Appendix B) |
| hilbe_negative_2011 | Hilbe, J. M. (2011). Negative Binomial Regression, 2nd ed. Cambridge University Press. DOI 10.1017/CBO9780511973420, ISBN 9780521198158 | Crossref | Negative-binomial model and overdispersion (Appendix A.5) |

## Addendum 2026-10-31 (FileMark round 4): pricing and the two estimands

Verified on 2026-10-31 before being added to `main_r1.bib`.

| Key | Reference | Verified | Used for |
|---|---|---|---|
| chen_frugalgpt_2024 | Chen, L., Zaharia, M., and Zou, J. (2024). FrugalGPT: How to Use Large Language Models While Reducing Cost and Improving Performance. Transactions on Machine Learning Research. OpenReview cSimKw5p6R; arXiv:2305.05176 | dblp (journals/tmlr/ChenZ024), ML Anthology; the cost model (prompt cost proportional to prompt length plus generation cost proportional to answer length) read in arXiv v1, pp. 1 and 3 | Introduction (pricing of hosted calls); 2.1.5 (cost via API) |
| anthropic_pricing_2026 | Anthropic (2026). Pricing. Claude Developer Platform documentation, https://platform.claude.com/docs/en/about-claude/pricing, accessed October 31, 2026 | Page read: Opus 4.8 $5/$6.25/$10/$0.50/$25; Sonnet 5 $2/$2.50/$4/$0.20/$10 (footnote: launch price made standard, planned $3/$15 did not occur); Claude 4.7+ tokenizer about 30% more tokens | Introduction; 2.1.5 (prices); Threats (tokenizer) |
| fleming_how_1986 | Fleming, P. J. and Wallace, J. J. (1986). How Not to Lie with Statistics: The Correct Way to Summarize Benchmark Results. CACM 29(3):218-221. DOI 10.1145/5666.5673 | DOI, dblp; abstract: geometric mean for normalized benchmark results | 2.1.7 (typical-task estimand) |
| smith_characterizing_1988 | Smith, J. E. (1988). Characterizing Computer Performance with a Single Number. CACM 31(10):1202-1206. DOI 10.1145/63039.63043 | DOI, dblp; summary measures proportional to total time | 2.1.7 (aggregate estimand) |
| keene_log_1995 | Keene, O. N. (1995). The Log Transformation Is Special. Statistics in Medicine 14(8):811-819. DOI 10.1002/sim.4780140810 | PubMed 7644861, DOI | 2.1.7 (log scale for multiplicative effects) |

## Addendum 2026-11-05 (FileMark round 5): color use

| Key | Reference | Verified | Used for |
|---|---|---|---|
| carr_micromaps_2010 | Carr, D. B. and Pickle, L. W. (2010). Visualizing Data Patterns with Micromaps. Chapman and Hall/CRC. DOI 10.1201/ebk1420075731 | Crossref record (title, authors, publisher, year) on 2026-11-05 | Color choices of the anchor table and the misplaced-anchor figure (few hues, light fills, strong marks, colorblind-safe, the same hue for the same arm across displays) |

## Addendum 2026-11-07 (FileMark round 6): a source for sequential generation, and a full re-check

| Key | Reference | Verified | Used for |
|---|---|---|---|
| kwon_pagedattention_2023 | Kwon, W., Li, Z., Zhuang, S., Sheng, Y., Zheng, L., Yu, C. H., Gonzalez, J., Zhang, H., and Stoica, I. (2023). Efficient Memory Management for Large Language Model Serving with PagedAttention. Proceedings of the 29th Symposium on Operating Systems Principles (SOSP), pp. 611-626, ACM. DOI 10.1145/3600006.3613165 | Crossref record on 2026-11-07 (title, nine authors, container, pages, year, publisher, event location Koblenz) | Introduction: a model generates output tokens one at a time, so they set the time a call takes (the paper describes autoregressive, token-by-token decoding as the memory-bound phase of serving) |

Re-verification of the whole reference list on 2026-11-07, before the resubmission:
- 44 cited entries with a DOI were checked against their Crossref records by script (year, volume,
  pages, first author, author count, title). All match. Crossref gaps that are not errors: first page
  only for wilcoxon_individual_1945 and kenward_small_1997, one author listed for killip_icc_2004
  (the journal page lists three), no pages for gundersen_state_2018 (pages from Semantic Scholar),
  subtitles held in a separate field for hoenig_abuse_2001 and bloom_mde_1995.
- lamberti_ai_policy_2024: the arXiv DOI is registered with DataCite, not Crossref; the DataCite
  record matches (title, author, 2024).
- URL-only entries fetched live: the FileMark marketplace page, Aider's edit-formats page (still
  describes the SEARCH/REPLACE blocks), the Anthropic pricing page, and the R project page answer
  200 with matching titles; OpenReview (chen_frugalgpt_2024, jimenez_swebench_2024) answers with a
  browser check, so those two rest on the dblp and proceedings records noted above.
- Relevance pass over every citation in context: three sentences claimed more than their source
  shows and were reworded (bacchelli_expectations_2013 in the Introduction, twice; luccioni_power_2024
  in the Introduction), and liu_is_2023 was dropped from a Discussion sentence on per-model reporting
  that it does not support (it stays in the Introduction).
- Four entries remain in `main_r1.bib` uncited (mcnemar_note_1947, bhattacharyya_statistical_1977,
  chung_nondegenerate_2013, gelman_weakly_2008), kept as the record of earlier analyses.
