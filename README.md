# Code-Anchored Review Feedback for AI Code Editing: the FileMark Experiment

This repository holds the complete data, code, and paper of a controlled, paired experiment on how
the **format** of a reviewer's feedback changes what generative-AI models **spend** (tokens and, for
hosted models, money and time) and what they get **right** (validated correctness) when editing R
code:

- **CONTROL**: the requested changes delivered as one holistic plain-text list.
- **TREATMENT**: the same changes delivered as the `.feedback.md` export of
  [FileMark](https://marketplace.visualstudio.com/items?itemName=billyl320.filemark), a VS Code /
  VSCodium extension for pull-request-style inline comments on any file. Each comment is anchored
  to the line it concerns and quotes that line.

Both arms are rendered from the same `changes.json`, so they request the same changes in the same
order. A parity assertion at generation time and an audit of every stored prompt confirm it for
every control and treatment pair.

The paper, *Code-Anchored Review Feedback Improves Correctness and Lowers Hosted Editing Cost on
Large R Files*, is accepted for publication in ACM Transactions on Software Engineering and Methodology
(accepted December 2026; the DOI will be added when ACM assigns it). Its revision (R1, November 2026)
corrected two flaws of the original study, moved the analysis to the task level, and added three
experiments. The numbers below come from the revision. The original study
(July 2026, arXiv v1, under the title *Line-Anchored Feedback Cuts Token Costs and Improves
Correctness in AI Code Editing*) is kept in full: its data, its analysis, and its manuscript.

## Headline results (revision, task-level analysis)

Main experiment: 36 tasks in six file-size tiers, seven models, 13 replicates per arm, 6,552 runs.

- The export lengthens the request and shortens the answer. For the typical task, total tokens
  changed by -4.2% to +14.7% across the seven models, while output tokens fell by 14.7% (Claude
  Opus) and 50.5% (Claude Sonnet), almost all of it on files over 100 lines.
- An output token costs five times an input token, so the hosted cost of an edit on files over
  100 lines fell by 20.0% (Opus) and 46.3% (Sonnet) when priced through the API. On small files it
  rose a little.
- Four of the five local models were correct more often, by 9.2 to 30.6 points (24% to 46% of
  their control rates), with the gains on the large files.
- Decomposition experiment: the format carries the effect, not the wording, and mostly the quoted
  code. Misplaced-anchor experiment: a model follows a wrong anchor, and its correctness collapses.
- Every claim is a task-level permutation test with Holm correction. Hierarchical models of the
  individual runs are reported as nominal checks (they reach the same decision in 80 of 89
  comparisons).

Why these numbers differ from the July ones: the original analysis used run-level tests on local
prompts that Ollama's default 4,096-token context window had truncated, and a scorer that read only
the first code block of a response. The revision re-ran every damaged local cell (4,836 runs) with
a 32,768-token window, re-scored every response under a strict and a lenient rule, and made the
task the unit of inference. No original file was deleted or changed: `results/MANIFEST_pre_r1.sha256`
lists every pre-revision file with its checksum, and `docs/REVISION_LOG.md` records every step of the
revision, in order, with counts and checksums.

## Design in one paragraph

36 template-generated base-R tasks across six file-size tiers (under 10 to 1,000 or more lines),
seven models, both arms, 13 replicates, fully paired (each task, replicate, and model runs under
both arms with the same seed). Small tiers (T1 to T3) use a full-rewrite output contract; large tiers
(T4 to T6) use an edit-block contract (the model returns `SEARCH`/`REPLACE` blocks of its own
choosing, applied by exact unique match). An exploratory function-patch contract (the model returns
whole corrected functions and the harness splices them in by name) covers the same T4 to T6 cells
(paper Appendix E). Every generated script executes in a sandbox and is graded by a task-specific
validator. The revision added, on the 18 large tasks with 3 replicates per arm, a decomposition
experiment (four arms that cross the feedback's wording with its format), a misplaced-anchor
experiment (three arms that move each anchor and its quoted line to the wrong place), and a
contract-control experiment (both main arms under the other output contract on T1 to T4), all
designed and committed before they ran (`docs/REVISION_EXPERIMENTS.md`). In total: 9,828 original
runs (June 25 to July 7, 2026), 4,836 re-runs, 3,654 new-arm runs, and a 72-call hosted drift check
(October 9 to 14, 2026), every one stored with its prompt and raw response.

## Models

| Model | Access | Version |
|---|---|---|
| Claude Sonnet | Claude Code CLI (hosted) | `claude-sonnet-5` (audited) |
| Claude Opus | Claude Code CLI (hosted) | `claude-opus-4-8` (audited) |
| qwen3-coder:30b, qwen2.5-coder:14b, gemma3:27b, gemma4:26b, llama3.1:latest | Ollama (local, default quantized weights) | pinned Ollama tags |

Hosted models are called by alias; the resolved model ID of every hosted response is recorded in
its `response_raw.txt` and audited post hoc (`R/audit_versions.R`, `results/version_audit.csv`).
142 early runs that resolved to `claude-sonnet-4-6` were re-executed on `claude-sonnet-5`; the
superseded originals are preserved in `results/results_claude_sonnet46.csv` and
`results/runs_sonnet46/` and feed the paper's version-sensitivity note.

## Layout

```
templates/    parameterized task templates (the generators)
tasks/        generated, committed task instances (seed.R, changes.json, both arm inputs)
R/            generation, harness, scoring, power, analysis, figures, audits (original study and revision)
results/      one directory per run (prompt, raw response, extracted code, candidate script):
              runs/ for the original study, runs_r1/ for the re-runs and the new arms; per-run CSVs,
              statistics, plots, audits, and the run accounting
docs/         EDITBLOCK_VALIDATION.md (edit-block grammar, applier semantics, re-run recipe);
              REVISION_R1.md and REVISION_EXPERIMENTS.md (the revision's plans, committed before the
              runs); REVISION_LOG.md (append-only log of every revision step, with checksums)
logs/         live harness stdout for every batch (timestamps, rate-limit stops, resumes)
paper/        main.tex: the revised paper in the IEEE format of the arXiv preprint, generated from the
              manuscript source by paper/tosem/revision_r1/tools/make_arxiv.py; arxiv_v1/: the July paper;
              tosem/: the manuscript in ACM format, the July 2026 version and the revision; citation_audit.md
old_feedback/ FileMark .feedback.md review exports of every round in which the author reviewed a
              draft of the paper, with README.md as the index: the manuscript was edited with the
              tool under study
```

## Key data files

Original study:

| File | Contents |
|---|---|
| `results/results_main_agentic.csv` | The main experiment as first analyzed (6,552 rows): T1 to T3 full rewrite, T4 to T6 edit blocks |
| `results/results_local.csv`, `results/results_claude.csv` | Raw per-wave data: T1 to T3 plus the exploratory function-patch T4 to T6 wave |
| `results/results_local_editblock.csv`, `results/results_claude_editblock.csv` | The edit-block T4 to T6 wave |
| `results/results_claude_sonnet46.csv`, `results/runs_sonnet46/` | Superseded Sonnet 4.6 responses (version re-run) |
| `results/stats_*.csv`, `results/stats_models.txt` | The tables and statistics of the original paper (regenerable) |
| `results/version_audit.csv`, `results/version_audit_report.txt` | Resolved model ID per hosted run and integrity checks |

Revision R1:

| File | Contents |
|---|---|
| `results/results_main_agentic_r1.csv`, `results/results_patch_r1.csv` | The corrected data: original rows of the undamaged cells with the re-run rows of the damaged ones |
| `results/rescore_*.csv` | Strict re-score (reproduces every recorded outcome) and lenient re-score of every response |
| `results/runs_r1/` | Every revision run: `__ctx32k` re-runs and the new arms (`fb_list`, `fb_quote`, `fb_lines`, `ci_export`, `off5`, `caller`, `symptom`, contract control) |
| `results/clustered/` | Task-level analysis: sign-flip and Wilcoxon tests, cluster-bootstrap intervals, Holm-adjusted p-values |
| `results/token_estimands/` | Typical-task and aggregate changes in tokens, cost, and time, with both tests |
| `results/tokens_cost/` | Token classes, both hosted cost views, latency, and the tokenizer sensitivity |
| `results/new_arms/` | Decomposition, misplaced-anchor, and contract-control analyses (cells, contrasts, descriptive comparisons) |
| `results/hierarchical_freq/` | Hierarchical models of the individual runs and their agreement with the task-level decisions |
| `results/interaction_checks/`, `results/power/`, `results/scale/` | Tier-effect tests; intraclass correlations and minimum detectable effects; skewness on the raw and log scale |
| `results/collateral/`, `results/failure_taxonomy/`, `results/case_sonnet.csv` | Collateral-damage check, failure causes, and the Claude Sonnet case analysis |
| `results/prompt_example/`, `results/plots_r1/` | The prompt pair printed in the paper and the revision's figures |
| `results/run_accounting.md`, `results/MANIFEST_pre_r1.sha256` | Reconciliation of every wave and the checksums of every pre-revision file |

Row schema (`results_*.csv`): `run_id, timestamp, model, provider, arm, task_id, template_id,
task_type, tier, output_mode, rep, run_status (error / runs_fail / correct), reason, n_pass,
n_total, score, constraint_ok, constraint_reason, out_tokens, prompt_tokens, total_tokens,
time_sec, call_ok`.

## Requirements

- R 4.5 or later (the analysis is base R only, no ggplot2 or tidyverse; the revision's hierarchical
  checks use lme4, pbkrtest, and clubSandwich)
- [Ollama](https://ollama.com) with the five local models pulled (see `R/config.R`)
- The `claude` CLI (Claude Code), authenticated, only for re-running hosted cells
- `curl`; a LaTeX toolchain (`pdflatex`, `bibtex`) for the paper

## Reproduce

The analyses and the paper reproduce **without any model calls** from the committed data.

Original study:

```bash
Rscript R/build_agentic_main.R                                # composite main dataset
Rscript R/analyze.R results/results_main_agentic.csv          # main stats tables
Rscript R/figures.R results/results_main_agentic.csv          # figures
Rscript R/compare_editblock.R                                 # contract comparison + version note
Rscript R/appendix_patch_stats.R                              # function-patch tables
Rscript R/audit_versions.R                                    # model-version audit
```

Revision R1 (each step verifies the pre-revision manifest and writes only new files):

```bash
bash R/r1_after_rerun.sh                 # corrected datasets, re-scoring, task-level analysis, power,
                                         # tokens and cost, failure taxonomy, collateral damage, accounting
Rscript R/analyze_new_arms.R             # decomposition, misplaced anchors, contract control
Rscript R/token_estimands.R              # typical-task and aggregate token estimands
Rscript R/analyze_hierarchical_freq.R    # hierarchical checks
Rscript R/interaction_checks.R           # tier-effect tests
Rscript R/figures_r1.R                   # the revision's figures
Rscript R/paper_numbers_r1.R             # every number the paper states, by block, for the ledger check
( cd paper && pdflatex main && bibtex main && pdflatex main && pdflatex main )
```

To re-run the experiment itself (long; every step is resumable and lockfile-guarded):

```bash
Rscript R/gen_tasks.R                       # regenerate task instances (deterministic)
Rscript R/harness.R --pilot                 # pilot
Rscript R/power.R                           # power analysis
Rscript R/harness.R --full --reps 13        # T1-T6 function-patch wave (exploratory appendix)
Rscript R/harness.R --full --reps 13 --contract editblock \
        --tasks <t4..t6 ids> --out results/results_local_editblock.csv   # edit-block wave
bash R/run_rerun_ctx32k.sh                  # the revision's re-run with a 32,768-token window
bash R/run_local_r1.sh; bash R/run_claude_r1.sh   # the revision's new arms (local, then hosted)
```

Useful harness flags: `--models a,b`, `--tasks t4_lib_01,...`, `--order model|balanced`,
`--max-calls N` (budget-limited batches), `--contract patch|editblock`, `--out CSV`.
See `docs/EDITBLOCK_VALIDATION.md` for the edit-block recipe and `docs/REVISION_R1.md` for the
re-run recipe.

## The paper was reviewed with FileMark

Every draft of the paper was reviewed by the author in FileMark: comments anchored to lines of the
LaTeX source, exported as `.feedback.md`, and handed to an AI assistant (Claude, through Claude
Code) that applied them and recorded how each was resolved. `old_feedback/README.md` indexes the
exports round by round, for the original paper, the July 2026 manuscript, and its revision.

## Provenance notes

- Raw prompt and response artifacts are committed verbatim. Treatment prompts embed FileMark's
  `File:` header, which contains the author's local absolute paths; this is intentional and
  disclosed rather than rewritten.
- `logs/` contains the unedited harness stdout of every batch, including rate-limit stops and
  resumptions, so the run history is auditable end to end.
- The revision never deleted or overwrote an original file. `sha256sum -c results/MANIFEST_pre_r1.sha256`
  verifies every pre-revision file, and every revision step is logged in `docs/REVISION_LOG.md`.
- The talk slides for this work are not distributed in this repository.

## Citation

Paper: *Code-Anchored Review Feedback Improves Correctness and Lowers Hosted Editing Cost on Large
R Files*, William Franz Lamberti, accepted for publication in ACM Transactions on Software Engineering and
Methodology, 2027 (DOI to follow). Preprint: arXiv:2607.12713 [cs.SE],
https://doi.org/10.48550/arXiv.2607.12713 (version 1 carries the earlier title; `paper/main.pdf` is
the revised text in the same format).

```bibtex
@misc{lamberti_codeanchored_2026,
  author        = {Lamberti, William Franz},
  title         = {Code-Anchored Review Feedback Improves Correctness and Lowers
                   Hosted Editing Cost on Large R Files},
  year          = {2026},
  eprint        = {2607.12713},
  archivePrefix = {arXiv},
  primaryClass  = {cs.SE},
  doi           = {10.48550/arXiv.2607.12713},
  note          = {Accepted for publication in ACM Transactions on Software Engineering and Methodology, to appear 2027}
}
```

## License

MIT, see [LICENSE](LICENSE).
