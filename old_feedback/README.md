# Review exports: how the manuscript was edited

Every draft of the paper was reviewed by the author in [FileMark](https://marketplace.visualstudio.com/items?itemName=billyl320.filemark), the tool under study. The author reads the draft, records comments anchored to lines of the LaTeX source (sometimes with a quoted span), and exports them as a `.feedback.md` file. That export is handed to an AI assistant (Claude, through Claude Code) with the request to apply the comments; the assistant applies each one, runs the manuscript checkers, and records how every comment was resolved. The author's own hand edits to the source precede each round and are committed separately, before the round is applied. The exports are kept here unchanged, so the process can be followed round by round. Line numbers inside an export refer to the source file at the time of export, which the file's header names. Two files carry no round number, `main.feedback.md` and `REVISION_EXPERIMENTS.feedback.md`: each is a later export of comments already archived under a numbered name, identical to it apart from the export time, and is kept so that every export the author made is here.

## Revision R1 of the manuscript (`tosem_main_r1.tex`, October to November 2026)

The manuscript as revised after the reviewers' reports. `paper/tosem/revision_r1/` holds the source and the PDF.

| Export | Date | Reviewed file | Comments | What the round changed |
|---|---|---|---|---|
| `tosem_main_r1.feedback_1.md` | 2026-10-22 | `tosem_main_r1.tex` | 27 | statistical methods appendix, hierarchical robustness check, decision language (evidence to reject or not), table and appendix renumbering |
| `tosem_main_r1.feedback_2.md` | 2026-10-23 | `tosem_main_r1.tex` | 26 | formal null and alternative hypotheses before every test, frequentist hierarchical check with assumption checks, interaction-test checks |
| `tosem_main_r1.feedback_3.md` | 2026-10-28 | `tosem_main_r1.tex` | 23 | new title, total tokens and hosted cost as the efficiency outcome, both token estimands, permutation test of the tier effect, negative-binomial count model, sections in timeline order |
| `tosem_main_r1.feedback_4.md` | 2026-10-31 | `tosem_main_r1.tex` | 14 | Design and Results each split into main experiment and revision experiments, high-level results prose, cost-component, anchor, and contrast tables, Claude Sonnet as the representative diagnostic model, length pass |
| `tosem_main_r1.feedback_5.md` | 2026-11-05 | `tosem_main_r1.tex` | 14 | terms defined at first use, one general statement of the hypotheses, arms table with output contracts, color-coded anchor table, tier-group table as a portrait panel table, Discussion and appendix clarifications |
| `tosem_main_r1.feedback_6.md` | 2026-11-07 | `tosem_main_r1.tex` | 1 | a source for the output-token sentence of the Introduction, then an adversarial read of the whole paper, a re-verification of every reference, and a check of the response letter against the revised text |
| `tosem_main_r1.feedback_7.md` | 2026-11-12 | `tosem_main_r1.tex` | 9 | the three hypothesis families stated once as numbered displays and referred to by number from every Results subsection, the June power calculation named and set aside, the Discussion freed of result numbers |
| `tosem_main_r1.feedback_8.md` | 2026-11-13 | `tosem_main_r1.tex` | 3 | the sizing calculation's component moved to the power appendix with the design section reworked, gamma for the ratio of the arms' totals, the aggregate change defined once |
| `tosem_main_r1.feedback_9.md` | 2026-11-14 | `tosem_main_r1.tex` | 1 | the Aider aside removed from the output-contract section, the format's citation kept |
| `tosem_main_r1.feedback_10.md` | 2026-12-18 | `tosem_main_r1.tex` | 1 | the final version after acceptance: the simulated reviewer stated in the Discussion and in Section 5, the timeline figure's December 2026 entry and its pilot wording |

## The July 2026 manuscript (`tosem_main_hai.tex`)

The version the reviewers read. `paper/tosem/submitted/` holds the source and the PDF.

| Export | Date | Reviewed file | Comments | What the round changed |
|---|---|---|---|---|
| `tosem_main_hai.feedback_1.md` | 2026-07-24 | `tosem_main_hai.tex` | 10 | the human-AI collaboration framing stated in the first sentence and wherever the text connects to it, and the author's own hand edits noted for the assistant |

## Original paper (`main.tex`, arXiv v1, July 2026)

The IEEE-format paper of the original study (`paper/arxiv_v1/`). Its rounds, in the commit history of this repository, covered the efficiency-first framing, voice and structure, the contract swap that made the edit-block wave the main experiment, terminology and figure audits, the citations for the statistics, the definitions of AI and GAI, the task-distinctness audit, the padding appendix, and the removal of causal language.

| Export | Date | Reviewed file | Comments |
|---|---|---|---|
| `main.feedback_1.md` | 2026-07-03 | `main.tex` | 3 |
| `main.feedback_2.md` | 2026-07-03 | `main.tex` | 5 |
| `main.feedback3.md` | 2026-07-04 | `main.tex` | 11 |
| `main.feedback_3.md` | 2026-07-06 | `main.tex` | 14 |
| `main.feedback_4.md` | 2026-07-09 | `main.tex` | 3 |
| `main.feedback_5.md` | 2026-07-09 | `main.tex` | 14 |
| `main.feedback_6.md` | 2026-07-10 | `main.tex` | 4 |
| `main.feedback_7.md` | 2026-07-11 | `main.tex` | 5 |
| `main.feedback_8.md` | 2026-07-11 | `main.tex` | 8 |
| `main.feedback_9.md` | 2026-07-12 | `main.tex` | 3 |
| `main.feedback_10.md` | 2026-07-13 | `main.tex` | 1 |
| `main.feedback_11.md` | 2026-07-13 | `main.tex` | 1 |
| `main.feedback_12.md` | 2026-07-14 | `main.tex` | 3 |
| `main.feedback.md` | 2026-07-14 | `main.tex` | 3 |

`main.feedback3.md` is the export of 2026-07-04, named without the underscore of the others. `main.feedback.md` repeats the three comments of `main.feedback_12.md` (sparing emphasis and a high-level opening of the Results), exported again on 2026-07-14 after the round that applied them; no round followed it.

## Other files reviewed the same way

Figures, TikZ diagrams, configuration, a task seed, and the revision's experiment plan were reviewed with the same tool.

| Export | Date | Reviewed file | Comments |
|---|---|---|---|
| `REVISION_EXPERIMENTS.feedback_1.md` | 2026-10-09 | `REVISION_EXPERIMENTS.md` | 1 |
| `REVISION_EXPERIMENTS.feedback.md` | 2026-10-10 | `REVISION_EXPERIMENTS.md` | 1 |
| `config.feedback_1.md` | 2026-07-13 | `config.R` | 1 |
| `diagnostics_tokens.feedback_1.md` | 2026-07-13 | `diagnostics_tokens.R` | 1 |
| `figures.feedback_1.md` | 2026-07-03 | `figures.R` | 4 |
| `figures.feedback_2.md` | 2026-07-10 | `figures.R` | 1 |
| `figures.feedback_3.md` | 2026-07-11 | `figures.R` | 3 |
| `figures.feedback_4.md` | 2026-07-11 | `figures.R` | 3 |
| `t6_lib_01_seed.feedback_1.md` | 2026-07-13 | `seed.R` | 1 |
| `tikz_generator.feedback_1.md` | 2026-07-11 | `tikz_generator.tex` | 1 |
| `tikz_generator.feedback_2.md` | 2026-07-11 | `tikz_generator.tex` | 1 |
| `tikz_generator.feedback_3.md` | 2026-07-12 | `tikz_generator.tex` | 1 |
| `tikz_scoring.feedback_1.md` | 2026-07-09 | `tikz_scoring.tex` | 1 |
| `tikz_scoring.feedback_2.md` | 2026-07-10 | `tikz_scoring.tex` | 1 |
| `tikz_scoring.feedback_3.md` | 2026-07-11 | `tikz_scoring.tex` | 1 |
| `tikz_scoring.feedback_4.md` | 2026-07-11 | `tikz_scoring.tex` | 1 |
| `tikz_workflow.feedback_1.md` | 2026-07-03 | `tikz_workflow.tex` | 1 |
| `tikz_workflow.feedback_2.md` | 2026-07-03 | `tikz_workflow.tex` | 1 |
| `tikz_workflow.feedback_3.md` | 2026-07-10 | `tikz_workflow.tex` | 1 |
| `tikz_workflow.feedback_4.md` | 2026-07-11 | `tikz_workflow.tex` | 1 |
| `tikz_workflow.feedback_5.md` | 2026-07-11 | `tikz_workflow.tex` | 1 |

`REVISION_EXPERIMENTS.feedback.md` repeats the one comment of `REVISION_EXPERIMENTS.feedback_1.md`, which asked whether the drift check described in the design document had been run, exported again on 2026-10-10 after the document had been corrected to say that it was planned.
