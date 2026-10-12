# Revision R1 new experiments (TOSEM-2026-0909): design document

Status: APPROVED by the author on 2026-10-09 (this commit is the final form; the
only change still allowed is the pre-specified local sensitivity addendum in
Section 7, computed from the corrected re-run before any local new-arm run).
**Nothing in this document has been run yet.** Order: the local new arms start after
the damaged-cell re-run finishes; the hosted (Claude) batches start after that re-run
too (model pinning in `R/config.R` waits for the end of its code freeze), with a
check-in with the author before the first Claude call. (What has run so far is local
only: the context pilot, the original-settings spot check, and the re-run of damaged
cells under `docs/REVISION_R1.md`.) Addendum to
`docs/REVISION_R1.md`; plan: `filemark_tosem/REVISION_PLAN.md`; record:
`docs/REVISION_LOG.md`. Arm inputs are rendered by `R/gen_arms.R` (already committed;
gate 36/36) as new files beside the originals.

Scope (author decision, 2026-10-09): every new arm runs on all seven models (the full
plan, 1,116 hosted calls including the drift check). The five local models are the
confirmatory scope: their control and treatment references are re-run in October
alongside the new arms, so every local contrast is within one period. The Claude
results for the new arms are EXPLORATORY and are reported in an appendix with nominal
p-values, because they are compared with July references (a time gap of about three
months, across a newer Claude Code CLI and changed CLAUDE.md files). They support no
claim in the title, abstract, or conclusion.

## 1. Questions and pre-registered expectations

- **E-A, decomposition (R1.2, R3.1).** The original arms differ in wording
  (`control_item` vs `feedback`, which adds a diagnosis and the exact fix code) and in
  format (holistic list vs FileMark export: line anchor, quoted span, layout). Which
  produces the effects?
  - A1, format at fixed wording (treatment vs `fb_list`): we expect the export to
    reduce output tokens for the frontier models on T4 to T6.
  - A2, wording at fixed format (`fb_list` vs control): we expect the feedback
    wording to reduce tokens and raise correctness, most for the local models.
  - No expectation about which of A1 and A2 is larger.
  - Components (descriptive): `fb_quote` (quoted span only) and `fb_lines` (line
    numbers only) vs `fb_list`. We expect `fb_lines` to add little, because the seed
    is shown without line numbers.
- **E-B, misplaced anchors (R3.4).** We expect each misplaced arm (`off5`, `caller`,
  `symptom`) to lower correctness or raise tokens relative to accurate anchors
  (treatment), with small effects because the comment text names the exact code
  (a limitation, Section 8). Edits to unflawed blocks are recorded as collateral
  damage (descriptive).
- **E-C, contract control (R1.3).** Under the edit-block contract on all six tiers, we
  expect the treatment's token effect still to grow with tier (arm x tier within one
  contract). At T4, the treatment effect under full rewrite vs under edit blocks
  (contract at fixed size) is descriptive.

## 2. Arms

One requested-changes block per arm; everything else in the prompt (instructions,
output contract, full seed) is identical to the original prompts. Example: change 1
of `t4_lib_01` (flaw on seed line 36).

| Arm | Wording | Format | Item 1 as sent |
|---|---|---|---|
| control (original) | control_item | holistic list | `1. Compute group means of y by g (mean, not median).` |
| treatment (original) | feedback | FileMark export, accurate anchor | `## Comment 1 (line 36)` / selected `gm <- tapply(d$y, d$g, median)       # [block 3]` / `This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).` |
| `fb_list` | feedback | holistic list | `1. This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).` |
| `ci_export` | control_item | FileMark export, accurate anchor | `## Comment 1 (line 36)` / selected `gm <- tapply(...)` / `Compute group means of y by g (mean, not median).` |
| `fb_lines` | feedback | list + line number | `1. At line 36: This should report group MEANS, ...` |
| `fb_quote` | feedback | list + quoted span | ``1. In `gm <- tapply(d$y, d$g, median)       # [block 3]`: This should report ...`` |
| `off5` | feedback | export, anchor 5 lines off | `## Comment 1 (line 41)` / selected `analyze_block_4 <- function(d) {` |
| `caller` | feedback | export, anchor on the driver call | `## Comment 1 (line 167)` / selected `res_3 <- analyze_block_3(d)` |
| `symptom` | feedback | export, anchor on the function's return | `## Comment 1 (line 38)` / selected `list(gm = gm, counts = counts)` |

Anchor rules (`R/gen_arms.R`, recorded per change in `tasks/<id>/arms_meta.json`):
- `off5`: shift 5 lines; skip blank and brace-only lines; never land on a flawed line
  or a return line; clamp to the file. All 78 offset anchors quote code: 77 land in a
  neighbouring function, 1 in the driver.
- `caller`: the unique driver line `res_N <- analyze_block_N(d)` of the flawed block.
- `symptom`: the flawed function's return line, `list(...)`.
- The quoted span always shows the text at the anchored line, as a FileMark selection
  would export it.

## 3. Tasks, models, replicates, counts

T4 to T6 (18 library tasks) unless stated; 3 replicates per cell (replicates 1-3; local
seeds equal the replicate number, as originally); all seven models.

| Experiment | Arms | Contract, tiers | Hosted calls | Local runs |
|---|---|---|---|---|
| E-A | `fb_list`, `ci_export`, `fb_lines`, `fb_quote` | edit block, T4-T6 | 432 | 1,080 |
| E-B | `off5`, `caller`, `symptom` | edit block, T4-T6 | 324 | 810 |
| E-C | control, treatment | `editblock_force`, T1-T3 | 216 | 540 |
| E-C | control, treatment | `full_force`, T4 | 72 | 180 |
| References | control, treatment | edit block, T4-T6 | see Section 4 | 0 (re-run data) |
| | | **Total (new arms)** | **1,044** | **2,610** |

Local references are the corrected re-run cells (`num_ctx = 32768`, 13 replicates).
Local new-arm runs start after the re-run and use `--num-ctx 32768`.

## 4. Hosted references and the drift check

**Planned, not yet run. Decision (author, 2026-10-09): reuse the July runs with a
72-call drift check (option 1 below), using the calibrated rule.** When the hosted
wave starts (after sign-off), it begins with one replicate of control and treatment
on all 18 large tasks for both Claude models, run under the same invocation as the new
arms. A cell (model x arm) shows drift if EITHER

- its token statistic, the median over the 18 tasks of log(new replicate / July
  13-replicate mean), falls outside its no-drift range below AND its size is at least
  half the model's minimum detectable token effect (Section 7: 7% for Opus, 14% for
  Sonnet); or
- 2 or more of its 18 tasks fail under lenient scoring (July: none failed).

No-drift ranges, from 20,000 resamples of the July data, two-sided 98.75% per cell
(familywise 5% across the four cells):

| Model | Arm | Flag if outside |
|---|---|---|
| claude-opus | control | -14.1% to +10.4% |
| claude-opus | treatment | -18.6% to +13.0% |
| claude-sonnet | control | -34.4% to +26.9% |
| claude-sonnet | treatment | -3.6% to +0.1% |

The drift check's result is reported in the exploratory appendix next to the Claude
contrasts. If any cell shows drift, re-running the references within the wave at 3
replicates (216 calls) needs the author's approval first; without it, the drift is
reported and the affected contrasts carry that caveat. Either way, the paper discloses
that new and July hosted runs were made months apart under a newer CLI and changed
CLAUDE.md files, and that this check can miss moderate drift (for Sonnet control,
shifts under about 27 to 34%).

The analysis behind the decision follows.

Planned (author choice of 2026-10-09): reuse the July hosted control/treatment runs as
references, licensed by a 72-call drift check (one replicate of both arms on all 18
large tasks for both models), and re-run the references at 3 replicates if output
tokens moved more than +/-10% at the task level.

Finding before any hosted run: with one replicate per task, that statistic is too
noisy for a +/-10% threshold. Resampling the July data, where by construction nothing
drifted, it exceeds +/-10% with probability 0.61 (Sonnet control), 0.30 (Opus
treatment), 0.10 (Opus control), and 0.00 (Sonnet treatment); Sonnet control's
no-drift 95% range is -31% to +17%. Options:

1. Keep one replicate (72 calls) and replace the fixed threshold with each cell's
   resampled no-drift range. This only detects large drift (for Sonnet control, more
   than about 30%).
2. Re-run both references within the wave at 3 replicates (216 calls; 1,260 hosted
   calls in total instead of 1,116). Every contrast is then within-wave, and the
   references double as a replication of the main token effects.
3. Two replicates (144 calls): about 30% less noise than option 1, still weak for
   Sonnet control.

Hosted invocation, whichever option is chosen: the original `claude -p --output-format
json` from the repository root (so July and October contexts match as closely as
possible), with each model pinned to the ID the main wave resolved to
(`claude-opus-4-8`, `claude-sonnet-5`). The pinning is a `R/config.R` change, made
after the local re-run finishes (code freeze, `docs/REVISION_LOG.md`). If a pinned ID
is no longer served, references are re-run on the current model and the change is
documented. Batches run off-hours with `--max-calls`, since they share the author's
interactive usage pool.

## 5. Scoring

Strict and lenient, exactly as in `docs/REVISION_R1.md` Section 3 (both reported;
correctness claims must hold under both). Collateral damage: regression checks on the
unflawed blocks (every block template already defines a check), validated on every
seed's unflawed blocks and on a corrected reference script before use, reported
separately from the score.

## 6. Analysis plan

Unit of inference: the task (replicates averaged within model, task, arm). Tests:
sign-flip permutation over task-level differences (exact for 18 tasks), Wilcoxon as a
check. Confirmatory contrasts, few and named, for the five local models, with Holm
correction within each experiment and outcome across those five models (the Claude
versions of the same contrasts are exploratory: nominal p-values, appendix):

- E-A: treatment vs `fb_list` (format at fixed wording) and `fb_list` vs control
  (wording at fixed format): output tokens (task-level log ratio) and correctness.
- E-B: `off5`, `caller`, and `symptom` each vs treatment: correctness and output
  tokens.
- E-C: arm x tier under the edit-block contract across T1 to T6 (one-way ANOVA of
  task-level differences across tiers, Kruskal-Wallis as a check).

Descriptive only: the 2 x 2 interaction, the component arms, `ci_export` contrasts,
misplaced arms vs `fb_list`, contract at fixed size (T4), and collateral damage.
Item-level analysis (each validator check maps to one change item) splits
anchor-dependent items (42 of 129 feedback texts open with "This ..."; 24 control
items say "for this block") from self-contained ones; a wording x format interaction
is expected by construction. Claim rule as in `docs/REVISION_R1.md`.

## 7. Sensitivity (minimum detectable effects, alpha 0.05 two-sided, power 0.80)

New arm at 3 replicates vs a 13-replicate reference, 18 tasks, from the July
between-task spread:

| Model | Output tokens | Correctness |
|---|---|---|
| claude-opus | 14.3% | at ceiling (no contrast possible) |
| claude-sonnet | 28.8% | 11.3 points (strict) |
| local models | computed from the corrected re-run references before local new-arm runs (addendum to this file) | same |

The Claude rows are informational, since those contrasts are exploratory (scope note
at the top). Effects smaller than these will usually go undetected and are reported as estimates
with intervals, not as findings.

### Local sensitivity addendum (2026-10-12, before any local new-arm run)

Computed from the corrected references (`results/results_main_agentic_r1.csv`, the
local T4-T6 cells from the ctx32k re-run) by `R/sensitivity_new_arms.R`, which writes
down the method behind the hosted values above and must reproduce them exactly before
reporting local values (gate passed: 14.3%, 28.8%, 11.3 points). Method: per model,
the between-task variance of the arm effect is the variance of the task-level
treatment-minus-control differences less their replicate noise (sigma_w^2 x 2/13); a
new-arm difference adds replicate noise sigma_w^2 x (1/3 + 1/13); MDE = (t_.975 +
t_.80, 17 df) x SD / sqrt(18). Output in `results/power/new_arm_mde.{csv,txt}`.

| Model | Output tokens | Correctness, strict | Correctness, lenient |
|---|---|---|---|
| qwen2.5-coder:14b | 32.7% | 28.3 points | 28.3 points |
| qwen3-coder:30b | 69.5% | 34.9 points | 34.9 points |
| llama3.1:latest | 77.8% | 12.2 points | 12.2 points |
| gemma3:27b | 3.4% | at floor (no contrast possible) | at floor |
| gemma4:26b | 11.5% | 24.9 points | 24.9 points |

Reading: the coder models' FileMark effect varies strongly across tasks (small at T4,
very large at T5 and T6 in the corrected runs), so a 3-replicate arm can only show
large shifts against their reference. gemma3 is correct in no T4-T6 run of either
arm (it answers with whole scripts), so only its token contrasts are informative.
Smaller effects are reported as estimates with intervals, not as findings, as stated
above.

## 8. Limitations recorded in advance

- Misplaced-anchor tests likely understate harm, because the comment texts name the
  exact code (`mean(d$x3)` occurs once in its file); a model can search for it and
  ignore a wrong anchor (author decision: report as a limitation).
- `fb_lines`: the seed is shown without line numbers, so this arm measures line
  numbers as pasted into a chat; tools that display numbered lines may use them
  better.
- Wording and format are partly inseparable (anchor-dependent texts), see Section 6.
- New hosted arms are compared with July references across a CLI version and
  CLAUDE.md change (about three months apart). For that reason the Claude results of
  the new arms are exploratory and confined to an appendix (author decision).

## 9. Recipe (after sign-off)

```bash
L4_6="t4_lib_01,...,t6_lib_06"   # the 18 T4-T6 tasks
# hosted new arms (after the config pinning commit), batched off-hours
Rscript R/harness.R --full --reps 3 --order balanced --contract editblock \
  --tasks "$L4_6" --models claude-sonnet,claude-opus \
  --arms fb_list,ci_export,fb_lines,fb_quote,off5,caller,symptom \
  --runs-dir results/runs_r1 --run-suffix r1 --out results/results_claude_r1.csv --max-calls 100
# E-C hosted
Rscript R/harness.R --full --reps 3 --order balanced --contract editblock_force --tasks "<T1-T3>" ...
Rscript R/harness.R --full --reps 3 --order balanced --contract full_force --tasks "<T4>" ...
# local new arms: the same with --models <five local> --num-ctx 32768 --order model
#   --out results/results_local_r1.csv
```
