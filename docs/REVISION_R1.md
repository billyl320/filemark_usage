# Revision R1 pre-registration (TOSEM-2026-0909)

Addendum to the original design, committed before any revision model run or
re-score. Nothing in the original design documents is edited. Plan:
`filemark_tosem/REVISION_PLAN.md`. Step-by-step record: `docs/REVISION_LOG.md`.
The new experimental arms (decomposition, misplaced anchors, contract control) are
specified separately in `docs/REVISION_EXPERIMENTS.md`, committed before those runs.

Data retention rule (author, 2026-10-09): nothing from the original study is deleted,
moved, or overwritten. The pre-revision state is fingerprinted in
`results/MANIFEST_pre_r1.sha256` (40,837 files) and tagged `tosem-0909-submitted`.

## 1. Why this addendum

Answering the referees' questions surfaced five problems in the original pipeline.
They are corrected here, and every correction is reported in the paper and the
response letter:

1. The analysis treated the 13 replicates per task as independent observations.
2. `extract_r_code()` (`R/run_model.R:51-62`) scored only the first fenced code block.
3. The control and treatment arms use different wording (`changes.json$control_item`
   vs `changes.json$feedback`), not only different formats.
4. Ollama ran with its default 4,096-token context for every local call.
5. Hosted calls ran inside Claude Code's full agent context.

Items 1, 2, and 4 are handled below. Item 3 is handled by the decomposition arms
(`docs/REVISION_EXPERIMENTS.md`). Item 5 is disclosed and checked by the drift check
specified there.

## 2. Local re-run with an explicit context window

### Evidence of the problem

`call_ollama()` never set `num_ctx`, so Ollama 0.20.4 used its default window of 4,096
tokens. Every one of the 3,117 local T5/T6 runs reports `prompt_eval_count = 4096`.
The true prompt lengths, recovered from the stored `context` arrays as
`length(context) - eval_count`, are about 5.3k to 6.7k tokens at T5 and 9.6k to 12.0k
at T6 (for example, 10,304 tokens for `qwen3_coder_30b__t6_lib_03__rep01__treatment__editblock`).
Ollama keeps the first 4 tokens and the tail, so these models never saw the
instructions, the output contract, or most of the script, while the treatment's
quoted spans (at the end of the prompt) survived. Generations that pushed prompt plus
output past 4,096 tokens were also cut mid-answer.

Damage map: 3,754 of 7,020 local runs had truncated input or prompt + output above
4,096 tokens. Every local T5 and T6 cell is affected; at T4, gemma3:27b (50% of runs),
gemma4:26b (99%), qwen3-coder:30b (12%), and llama3.1 (3%); at T1 to T3, only
gemma4:26b (127 runs). qwen2.5-coder:14b at T4 and all other T1 to T3 local runs are
unaffected.

### What changes, and what does not

- Changed: the context window only. Every re-run call passes `num_ctx = 32768`
  (harness option `--num-ctx 32768`). The value is within every model's native limit
  (qwen2.5-coder:14b's maximum is exactly 32,768) and covers the longest prompt
  (about 10.3k tokens) plus the 8,192-token generation cap.
- Unchanged: model weights (digests in `docs/REVISION_LOG.md`, all predating the
  original runs), Ollama 0.20.4, the prompts (byte-identical to the stored ones),
  temperature 0.4, seed = replicate number, `num_predict = 8192`, 13 replicates, both
  arms, the validators, and strict first-fence extraction (lenient scoring is a
  separate, post hoc re-score; Section 3).
- gemma4:26b is a thinking model whose hidden reasoning counts against
  `num_predict` (at T4 it often returns an empty answer after 8,192 tokens). Its
  thinking mode stays at the original default (author decision). If the pilot shows
  empty answers persist, a `think = false` sensitivity run is proposed to the author;
  it is not run automatically.

### Cells re-run

Whole cells only (model, tier, wave; both arms; all 13 replicates), so no run is
selected by its outcome:

| Wave | Models | Tiers | Runs |
|---|---|---|---|
| Main, edit-block contract | all five local models | T5, T6 | 1,560 |
| Main, edit-block contract | qwen3-coder:30b, llama3.1, gemma3:27b, gemma4:26b | T4 | 624 |
| Exploratory, function-patch contract | all five local models | T5, T6 | 1,560 |
| Exploratory, function-patch contract | qwen3-coder:30b, llama3.1, gemma3:27b, gemma4:26b | T4 | 624 |
| Shared small tiers (full rewrite) | gemma4:26b | T1, T2, T3 | 468 |
| | | **Total** | **4,836** |

Kept as they are: the T1 to T3 runs of the other four local models, and
qwen2.5-coder:14b at T4 in both waves. Hosted (Claude) runs are not re-run: they were
not truncated.

### Where the outputs go

- Run directories: `results/runs_r1/<original run_id>__ctx32k/` (harness options
  `--runs-dir results/runs_r1 --run-suffix ctx32k`).
- CSVs: `results/results_local_editblock_ctx32k.csv` (main wave T4 to T6) and
  `results/results_local_ctx32k.csv` (function-patch wave T4 to T6, and gemma4 T1 to T3).
- Each new run directory also holds `run_meta.json`: model, model digest, Ollama
  version, `num_ctx`, harness arguments, and timestamp.
- Original files are never modified. Corrected analysis datasets are new files
  assembled from both sources with a `source` column (`original` or
  `rerun_ctx32k`), e.g. `results/results_main_agentic_r1.csv`.
- The original truncated local results are reported next to the corrected ones as a
  sensitivity analysis, with the evidence above.

### Context pilot (acceptance gate before the re-run)

Runs recorded in `results/pilot_ctx32k.csv` and `results/runs_r1/` (suffix
`ctx32k_pilot`):

- For each of the five local models: `t6_lib_03`, replicate 1, both arms, edit-block
  contract, `num_ctx = 32768` (10 runs). Pass criteria: `prompt_eval_count` exceeds
  4,096 and equals `length(context) - eval_count`; for qwen3-coder:30b on the
  treatment prompt it equals the 10,304 tokens recovered from the original stored
  context; and `ollama ps` shows the model at 100% GPU. If a model is offloaded to
  the CPU, the value falls back to 24,576 for every model and the pilot repeats.
- gemma4:26b on `t4_lib_01`, replicate 1, both arms (2 runs): informational record of
  thinking-budget exhaustion.

### Mixing archived and re-run cells

Licensed by unchanged weights and runtime (digests and the Ollama binary checksum in
`docs/REVISION_LOG.md`), not by byte-identical outputs. An informational spot check
re-runs `t1_stat_01`, replicate 1, both arms, for each local model with the ORIGINAL
settings (no `num_ctx`), suffix `origspot`, recorded in `results/spotcheck_orig.csv`,
and compares validator outcomes and response text with the archived runs.

## 3. Lenient extraction (re-scoring stored responses, no model calls)

- Strict rule (original, prespecified): the content of the first fenced block.
- Lenient rule: SEARCH/REPLACE blocks are parsed from the whole response (every
  fence and any unfenced text) with the existing grammar and exact, unique matching
  in `apply_editblocks()` (`R/apply_patch.R:54-94`); function patches are taken from
  all fences concatenated in order and applied with `apply_patch()`; full rewrites
  keep the first fence. No fuzzy matching.
- Before lenient results are used, every strict-to-lenient status change is
  reported by model and arm, and a random sample of about 40 changed runs is checked
  by hand for spurious recoveries (example blocks in prose, repeated drafts, partial
  functions).
- Both scorings are reported. Re-scored artifacts go to `results/runs_lenient/` and
  `results/*_lenient.csv`.
- Strict re-scoring must first reproduce every committed `run_status` and `score`
  (gate).

## 4. Inference plan

- Unit of inference: the task. Replicates are averaged within (model, task, arm).
- Per model: two-sided sign-flip permutation tests on task-level paired differences
  (exact when n is 20 or fewer, otherwise 100,000 random flips), with Wilcoxon
  signed-rank tests on the same task means as a check. Holm correction within each
  family: output tokens across the seven models; correctness across the models with
  discordant data; score across models.
- Intervals: cluster bootstrap (tasks resampled within tier) for pooled sets of 36 or
  18 tasks only. Per-tier results (six tasks) are descriptive.
- Arm x tier: split-plot ANOVA on task-level cell means, `Error(task_id/arm)`, plus a
  rank-transform version.
- Model-based check: lme4 mixed models (`lmer(log(out + 1) ~ arm + (1 + arm | task_id))`
  and a binomial `glmer`, with models at a ceiling or floor excluded).
- Hosted models have no seeds, so hosted inference uses task means; pairing by
  replicate index applies only to local runs, which share seeds across arms.
- The original run-level tests are kept as a secondary analysis, labeled
  "conditional on these 36 tasks".
- Claim rule: a generalization claim may appear in the title, abstract, or
  conclusion only if it holds at the task level (Holm-adjusted p below 0.05 within its
  family). Correctness and score claims must hold under both strict and lenient
  scoring; token claims do not depend on extraction. Exploratory results stay
  labeled exploratory.

## 5. Re-run recipe

```bash
# context pilot (gate)
Rscript R/harness.R --full --reps 1 --contract editblock --tasks t6_lib_03 \
  --models qwen2.5-coder:14b,qwen3-coder:30b,llama3.1:latest,gemma3:27b,gemma4:26b \
  --num-ctx 32768 --runs-dir results/runs_r1 --run-suffix ctx32k_pilot \
  --out results/pilot_ctx32k.csv
Rscript R/harness.R --full --reps 1 --contract editblock --tasks t4_lib_01 \
  --models gemma4:26b --num-ctx 32768 --runs-dir results/runs_r1 \
  --run-suffix ctx32k_pilot --out results/pilot_ctx32k.csv

# informational spot check under the original settings
Rscript R/harness.R --full --reps 1 --tasks t1_stat_01 \
  --models qwen2.5-coder:14b,qwen3-coder:30b,llama3.1:latest,gemma3:27b,gemma4:26b \
  --runs-dir results/runs_r1 --run-suffix origspot --out results/spotcheck_orig.csv

# the re-run itself: R/run_rerun_ctx32k.sh (sequential, resumable, logged to
# logs/results_rerun_ctx32k.log)
```
