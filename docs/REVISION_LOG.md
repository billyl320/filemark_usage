# Revision log: the manuscript's major revision (R1, 2026)

Append-only. One entry per step: date, what was done, exact commands, counts,
checksums, and outcome, including failed or abandoned steps. Entries are never edited
after the fact; corrections are new entries.

Data retention rule (author, 2026-10-09): nothing from the original study is deleted,
moved, or overwritten. Every revision output goes to new files (re-runs and new arms in
`results/runs_r1/` and new CSVs; lenient re-scores in `results/runs_lenient/`).

The revision plan lives in the paper repository (`filemark_tosem/REVISION_PLAN.md`).

## 2026-10-09: freeze the pre-revision record

- Repository state when the original paper was finalized: commit `43a08c58`
  (2026-07-15), tagged locally (annotated; not pushed).
  The paper repository is tagged the same way at `296d1b7`.
- Manifest: `results/MANIFEST_pre_r1.sha256`, SHA-256 of every file under `results/`,
  `tasks/`, and `logs/` (40,837 files; no AppleDouble or `.DS_Store` files present),
  sorted with `LC_ALL=C`. Manifest checksum:
  `173b3161a69883095db3fc57602dae148c375baca14fbc3cf69083f0ff3ae3ba`.
  Command:
  `find results tasks logs -type f ! -name '._*' ! -name '.DS_Store' ! -name 'MANIFEST_pre_r1.sha256' -print0 | LC_ALL=C sort -z | xargs -0 sha256sum`
  Verification at any later time: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256`
  (passed at creation).
- Local model digests (SHA-256 of each Ollama manifest; these match the IDs shown by
  `ollama list`). They were never logged during the original runs; every manifest
  file predates the runs (latest 2026-04-08), so the weights used in June and July
  are the ones installed now:

  | Model | Digest | Manifest date |
  |---|---|---|
  | llama3.1:latest | `46e0c10c039e019119339687c3c1757cc81b9da49709a3b3924863ba87ca666e` | 2025-06-01 |
  | qwen2.5-coder:14b | `9ec8897f747e246e970bc5cfdda85d22f1123dc2e3d34978a010a75968716849` | 2026-01-17 |
  | gemma4:26b | `5571076f3d70050487b26b341705799e0ab29b808164f90d20d4cf84f699d251` | 2026-04-08 |
  | gemma3:27b | `a418f5838eaf7fe2cfe0a3046c8384b68ba43a4435542c942f9db00a5f342203` | 2026-01-13 |
  | qwen3-coder:30b | `06c1097efce0431c2045fe7b2e5108366e43bee1b4603a7aded8f21689e90bca` | 2026-01-05 |

- Runtime: Ollama 0.20.4, binary `/usr/local/bin/ollama` dated 2026-04-08, SHA-256
  `5b4eaa6519fdefc4f73c4a9b49524a872ea29c2d83acae4374cdf4190b60742b`.
- Outcome: record frozen. Next: pre-registration (`docs/REVISION_R1.md`) before any
  model run.

## 2026-10-09: pre-registration and harness options (before any model run)

- `docs/REVISION_R1.md` committed: local re-run spec (cells, `num_ctx = 32768` only,
  outputs to new files), context-pilot acceptance criteria, lenient-extraction rule,
  task-level inference plan, claim rule.
- Harness options added; defaults reproduce the original harness:
  `--num-ctx` (`R/config.R` `OLLAMA_NUM_CTX`, NA = not sent), `--runs-dir`,
  `--run-suffix` (appended to every run_id), and a `run_meta.json` per new run
  (model digest, Ollama version, `num_ctx`, harness arguments).
- Checks before committing: all three files parse; with `num_ctx` unset the Ollama
  request body is byte-identical to the original construction; with `--num-ctx 32768`
  only `"num_ctx": 32768` is added; the JSON writer emits `null` for missing fields.
- `R/run_rerun_ctx32k.sh`: sequential, resumable driver for the 4,836 re-run runs
  (main edit-block wave, then gemma4 T1 to T3, then the function-patch wave).

## 2026-10-09: strict re-score gate, prompt example, arm inputs, pilot, spot check

- Strict re-score gate (`R/rescore.R --mode strict`, read-only on `results/runs/`,
  candidates rebuilt and executed in a scratch directory): main design 6,552/6,552
  statuses and scores reproduced (extracted code identical in 6,552; rebuilt candidate
  identical in all 4,505 runs that have one); function-patch wave 3,276/3,276
  (code identical in 3,275). GATE PASS on all 9,828 runs. The one exception to
  rebuilding is the first-day timeout recorded with `call_ok = FALSE`
  (`qwen2_5_coder_14b__t5_lib_06__rep02__treatment`): it has no candidate, so its
  recorded outcome is carried over (the first gate attempt stopped on it; fixed and
  re-run). Outputs: `results/rescore_strict_main.csv`, `results/rescore_strict_patch.csv`,
  `logs/rescore_strict.log`.
- Lenient rule tested on a 14-run sample: only the multi-fence run
  `claude_sonnet__t4_lib_03__rep02__treatment__editblock` changes (runs_fail 0.25 to
  correct 1.0); artifacts only under `results/runs_lenient/`.
- Paired-prompt example (`R/make_prompt_example.R`, R3.1): `t4_lib_01` edit-block
  prompts share lines 1-200; tails are control 201-207 and treatment 201-251;
  `t2_lib_01` shares lines 1-51 (tails 52-56 and 52-80). Prefix + tail rebuilds each
  stored prompt byte-for-byte; each prompt is identical across all seven models; the
  study used 108 distinct prompts. Files and checksums: `results/prompt_example/`.
- Arm inputs (`R/gen_arms.R`): gate 36/36 tasks reproduce `feedback.md` and
  `prompt_control.txt` byte-for-byte; 7 arms rendered for the 18 T4-T6 tasks
  (144 new files; no original modified). Landing rule refined before any run: the
  offset anchor also skips brace-only lines (one anchor had landed on a lone `}`);
  all 78 offset anchors now quote code (77 in a neighbouring function, 1 in the
  driver).
- Harness: arm dispatch (`--arms`; unknown arms stop) and contract overrides
  (`editblock_force`, `full_force`). Regression test: the refactored `build_prompt()`
  reproduces 9,828/9,828 stored prompts byte-for-byte (108 distinct).
- Context pilot (`results/pilot_ctx32k.csv`, 12 runs, `num_ctx = 32768`): every model
  processed the full T6 prompt (9,666 to 11,995 tokens, versus 4,096 before) at 100%
  GPU with a 32,768 context. qwen3-coder:30b on the `t6_lib_03` treatment prompt
  counts exactly 10,304 tokens, the length recovered from the original stored
  context: PASS. Deviation in one sub-check, recorded here: "prompt_eval_count equals
  length(context) - eval_count" holds only within 1 to 2 tokens for the non-thinking
  models (and within 8 for gemma4), because the context array carries special tokens;
  the criterion was mis-specified, the substantive check passes, and the re-run
  proceeds with `num_ctx = 32768`.
- Pilot observations (informational): qwen2.5-coder and qwen3-coder now produce
  correct treatment edits at T6; gemma3:27b still answers with full scripts that hit
  the 8,192-token cap in both arms; gemma4:26b exhausts its budget on hidden reasoning
  in both control runs (empty answers) but answers correctly in both treatment runs,
  so its cells stay informative under default thinking (author decision unchanged;
  no `think = false` run now).
- Spot check under the ORIGINAL settings (`results/spotcheck_orig.csv`, `t1_stat_01`,
  rep 1, both arms, five models): 10/10 responses byte-identical to the July runs
  (same text, token counts, and validator outcomes). Weights, runtime, and seeded
  sampling are unchanged and deterministic, which licenses mixing archived clean
  cells with re-run cells.
- Finding for the author (affects the hosted plan): the pre-registered drift check
  (1 rep per task, flag at +/-10%) is too noisy. Resampling the July data with no
  drift, it crosses +/-10% with probability 0.61 (Sonnet control), 0.30 (Opus
  treatment), 0.10 (Opus control), 0.00 (Sonnet treatment). To be decided before any
  hosted run (`docs/REVISION_EXPERIMENTS.md`).

## 2026-10-09 08:30: local re-run started

- `R/run_rerun_ctx32k.sh` launched detached (setsid nohup) at code commit
  `31220340`. Order: main edit-block wave (qwen2.5-coder T5-T6, then the other four
  models T4-T6), gemma4 T1-T3, then the function-patch wave. 4,836 runs planned; log
  `logs/results_rerun_ctx32k.log`.
- Code freeze while it runs: `R/harness.R`, `R/run_model.R`, `R/config.R`,
  `R/apply_patch.R`, `R/score.R`, `R/run_candidate.R`, and `R/json_min.R` are
  not edited until the driver finishes (each harness job and each candidate
  execution reads them from disk).

## 2026-10-09: lenient re-score and first task-level analysis

- Lenient re-score (`R/rescore.R --mode lenient`, all 9,828 runs): main design 21 runs
  re-executed, all 21 changed from runs_fail to correct (Claude Sonnet: 19 treatment,
  2 control; each is a multi-fence answer whose later fences were dropped by the
  strict rule). No local-model error is rescued in the main design. Function-patch
  wave: 79 runs re-executed, 39 changed status (35 error to runs_fail, 3 runs_fail to
  correct, 1 runs_fail to error). Artifacts: `results/runs_lenient/` (100 runs),
  `results/rescore_lenient_{main,patch}.csv`, `logs/rescore_lenient.log`. Lenient
  results are not used until the pre-registered audit is done.
- `R/analyze_clustered.R` on the ORIGINAL data (local cells still truncated; their
  rows are superseded once the re-run lands): tags `original_strict` and
  `original_lenient` in `results/clustered/`. Hosted rows, which are final: Sonnet
  output tokens -57.5% (cluster-bootstrap 95% CI -61.3 to -53.0; 33 of 36 tasks
  fewer; Holm p = 7e-5); Opus -22.5% (CI -25.7 to -19.3; fewer on all 18 T4-T6 tasks,
  more on all 18 T1-T3 tasks; Holm p = 0.014). Sonnet correctness: strict -0.045
  (Holm p = 0.085, 10 tasks down, 1 up); lenient -0.009 (1 task down, p = 1).
  Arm x tier for tokens, split-plot on task means: F(5,30) = 14.2, p = 4e-7.

## 2026-10-09: lenient-extraction audit (pre-registered)

- `results/lenient_audit.md`: all 24 changes to `correct` plus 16 of the other 36
  changes (40 runs). Verdict: 24 of 24 recoveries genuine (21 Sonnet multi-fence
  edit-block answers; 3 qwen2.5-coder function patches split one per fence); the
  sampled others only move runs from `error` to `runs_fail`. Lenient results are now
  usable alongside strict results.

## 2026-10-09: new-experiment design document drafted

- `docs/REVISION_EXPERIMENTS.md` committed as a DRAFT for author sign-off: questions
  and expectations for E-A, E-B, E-C; arm renderings; counts (1,044 hosted calls and
  2,610 local runs for new arms); hosted sensitivity (Opus tokens 14.3%, Sonnet tokens
  28.8%, Sonnet correctness 11.3 points); the drift-check problem with three options;
  confirmatory contrasts; limitations. No new-arm run until sign-off.
- Early re-run observation (informational, 92 runs): qwen2.5-coder:14b at T5, edit
  blocks, full context: treatment correct 41/46, control 1/46 (truncated original:
  no applicable edit in either arm).

## 2026-10-09: drift-check decision (author)

- Hosted references: reuse the July runs with the 72-call drift check (author choice,
  confirmed after the noise analysis). The fixed +/-10% threshold is replaced by
  calibrated per-cell no-drift ranges (familywise 5% over four cells) combined with a
  practical threshold (half the model's minimum detectable token effect), plus a
  correctness rule (2 or more failing tasks under lenient scoring). Recorded in
  `docs/REVISION_EXPERIMENTS.md` Section 4. Clarified to the author: the concern is the
  Claude Code context (CLAUDE.md files modified 2026-07-16 and 2026-08-07; CLI now
  2.1.295, July version unrecorded), not the model weights; local models are
  unaffected (Ollama direct; digests unchanged; spot check byte-identical).

## 2026-10-09: content and localization-cue audit (R3.1, R1.2)

- `R/audit_content.R` -> `results/content_audit_items.csv` (per item and arm, with the
  matched evidence) and `results/content_audit_summary.csv`. Heuristic regex
  classification, spot-checked by hand. Wording layer (each arm's own text) and anchor
  layer (FileMark comment) are separated; a first version mixed them and was fixed
  before committing.
- Control (129 items): no line numbers, function names, block tags, or quoted lines;
  explicit replacement code in 1; code fragments in 98; script variable names in 115;
  error descriptions (diagnosis or contrastive "not X") in 65; "for this block" in 24.
- Treatment wording: replacement code in 112, code fragments in 115, variable names in
  115, error descriptions in 113, anchor-dependent openings ("This ...") in 42. The
  export adds a line number and the quoted line to all 129 and a [block N] tag to 108.
- 78 of the 110 single-line items have look-alike lines in the seed (same assigned
  name and called function; median 4), which search by content must tell apart.
- 0 of 129 items share wording across arms; mean length 55 vs 90 characters.

## 2026-10-09: token and cost accounting (R2.1, R1.7)

- Prices backed out of the CLI cost records by least squares, exact fit (R^2 = 1, zero
  residuals): claude-opus-4-8 input $5, 1-hour cache write $10, cache read $0.50, output
  $25 per million tokens; claude-sonnet-5 $3, $6, $0.30, $15.
- `R/tokens_cost.R` -> `results/tokens_cost/original_{runs,summary,contrasts}.csv`.
  Task-prompt tokens use a proxy tokenizer (qwen3-coder's stored context arrays,
  which hold the full prompt even for truncated runs; prompts are identical across
  models). Hosted results (final): the treatment prompt is 28.6% longer on T1-T3 and
  4.4% longer on T4-T6. Cost as run (CLI-reported): Opus +5.1% / -4.9%, Sonnet +1.8% /
  -10.4% (T1-T3 / T4-T6). API-direct scenario: Opus +10.8% / -19.1%, Sonnet -0.6%
  (n.s.) / -45.6%. Total tokens as run barely move (-0.2% to +2.0%), because Claude
  Code's own context dominates input counts. Local rows await the re-run.

## 2026-10-09: Sonnet case analysis (R1.6, R3.5)

- `R/case_sonnet.R` -> `results/case_sonnet.csv`: 27 discordant pairs under strict
  scoring (treatment fails in 24, control in 3). Mechanisms: first-fence extraction
  loss in 21 (19 treatment, 2 control; all correct under lenient scoring); the
  `t1_diag_01` wording misreading ("row index" built from mtcars row names) in 6
  (5 treatment, 1 control). Tunnel-vision test over the 21 edit-block failures: 0
  edit lines outside the requested locations and 0 omit a requested change; each
  holds every requested fix. A first version of the coverage check used only each
  SEARCH block's first line and flagged a whole-function replacement as an outside
  edit; corrected to use the full span before committing.

## 2026-10-09: FileMark round 1 on the design document

- Author comment on `docs/REVISION_EXPERIMENTS.md` Section 4 (export archived as
  `old_feedback/REVISION_EXPERIMENTS.feedback_1.md`): "this is not happening, right?
  this is just what you were thinking of doing?" Answer: correct, nothing in the
  document has run; no hosted call has been made in the revision (verified:
  `results/runs_r1/` holds only local runs: 368 re-run, 12 pilot, 10 spot check).
  The status line and Section 4 now say so explicitly ("Planned, not yet run").

## 2026-10-09: frontier scope of the new arms (author decision)

- Clarified to the author that the approved plan includes new Claude calls for the new
  arms (no July data exists for them); none has run. Author decision: keep the full
  plan (1,116 hosted calls: 1,044 for the new arms plus the 72-call drift check), but
  report the Claude results of the new arms in an appendix, flagged as exploratory
  (nominal p-values, no title, abstract, or conclusion claims), because they are
  compared with July references. The five local models are the confirmatory scope.
  If the drift check flags drift, the 216-call reference re-run needs the author's
  approval first. Recorded in `docs/REVISION_EXPERIMENTS.md` (scope note, Sections 4,
  6, 7, 8).

## 2026-10-09: design document approved

- The author approved `docs/REVISION_EXPERIMENTS.md` (with the exploratory-appendix
  scope for the Claude results). Status line updated to APPROVED; the only further
  change allowed is the pre-specified local sensitivity addendum (Section 7), to be
  computed from the corrected re-run references before any local new-arm run.
  Nothing in the document has run yet.

## 2026-10-09: collateral-damage check; re-run paused for a hardware check

- `R/collateral.R` (R3.4, R3.5): compares every unflawed block of a candidate with the
  seed, by result (`res_<i>`, `all.equal` with tolerance 1e-8; a missing result counts
  as changed) and by code (parse and deparse, so comments and layout are ignored). It
  applies to T3 to T6, since every T2 block is flawed. Validation (`--validate`;
  `results/collateral/validation_{tasks,planted}.csv`): all 30 seeds run and reproduce
  every block. Reference fixes rebuilt from the block templates pass their validators
  under the frozen `R/run_candidate.R` (30 of 30), change every flawed result, and
  change no unflawed one. Planted damage is found in all 942 unflawed blocks:
  `return("planted")` 942 of 942 by result and by code; a dropped data row 942 of 942
  by code and 564 of 942 by result (one row out of 150 leaves some statistics, such as
  counts, unchanged). VALIDATION PASS. Not yet run on any wave. Note for the record:
  the function-patch wave input of the re-score runs above was a scratch file; it is
  the T4 to T6 rows of `results_local.csv` plus `results_claude.csv` (3,276 runs, the
  same run_ids as `results/rescore_strict_patch.csv`), which `collateral.R --wave
  patch` rebuilds from the committed CSVs.
- Re-run paused at the author's request (the machine needs a hardware check and a
  shutdown) at 2026-10-09 17:41. The driver (PID 303075), the harness (PID 322436),
  and its open Ollama request were stopped with SIGTERM; the CSV row count was the
  same before and after the stop. State at the pause: job 1 complete (312 runs); job 2
  at 1,192 of 1,872 (qwen3-coder 468, llama3.1 468, gemma3 256 of 468, gemma4 not
  started); jobs 3 to 5 not started. `results/results_local_editblock_ctx32k.csv`:
  1,504 rows, every line with 23 fields, no duplicate run_id, SHA-256
  4b3a8a22522ee5a7c3fb43800b9d6719ec34e1e9e95dcfaa42a6f172dbb68729. Every `__ctx32k`
  run directory has its CSV row (1,504 of 1,504). The interrupted run
  (`gemma3_27b__t5_lib_04__rep12__control__editblock__ctx32k`) had written no file and
  no row, so it simply runs on resume. The driver log has a manual-stop line.
- Resume, from the repository root, once `ollama.service` is active:
  `setsid nohup bash R/run_rerun_ctx32k.sh >/dev/null 2>&1 &`. The harness skips every
  run_id already in its output CSV, so job 1 and the finished part of job 2 are
  skipped, and the new rows are appended after the 1,504 above.

## 2026-10-09: re-run resumed after the restart

- Machine restarted at 17:55. Checks before resuming: `ollama.service` active, version
  0.20.4, binary SHA-256 unchanged (5b4eaa65...), all five model digests identical
  to the ones recorded at the freeze, `results/results_local_editblock_ctx32k.csv`
  still 1,504 rows with the SHA-256 recorded at the pause, GPU idle (only ComfyUI's
  idle 260 MiB resident).
- Driver restarted at 17:57:46 (`setsid nohup bash R/run_rerun_ctx32k.sh`): job 1
  skipped all 312 finished runs; job 2 skipped its 1,192 finished runs and continued
  with gemma3, loaded fully in VRAM (`/api/ps`: size equals size_vram).

## 2026-10-09: collateral damage on the original data

- `R/collateral.R` now keeps a run whose comparison fails as unchecked, with the error
  as its note, and treats results that `all.equal` cannot compare (a different
  structure) as changed unless identical. Found on
  `qwen2_5_coder_14b__t6_lib_01__rep03__treatment` (truncated patch-wave run whose
  candidate replaced a count block with model summaries). Validation re-run: PASS,
  same counts as above.
- Original data, tags `original_strict`, `original_lenient` (main design, T3 to T6,
  2,295 runs with a candidate) and `original_patch_strict`, `original_patch_lenient`
  (function-patch wave, 2,321 and 2,355 runs); every run checked
  (`results/collateral/<tag>_{runs,summary}.csv`).
  - Cells that the re-run does not replace (every Claude cell, local T3 except gemma4,
    qwen2.5-coder T4): 2,007 main-design runs and 1,092 function-patch runs (2,184
    of them Claude). None changed or edited an unflawed block, under either scoring.
  - Cells the re-run replaces (truncated or gemma4): main design 71 of 288 runs
    damaged (all gemma4 T3 full rewrites, 36 control and 35 treatment; most rewrote
    `make_data()`); function-patch wave 598 of 1,229 (strict) and 624 of 1,263
    (lenient). These are reported only as truncation-era numbers; the corrected
    numbers come from the re-run.

## 2026-10-09: observation during the re-run (gemma3 at T4 and T5)

- In the corrected edit-block runs, gemma3:27b fails every T4 and T5 run so far (156
  and the first T5 runs) with "no parseable SEARCH/REPLACE blocks". Checked on
  `gemma3_27b__t5_lib_05__rep01__control__editblock__ctx32k`: the full prompt was read
  (`prompt_eval_count` 6,444), generation stopped on its own (`done_reason` "stop",
  6,149 tokens), and the response is the complete corrected 520-line script in one
  fence, with no edit block. This is a contract-compliance failure of the model, not
  a harness or context problem. It is the case Referee 3 raised (R3.2) and is
  examined by the pre-registered full-rewrite arm on T4 (E-C) and the failure
  taxonomy; no scoring rule is changed.

## 2026-10-09: conventions updated; local-llm finding flagged (not changed)

- `~/Documents/Projects/RESEARCH_CONVENTIONS.md` (outside this repo, unversioned;
  the previous version is kept in the session scratchpad) now records the lessons of
  this revision, as the plan's WS4 item specifies: audit arm text and cues, not only
  counts; power on the task with the design effect; set and assert Ollama's
  `num_ctx`; extract every fence; check unchanged code (collateral damage); freeze
  the record before re-runs; record input tokens by class and cost; disclose hosted
  CLI context; fix the `think` setting; task-level inference, run-level tests as
  secondary, and the claim rule; split-plot interactions.
- Finding outside this study, reported to the author and left unchanged:
  `~/bin/local-llm` sends only `num_predict` to Ollama, so interactive delegations
  run in the default 4,096-token window. Its log
  (`~/Documents/Projects/local-model-feedback/results/results.csv`) shows 1 of 197
  delegations at exactly 4,096 prompt tokens, that is, truncated. The "any input over
  ~500 lines" rule in `~/Documents/Projects/LOCAL_MODELS.md` cites the submitted
  T5-T6 failures, which were truncation; it is revisited when the re-run completes.

## 2026-10-09: hosted wave started early (author request), models pinned

- The author asked to use free usage windows and start the hosted runs while the
  local re-run finishes. This moves the model-pinning change ahead of the end of the
  code freeze, a documented deviation: `R/config.R` changes only the two Claude
  `call_id` values (`sonnet` to `claude-sonnet-5`, `opus` to `claude-opus-4-8`, the
  IDs the July runs resolved to). No local setting changes, and the file was replaced
  atomically after it sourced cleanly, so the re-run's remaining jobs are unaffected.
- Pinned IDs checked first with one tiny call each from the repository root, in a
  clean environment: both served, and the CLI reports exactly these IDs.
- Clean environment: this Claude Code session exports about 15 `CLAUDE*` variables
  (among them a reasoning-effort setting) that a nested `claude -p` would inherit.
  `R/run_claude_r1.sh` unsets all of them before any call.
- Context at launch (part of the disclosed July-to-October difference): Claude Code
  2.1.296; `~/.claude/CLAUDE.md` (2026-07-16, sha256 09d714ce64a1...) and
  `~/Documents/Projects/CLAUDE.md` (2026-08-07, sha256 8561bd2858df...); no
  `CLAUDE.md` in the repository; the repository's `.claude/settings.local.json`
  unchanged; the per-project auto-memory directory is empty.
- `R/drift_check.R` implements the pre-registered rule of Section 4 (calibrated
  ranges and half-MDE size, or 2 or more lenient failures per cell).
- `R/run_claude_r1.sh`: drift check (72 calls), its evaluation, then E-A and E-B
  (756), then E-C (288). Attempts are capped at 100 calls; rate limits are waited
  out (30 minutes) and runs resume; `touch logs/claude_r1.STOP` stops it between
  attempts.

## 2026-10-10: hosted wave paused by the usage limit; drift check passed; integrity audit

- Usage ran out twice: at 2026-10-09 20:26 (after 70 of the 72 drift-check calls) and
  at 2026-10-10 00:25 (after 175 of the 756 E-A and E-B calls). Each time the harness
  stopped cleanly on the rate limit and the driver retries every 30 minutes; finished
  run_ids are skipped, so nothing is repeated. The driver exits after 48 rate-limited
  attempts in one job (about 24 hours); relaunching it resumes.
- Drift check (72 runs, evaluated 2026-10-09 23:56 by `R/drift_check.R`): median
  change in output tokens against July, Opus control -2.5%, Opus treatment -12.0%,
  Sonnet control -10.0%, Sonnet treatment -2.7%, each inside its pre-registered
  no-drift range; 0 lenient failures in every cell (4 strict failures, all Sonnet
  multi-fence answers, correct under lenient scoring). VERDICT: no drift; the July
  references are reused as pre-registered (`results/drift_check.{csv,txt}`,
  `results/rescore_lenient_drift.csv`).
- Integrity audit of all 247 hosted rows so far: unique run_ids; no call failures,
  missing or zero token counts, `is_error` responses, API error statuses, or
  usage-limit text in any response; every run resolved to its pinned model. So no
  rate-limited call was recorded as a result. The one error row
  (`claude_sonnet__t5_lib_01__rep01__off5__editblock__r1`, an edit block that matched
  nothing) is a genuine model outcome.
- Tool use: 4 of 247 runs used tools (2 to 8 turns, all Sonnet; July: 11 of 2,808).
  From the CLI session transcripts: they ran Bash or Read on the task's own `seed.R`,
  sometimes with line numbers; none touched `changes.json`, `validate.R`, feedback or
  arm files, results, or docs. The 8-turn drift-check run
  (`claude_sonnet__t6_lib_02__rep01__control__editblock__r1`) also compared its script
  with the other T6 seeds. Handling, as in July: kept as recorded and reported, with a
  sensitivity analysis that excludes tool-use runs (a tool can show line numbers that
  the prompts omit, which matters most for the anchor arms).

## 2026-10-10: hosted driver made to wait out the weekly usage limit

- The author's weekly usage (about 85% used) resets on Monday evening, while the driver
  gave up after 48 rate-limited attempts per job (about a day, 19 already used). The
  patched `R/run_claude_r1.sh` waits out rate limits with 30-minute retries for as long
  as they last, restarts its counter whenever runs are added, and exits only after 7
  days without progress; it waits if another harness holds the CSV lock; and a relaunch
  no longer re-evaluates the finished drift check. Handover without losing or repeating
  a call: the new file replaced the old by rename (the running copy is unaffected),
  `logs/claude_r1.STOP` makes the old driver exit after its current 100-call attempt,
  and a watcher then removes the STOP file and starts the patched driver.
- The author chose to let the hosted runs continue through the remaining usage.

## 2026-10-12: re-run complete, corrected datasets, local sensitivity addendum

- The local re-run finished 2026-10-11 03:04 (driver done; all 4,836 runs of the
  damaged cells). Committed with its run directories (`f0739be7`); manifest verified.
- `R/r1_after_rerun.sh` started 18:08: corrected datasets built
  (`results/results_main_agentic_r1.csv`: 3,900 original and 2,652 re-run rows;
  `results/results_patch_r1.csv`: 1,092 and 2,184); strict gate PASS on both re-run
  CSVs (2,184/2,184 and 2,652/2,652 statuses and scores reproduced); lenient tables
  written (22 and 11 runs differ from strict). The analyses continue.
- Local sensitivity addendum added to `docs/REVISION_EXPERIMENTS.md` Section 7, the one
  change the approved document allows, computed before any local new-arm run by
  `R/sensitivity_new_arms.R`. The script writes down the method behind the hosted
  values of Section 7 and reproduces them exactly (gate PASS), so the local values come
  from the same method.
- Pipeline done 18:25 (`logs/r1_after_rerun.log`). Main design, corrected data, task
  level (36 tasks, Holm across the 7 models). Tokens: Sonnet -57.5% (p_H 7e-5) and
  Opus -22.5% (p_H 0.014), as before; no local token change survives Holm
  (qwen3-coder -44.0%, p_H 0.13; gemma4 -12.9%, p_H 0.053). Correctness, identical
  under strict and lenient scoring: qwen2.5-coder +30.6 points (17 tasks up, 1 down,
  p_H 2.4e-4), qwen3-coder +25.9 (10/0, p_H 0.0062), gemma4 +20.6 (15/1, p_H 4.4e-4),
  llama3.1 +9.2 (18/1, p_H 2.4e-4); gemma3 -0.9 (n.s.); Opus at ceiling. Sonnet strict
  -4.5 points (p_H 0.036) but lenient -0.9 (p_H 1), so under the claim rule it is not
  a finding (the strict loss is the first-fence extraction). Pooled correctness +11.6
  (strict) and +12.1 points (lenient), T4-T6 +22.0 and +23.0, p_flip 1e-5. Arm x tier
  split-plot: tokens F(5,30) = 27.1, correctness F(5,30) = 14.2 (strict) and 17.2
  (lenient), all p < 1e-6, ranks agree. Collateral damage on corrected data: 4 of
  3,023 main-design runs (3 control) and 18 of 3,221 function-patch runs (all control).
- Local new arms started 18:2x after the addendum (`R/run_local_r1.sh`, 2,610 runs).

## 2026-10-14: both new-arm waves complete; integrity audits

- Local new arms (`R/run_local_r1.sh`): 2,610 of 2,610 runs, done 2026-10-13 22:33.
  Audit: unique run_ids; no call failures or missing tokens; every run has its
  `run_meta.json` with `num_ctx` 32768; no prompt read at 4,096 tokens (largest
  11,973), so no truncation; every cell complete (54 runs per arm and model for E-A,
  E-B, and E-C on T1-T3; 18 for E-C on T4).
- Hosted wave (`R/run_claude_r1.sh`): 1,116 of 1,116 calls, done 2026-10-14 11:12,
  after waiting out the weekly limit. Audit: unique run_ids; no call failures, missing
  or zero tokens, `is_error` responses, or usage-limit text; every run resolved to its
  pinned model; every cell complete. Statuses: Opus 558 correct; Sonnet 482 correct,
  71 runs_fail, 5 error (strict).
- Tool use: 26 of 1,116 hosted runs (2.3%; July 0.4%), 24 of them Sonnet, concentrated
  in the misplaced-anchor and line-number arms (off5 12, symptom 8, fb_lines 3, plus
  fb_list 1, control 1, and one Opus symptom run). All 26 transcripts were checked
  (`results/tool_use_r1.csv`): none touched `changes.json`, `validate.R`, feedback or
  arm files, results, or docs. Two runs wrote only `/tmp/seed_check.R` (a scratch
  copy to test the script); every task file is unchanged (manifest and git verified).
  Handling as pre-stated: kept as recorded, with a sensitivity analysis excluding them.
- `~/bin/local-llm` fixed (author approved, after the local experiments finished): it
  now sends `num_ctx` (default 32768, `LOCAL_LLM_NUM_CTX` overrides) and warns when a
  prompt fills the window. Backup of the old version in
  `~/.local/share/local-llm-backups/`. Test: a 15 KB document read in full (4,754
  prompt tokens; the old default capped at 4,096); verdict recorded.
- `~/Documents/Projects/LOCAL_MODELS.md`: the "any input over ~500 lines" rule is
  corrected with the corrected T4-T6 numbers (lenient, run level): with FileMark feedback
  qwen2.5-coder 91-97% and qwen3-coder 100% correct (holistic 17-51%); gemma4 33-60%;
  llama3.1 12-13%; gemma3 0% (whole scripts). Backup in the same folder.

## 2026-10-14: pre-registered analysis of the new arms

- Strict gate PASS on both new waves (2,610/2,610 local, 1,116/1,116 hosted); lenient
  re-score changed 3 local and 45 hosted outcomes (multi-fence answers).
- `R/analyze_new_arms.R` implements Section 6 as written: task-level contrasts, exact
  sign-flip (18 tasks), Wilcoxon check, cluster bootstrap. Holm family, by the stricter
  reading of "within each experiment and outcome across those five models": all of an
  experiment's named contrasts for the five local models together (E-A 10 tests,
  E-B 15); the per-contrast family is reported as a check
  (`results/new_arms/contrasts.csv`). Hosted rows are exploratory (nominal p) and
  exclude the drift-check runs; a tool-use-excluded version is included.
- E-A (local, confirmatory). A1 format at fixed wording (treatment vs fb_list):
  correctness up for qwen2.5-coder +52.8 points (pH 0.0011), gemma4 +34.4 (pH 0.0081),
  llama3.1 +8.5 (pH 0.02), same under lenient; qwen3-coder +24.1 (pH 0.19); gemma3 at
  floor; tokens gemma4 -17.2% (pH 7.6e-5), others n.s. A2 wording at fixed format
  (fb_list vs control): no local contrast survives Holm (qwen3-coder correctness +27.6,
  p 0.031, pH 0.12). So the format (anchor, quoted span, layout), not the wording,
  carries the local correctness effect. Hosted (exploratory): A1 tokens Opus -26.7%,
  Sonnet -70.5%; A2 tokens Opus -10.1% (p 0.037), Sonnet -12.0% (n.s.).
- E-B (local, confirmatory), against accurate anchors. The pre-registered expectation
  ("small effects, because the comment text names the exact code") is NOT borne out.
  off5: correctness qwen2.5-coder 0.936 to 0.000, qwen3-coder 1.000 to 0.315, gemma4
  0.455 to 0.000, llama3.1 0.085 to 0.000 (all pH <= 0.02, both scorings); tokens up
  for qwen2.5-coder (+204%), llama3.1 (+228%), gemma4 (+27%). caller: qwen2.5-coder
  -54.7 points and gemma4 -34.4 (pH <= 0.0095); qwen3-coder unaffected (the driver line
  names the right function). symptom: qwen2.5-coder -71.4, gemma4 -38.1, qwen3-coder
  -31.5 (pH 0.047), llama3.1 -8.5 (pH 0.02). Mechanism checked on the off5 prompts and
  responses: the rendering is as designed (anchor and quoted line point to a
  neighbouring function's code), and the models trust the quoted span and edit there
  (wrong results, no matching block, or broken function structure). Hosted
  (exploratory): off5 tokens Opus +374% and Sonnet +298%, Sonnet correctness 0.919 to
  0.296 (lenient -0.593), Opus stays correct; caller and symptom raise Claude tokens
  (+58% to +151%) with little correctness change.
- Collateral damage (descriptive): only the off5 arm damages unflawed blocks (local 19
  of 80 checked runs, 16 of them qwen2.5-coder; Sonnet 25 of 49; Opus 0 of 54); no
  damaging run passed its validator. Full-rewrite T4 runs: 11 of 175 local.
- E-C (confirmatory local): arm x tier under the edit-block contract across T1-T6:
  correctness differs by tier for qwen2.5-coder (pH 5.5e-5) and qwen3-coder (pH 0.0016),
  both scorings; tokens only for llama3.1 (pH 0.0018). Hosted (exploratory): the token
  effect grows with tier under one contract (Opus F 6.8, p 2.3e-4; Sonnet F 42.0,
  p 1.2e-12), so for Claude the size effect is not a contract artifact (R1.3).

## 2026-10-14: claim-ledger check; one rounding correction

- `results/paper_numbers_r1.txt` (`R/paper_numbers_r1.R`, 28 blocks) is the claim ledger
  for the revised manuscript; `filemark_tosem/tools/check_ledger.py` checks every decimal
  number on a line marked `% block Bn` against those blocks (half-unit rounding
  tolerance). All 132 checked numbers match after one correction: the E-C split-plot F
  for Claude Sonnet is 41.948, so it is reported as 41.9; the entries above (2026-10-14,
  "Sonnet F 42.0") rounded a two-decimal display (41.95) a second time.

## 2026-10-22: author's review round 1; hierarchical robustness check (added, not pre-registered)

- The author reviewed the drafted manuscript in FileMark
  (`filemark_tosem/tosem_main_r1.feedback.md`, 27 comments) and asked why the paper still
  used the original analysis although Referee 1 asked for a different one. The primary
  analysis had already changed to the pre-registered two-stage task-level analysis (runs
  averaged within model, task, and arm; arms compared across tasks), but the methods text
  still named the old run-level tests as a secondary analysis and said the results were
  "checked with mixed-effects models", which does not hold for correctness (the lme4
  logistic fits in `results/clustered/` are singular or separated). Author decision: keep
  the task-level analysis as primary, remove the run-level tests from the paper, and add a
  properly fitted hierarchical model as a reported robustness check.
- Installed `blme` 1.0.8 (CRAN) into the user R library (`~/R/x86_64-pc-linux-gnu-library/4.5`).
- New `R/analyze_hierarchical.R` (ADDED after the results were known; a robustness check,
  not part of the pre-registration; it changes no primary result). Per model, runs nested
  in tasks, penalized (blme) linear mixed models with random task intercepts and arm
  slopes: log(out + 1) for tokens, and a linear probability model for correctness (strict
  and lenient). Wald z tests, Holm within the task-level families. A penalized logistic
  model (normal prior, sd 2.5, on the fixed effects) is kept as a diagnostic only: 50
  estimable fits, 6 failed, 20 with convergence warnings, 6 with SE > 10 (separation and
  ceiling effects), so it is not reported as a result.
- Results (`results/hierarchical/`): 96 reported fits, 0 singular, 0 failed, 3 with
  convergence warnings (qwen3-coder main correctness, max|grad| 0.0023 against a
  tolerance of 0.002, both scorings; qwen3-coder caller tokens, degenerate Hessian); the
  decisions of those three agree with the task-level analysis. Holm decisions agree in 74
  of 82 testable comparisons and directions in 80 of 82. Disagreements: llama3.1's
  new-arm correctness effects (A1 +8.5 points, off5 and symptom -8.5 points, task-level
  Holm p 0.0195, hierarchical 0.22 to 0.30, both scorings) are not confirmed; two token
  contrasts near 0.05 cross it in the other direction (main gemma4 0.053 to 0.036;
  llama3.1 symptom 0.066 to 0.024). Every main-experiment correctness decision agrees.
  Token effects from the mixed model are changes in the geometric mean (log scale), so
  their size differs from the task-level change; decisions and directions are compared.
- `R/analyze_new_arms.R`: cluster-bootstrap 95% CIs for the correctness differences
  (`cor_s_ci_lo/hi`, `cor_l_ci_lo/hi`), drawn from an isolated random-number stream (seed
  20261022, the global stream restored) so every earlier column of `contrasts.csv`,
  `descriptive.csv`, and `ec_anova.csv` stays identical (checked).
- New `R/damage_map.R` (`results/truncation_damage_by_tier.csv`): of 7,015 original local
  runs, 3,754 were damaged by the 4,096-token window: the prompt was cut in all 3,117 T5
  and T6 runs, and the answer was cut in 637 T1 to T4 runs (gemma4 in every tier, 8 of
  156 at T1 to 307 of 310 at T4; gemma3 156 of 312 at T4; qwen3-coder 39 and llama3.1 8 at
  T4). This replaces the manuscript's loose "T3 or T4" (author comment 5).
- `R/figures_r1.R` redrawn for the author's comments: direction labels (better/worse) on
  every outcome axis; gemma3 and llama3.1 symbols swapped so model families share symbol
  pairs; the decomposition and misplaced-anchor figures are now effect plots with 95% CIs
  and a labelled zero line (the no-anchor list is a second reference in the
  misplaced-anchor figure); the seed-length figure is a boxplot per tier.
- Claim ledger (`R/paper_numbers_r1.R`, `results/paper_numbers_r1.txt`, 33 blocks): new
  blocks B29 (hierarchical estimates), B30 (agreement summary, per experiment), B31 (every
  disagreement in decision or direction), B32 (failure table: model with the most runs and
  its share, replacing the manuscript's "Mainly"), B33 (damage map by tier); B2, B10, B11,
  B15, B16, and B25 gain 95% intervals; block titles say "main experiment".
  `filemark_tosem/tools/check_ledger.py` now also checks every decimal number in a table
  followed by a block marker: 595 of 595 match.
- Citation audit addendum (`paper/citation_audit.md`): ten references for the Statistical
  Methods appendix verified against Crossref; Card et al. 1980 re-verified (operator times
  confirmed against Kieras's KLM guide); Aider's description verified.
- `docs/ADDONS_R1_DRAFT.md`: A1, A2, and A4 not run, future work (author decision
  2026-10-22).

## 2026-10-23: author's review round 2; frequentist hierarchical check and interaction checks (added, not pre-registered)

- The author asked whether the blme check is Bayesian. It was a hybrid: blme's estimate is
  the posterior mode under a prior on the random-effect covariance (equal to a penalized
  likelihood estimate), and Wald p-values were attached. Author decision: fully frequentist.
  `R/analyze_hierarchical.R` and `results/hierarchical/` are kept unchanged as superseded.
- Installed `clubSandwich` 0.7.0 (CRAN) into the user R library.
- New `R/analyze_hierarchical_freq.R` (`results/hierarchical_freq/`): lme4 REML,
  y ~ arm + (1 + arm | task), Kenward-Roger test (pbkrtest), no prior. 82 fits (14
  correctness contrasts without variation), 42 singular (28 correlation at +-1, 14 variance at
  zero), 7 with convergence warnings, 1 Kenward-Roger test not computable (qwen3-coder,
  return-line tokens). CR2 cluster-robust check (OLS with task fixed effects, Satterthwaite
  df) for every contrast. Agreement with the task-level Holm decisions: 75 of 81 (mixed
  model) and 76 of 82 (CR2); main experiment 19 of 19 under both; the only disagreements are
  llama3.1's new-arm correctness effects (6). The two checks agree with each other in all 81
  comparisons, including all 42 singular fits. Diagnostics: token residuals heavy-tailed
  (excess kurtosis 3.4 to 141), random effects non-normal in many fits; QQ figure
  `results/plots_r1/fig_r1_hier_qq.png`.
- New `R/interaction_checks.R` (`results/interaction_checks/`): the one-way ANOVA of
  task-level differences equals the reported split-plot (main) and one-way (contract
  control) F in every unit; variances differ across tiers (Fligner-Killeen p <= 0.0063
  pooled); Welch, permutation (20,000), and Kruskal-Wallis checks agree with every Holm
  decision of the F test (Welch where defined).
- New `R/tokens_cost_ci.R` (`results/tokens_cost/r1_contrasts_ci.csv`): 95% cluster-bootstrap
  intervals and Holm p for total tokens, cost as run, cost via API, and seconds per call, all
  models by tier group; changes identical to `r1_contrasts.csv`; output tokens taken from the
  primary analysis.
- `R/paper_numbers_r1.R`: B29 to B31 repointed to the frequentist check; new B34 (diagnostics),
  B35 (relative correctness change, for the abstract), B36 and B39 (interaction checks), B37
  (Table 5), B38 (separation share, 81.9% of cells), B40 (mixed model vs CR2). 40 blocks.
- `R/figures_r1.R`: the residual diagnostics figure.

## 2026-10-28: author's review round 3; two token estimands, count models, permutation primary (added, not pre-registered)

- Author decisions (FileMark round 3): total tokens as the primary efficiency outcome; both
  token estimands reported side by side; permutation test of the tier effect primary; the
  hierarchical token check as a count model; the paper restructured in timeline order.
- `R/tokens_cost_ci.R`, round-3 block (own seed 20261028, earlier columns byte-identical):
  `total_tokens_api` (task prompt tokens, one tokenizer, plus output tokens) per tier group;
  all-task (36) rows for every measure; `results/tokens_cost/r1_tiers_total.csv` (per-tier
  aggregate change in total and output tokens, six tasks per cell, descriptive). Its sign-flip
  p-values test the log of task means and are not cited (note in the header).
- New `R/token_estimands.R` (`results/token_estimands/{main,new_arms}.csv`): typical-task
  change exp(mean task-level difference of mean run-level logs) - 1 with the pre-registered
  sign-flip test (output-token p-values copied from the clustered outputs after an exact
  match of the estimates), and aggregate change (ratio of totals) with a new permutation test
  that swaps arms within tasks (exact 2^n for n <= 20, 100,000 draws for n = 36). The two
  differ in sign for total tokens over all 36 tasks for Opus (+6.9% typical, -1.7% aggregate)
  and qwen3-coder (+4.4%, -5.2%); every main-experiment and new-arm value validated against
  the pre-registered files.
- `R/interaction_checks.R`: B = 100,000 permutations (smallest p 1e-5); per-tier limits
  (`results/interaction_checks/tier_limits.csv`): six tasks give a smallest two-sided
  sign-flip p of 0.03125, Holm over six tiers 0.1875, MDE 1.4248 SD of the task-level
  differences (16.7% of output tokens for Opus, 34.7 points of correctness for qwen2.5-coder).
  Pooled permutation p: 1e-5 (tokens, strict), 2e-5 (lenient); the F and Kruskal-Wallis
  decisions agree with the permutation decision in all 34 per-model tests, Welch in all 15
  where defined.
- `R/analyze_hierarchical_freq.R` rewritten (seed 20261028): token outcomes are counts
  (output tokens; total tokens for the main experiment). Poisson GLMM fitted first (Pearson
  dispersion 1.4 to 519 for the main experiment's output tokens, 0.7 to 141 for total tokens,
  up to 1,304 in the new arms); reported model `glmer.nb(y ~ trt + (1 + trt | task_id))`
  (Wald z, theta, dispersion 0.61 to 2.12, randomized quantile residuals); backup quasi-Poisson
  GLM with task fixed effects and CR2 (Satterthwaite) where NB failed (9, all new arms, 3 vs
  13 replicates) or was singular (1); log LMM (Kenward-Roger) and log CR2 kept as checks;
  correctness unchanged (LPM REML KR, CR2). Task-level reference for tokens is now the
  typical-task estimand with its sign-flip p (`results/token_estimands/main.csv`).
  Agreement with the task-level Holm decisions: reported model 80 of 89 (main 26 of 26,
  decomposition 21 of 24, misplaced 33 of 39), direction 88 of 89 (the one exception
  qwen3-coder caller-line tokens, -1.7% vs +1.1%, neither significant); CR2 check 73 of 89
  (main 20 of 26); log LMM 38 of 38 token comparisons. LMM singular 42 of 89 (28 correlation
  at +-1, 14 variance at zero), 1 failed. Disagreements: llama3.1's six new-arm correctness
  effects (8.5 points) and three new-arm token contrasts where the backup stands in (gemma4
  format -17.2%, gemma4 return line +24.7%, llama3.1 offset +227.6%). Diagnostics:
  `qq_main_tokens_raw.csv` (raw-scale LMM), `nb_resid_main.csv`, `boxcox.csv` (exponents
  Opus -0.10, Sonnet -0.65, qwen2.5-coder 0.10, qwen3-coder -0.50, llama3.1 -0.65, gemma3
  0.30, gemma4 0.55).
- `R/paper_numbers_r1.R`: B29 to B31, B34, B36, B37, B39, B40 recomputed for the new methods;
  new B41 (all-task both estimands), B42 (new arms both estimands), B43 (per-tier totals), B44
  (per-tier limits), B30b (count-fit summary). 45 blocks; 750 of 750 manuscript numbers match.
- `R/figures_r1.R`: main figure 2 x 2 (total tokens, output tokens, hosted cost via the API by
  tier group, correctness); tier figure 2 x 2 with the legend in the fourth cell (total tokens,
  output tokens, correctness); three diagnostic figures (raw LMM, log LMM with Box-Cox
  exponent, negative-binomial quantile residuals; QQ and residuals against fitted per model).
- Citation audit addendum (`paper/citation_audit.md`): Box and Cox 1964, Ver Hoef and Boveng
  2007, Dunn and Smyth 1996, Hilbe 2011, verified on Crossref.

## 2026-10-31: author's review round 4; scale and price checks, representative-model figure, ledger checker fixes (added, descriptive)

- New `R/scale_checks.R` (`results/scale/skewness.csv`): run-level skewness (moment coefficient,
  as in R/analyze_hierarchical_freq.R) on the raw and log scales per model. Output tokens: raw 0.05
  (gemma4) to 7.64 (llama3.1), log -1.09 to 0.79; total tokens raw 0.48 to 1.11, log within 0.13;
  seconds raw 0.07 to 7.92, log -0.44 to 1.01; cost via API raw 1.09 and 1.88, log -0.59 and -0.29.
- New `R/cost_sensitivity.R` (`results/tokens_cost/r1_cost_tokenizer_sensitivity.csv`): cost via
  API with the task prompt scaled by 1.0, 1.3, and 1.5 (Claude 4.7+ tokenizers produce about 30%
  more tokens, provider pricing page accessed 2026-10-31). Factor 1.0 reproduces
  results/token_estimands/main.csv exactly. T4-T6 typical savings: Opus -20.0/-17.7/-16.4%,
  Sonnet -46.3/-41.8/-39.3%; T1-T3 premium at most +15.4% (Opus) and +2.6% (Sonnet).
- Pricing: the provider lists Opus 4.8 at 5/10/0.5/25 $/Mtok (exactly the backed-out prices) and
  Sonnet 5 at 2/4/0.2/10 (launch price made standard; the planned 3/15 never took effect). The CLI
  priced Sonnet at 1.5 times list for every token class; percentages are invariant, no recomputation
  (note added to the header of R/tokens_cost.R).
- `R/make_prompt_example.R`: writes `results/prompt_example/t4_lib_01_anchor_excerpt.tsv` (seed
  lines 34-41 and 162-167 with the anchor of each arm from tasks/t4_lib_01/arms_meta.json); all
  four anchors checked against the line label and quoted line of comment 1 in each arm's stored
  input; earlier extracts byte-identical.
- `R/figures_r1.R`: `fig_r1_hier_sonnet.png` (Claude Sonnet: histograms of output and total tokens,
  raw and log, arms overlaid, above the three residual diagnostics) is the paper's representative
  figure (author's instruction); `fig_r1_scale_hist.png` (histograms, all seven models) and the
  three all-model diagnostic figures are repository outputs; main figure 4.8 in and tier figure 4.7
  in tall (same text size), main panel d given its own label margin (its labels had overprinted
  panel c).
- `R/paper_numbers_r1.R`: B45 (skewness), B46 (tokenizer sensitivity), B30b gains the main
  experiment's Poisson dispersion ranges (output 1.43 to 519, total 0.71 to 141). 47 blocks.
- `filemark_tosem/tools/check_ledger.py`: block ids with a letter suffix (B30b) are now recognized
  (lines tagged with them had been skipped), "e+NN" exponents parse correctly, and model version
  numbers (Claude 4.7) are not read as results. 652 of 652 manuscript numbers match.
- Citation audit addendum (`paper/citation_audit.md`): FrugalGPT (TMLR 2024), the Anthropic
  pricing page, Fleming and Wallace 1986, Smith 1988, Keene 1995.

## 2026-11-05: author's review round 5; figure colors and sizes (no new results)

- `R/figures_r1.R`: the three misplaced-anchor arms of `fig_r1_misplaced.png` in one Okabe-Ito hue
  each (vermillion, orange, bluish green), the hues of the paper's anchor table, shapes unchanged;
  main figure 4.5 in, tier figure 4.4 in, Sonnet figure 5.0 in tall at the same text size.
- Citation audit addendum (`paper/citation_audit.md`): Carr and Pickle 2010.

## 2026-11-07: author's review round 6; public repository prepared for the push (no new results)

- `paper/`: the arXiv v1 files moved to `paper/arxiv_v1/` (tex, bib, pdf, TikZ, plots); `paper/main.tex`
  regenerated from the manuscript source in the IEEE format of the preprint by
  `filemark_tosem/tools/make_arxiv.py` (kept in `paper/tosem/revision_r1/tools/`), built to 31 pages
  with 0 errors and 0 undefined references; `paper/tosem/submitted/` and `paper/tosem/revision_r1/`
  hold the manuscript's July 2026 version and its revision, with PDFs, the marked-up diff, and the
  manuscript checkers. The letters, the decision records, and the author's comments on the decision
  letter are not in this repository.
- `old_feedback/`: the seven FileMark exports of the author's review rounds on the manuscript
  (July 2026 and rounds 1 to 6 of the revision) added, with `old_feedback/README.md` as the index of
  every export in the folder.
- `README.md` rewritten for the revision (title, headline results, design, layout, key files,
  reproduction, citation). `paper/citation_audit.md`: Kwon et al. 2023 and the re-verification of the
  whole reference list.
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-11-07 (later): two re-exports added at the author's request (no new results)

- `old_feedback/main.feedback.md` (exported 2026-07-14) and `old_feedback/REVISION_EXPERIMENTS.feedback.md`
  (exported 2026-10-10, moved from `docs/`) added. Each repeats the comments of its numbered
  predecessor (`main.feedback_12.md`, three comments; `REVISION_EXPERIMENTS.feedback_1.md`, one
  comment) and differs from it only in the export time. `old_feedback/README.md` lists both and says
  so; its arXiv v1 table is now in date order.
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-11-07 (evening): author's review of the letters; three paper sentences made precise (no new results)

- `tosem_main_r1.tex` (Introduction, Discussion, Conclusion): "the net token count of an exchange changes
  little", "total tokens and the hosted cost of an edit rise a little", and "cost the same or a little
  more" replaced by the direction and size of the change (total tokens rise on small files, by 12% to
  21% for the typical task of most models, and fall on large files for the Claude models and gemma4;
  Opus's hosted cost rises on small files), after the author's comment on the cover letter that
  Tables 7 and 8 say otherwise. No decimal added, ledger 851 of 851, 47 pages (44 without the
  bibliography), no page moved.
- `paper/main.tex` and `paper/main.pdf` regenerated by `make_arxiv.py` (31 pages); the copies in
  `paper/tosem/revision_r1/` of the source, the PDF, the marked-up diff (57 pages), and
  `tools/check_paper.py` refreshed. The checker gained `--letter` (the paper's prose rules on the
  response and cover letters, referee quotes skipped) and no longer counts list boundaries as words
  (paper mean 20.2 words per sentence; the submitted baseline stays at 25.1).
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-11-10: author's review of the letters, round 2; the power analysis characterized (no new results)

- `R/paper_numbers_r1.R`: ledger blocks B47 (the output-token MDE per model on the log scale and as a
  percent increase and decrease, with the observed typical-task log change and its ratio to the MDE) and
  B48 (the t-quantile constants of the MDE formula and the two-sided p at which an estimate equals its
  MDE); `results/paper_numbers_r1.txt` regenerated (49 blocks, the earlier blocks unchanged).
- `tosem_main_r1.tex`: the a priori power calculation described as what it was (pairs sized under
  independence, the 36 tasks its input and never sized), the planned power declared inapplicable to the
  task-level tests, and the minimum detectable effects characterized as a sensitivity analysis from the
  observed standard deviation that restates the p-value of a tested effect; design effects 2.4 to 12.4
  (not 2 to 10.3); Section 2.1.8's replication and prespecification components corrected; Table 20's
  caption names the scoring. 47 pages, 44 without the bibliography; ledger 843 of 843.
- `paper/main.tex` and `paper/main.pdf` (arXiv v2, 31 pages) and the `paper/tosem/revision_r1/` copies
  (source, PDF, marked-up diff, checker) regenerated.
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-11-12: author's review round 7 (manuscript, 9 comments) and letters round 3 (3 comments); no new results

- Title (author's hand edit): "Code-Anchored Review Feedback Improves Correctness and Lowers Hosted
  Editing Cost on Large R Files"; the README's title and citation block follow; arXiv v2 regenerated
  (31 pages).
- `tosem_main_r1.tex`: the three hypothesis families (arm contrast, aggregate change, tier effect) are
  stated once in Section 2.1.7 as numbered displays with interpretations and referred to by number from
  every Results subsection and from Appendices A.2, A.4, B, E, and F (nine local displays removed); the
  June power calculation is named (`power.t.test`, `power.prop.test`) and set aside in 2.1.7, 2.1.8, and
  Appendix I; the Discussion's token range ("12% to 21%") is removed so that the Discussion restates no
  result number. 47 pages, 44 without the bibliography; ledger 843 of 843.
- `paper/tosem/revision_r1/` copies (source, PDF, marked-up diff) and `tools/check_paper.py`
  (hypothesis-setup accepts references to labelled displays) refreshed; manifest passes.


## 2026-11-13: author's review round 8 (manuscript, 3 comments); no new results

- `tosem_main_r1.tex`: Section 2.1.7 (now "Design and Analysis") opens with the design and the run
  timeline; the June sizing calculation is summarized in one sentence after the independence argument and
  described in full in Appendix I (the pilot's composition, the targets, the two formulas, the
  two-replicate recommendation, the 13 replicates as a choice above it); the ratio of the arms' totals in
  the aggregate-change hypotheses is written $\gamma$ (a Greek letter not used elsewhere in the paper);
  the aggregate change is defined once, in its hypothesis item, the two-estimate paragraph follows the
  families it compares, and the tier-test paragraph no longer restates the tier hypothesis; every
  reference to a hypothesis display reads "Hypotheses (n)"; the abstract's conclusion says "on large R
  files" like the title; the acknowledgments name the funding department. 47 pages, 44 without the
  bibliography; ledger 843 of 843.
- `paper/main.tex` and `paper/main.pdf` (arXiv v2, 31 pages) and the `paper/tosem/revision_r1/` copies
  (source, PDF, marked-up diff) regenerated.
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-11-14: author's review round 9 (manuscript, 1 comment) and the submission package; no new results

- `tosem_main_r1.tex`: Section 2.1.3 names the Aider coding assistant only as the source of the
  SEARCH/REPLACE format; the two sentences describing the tool are removed. 47 pages, 44 without the
  bibliography; ledger 843 of 843.
- `old_feedback/`: the exports of rounds 7 to 9 (`tosem_main_r1.feedback_7.md` to `_9.md`) added with
  their index rows, so the archive the paper's Data and Code Availability section describes is complete.
- The arXiv v2 source bundle was built as `paper/filemark_arxiv_v2.tar.gz` (IEEEtran.cls, main.tex,
  main.bbl, five tikz inputs, six figures, seven example prompt files) and compiles from a clean directory
  with pdflatex alone (31 pages, 0 errors, 0 undefined references). Like the v1 bundle it is a local upload
  artifact that `.gitignore` keeps out of the tree; every file in it is tracked under `paper/`. `paper/main.tex`, `paper/main.pdf`, and the
  `paper/tosem/revision_r1/` copies regenerated.
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-11-14: arXiv v2 source made self-contained; no new results

- arXiv's processing of the first v2 upload failed on every `\VerbatimInput` of a prompt example
  (`FancyVerb Error`: the `examples/*.txt` files were absent from its build). `make_arxiv.py` now inlines
  each example as a `Verbatim` environment, so `paper/main.tex` references no external text file. The
  regenerated PDF's text is identical to the previous build (31 pages, 0 errors). The upload bundle is
  rebuilt with 14 files (class, source, bibliography, five tikz inputs, six figures) and compiles from a
  clean directory with pdflatex alone.

## 2026-12-16: final version after acceptance; no new results

- The paper was accepted for publication in ACM Transactions on Software Engineering and Methodology on
  2026-12-10. The final version narrows three passages to the tasks studied at a referee's request (the
  Discussion paragraph on the reviewer's half of HAIC, the Transfer paragraph of Section 5, one Conclusion
  sentence) and drops the review line numbers; nothing else changed. 47 pages, 44 without the bibliography;
  ledger 843 of 843.
- `paper/tosem/revision_r1/` copies, the marked-up diff, and `paper/main.tex` with `paper/main.pdf` (arXiv
  version, 31 pages) regenerated; the READMEs state the acceptance.
- Results untouched: `sha256sum -c --quiet results/MANIFEST_pre_r1.sha256` passes.

## 2026-12-18: final version, second pass; no new results

- The Discussion and Section 5 state that the reviewer was simulated (the comments were rendered from each
  task's change list); the timeline figure gains its December 2026 entry, and its pilot event no longer says
  the pilot set the sample size. Copies, the marked-up diff, and the arXiv source regenerated; the README's
  citation gives 2027 as the publication year. Results untouched: the manifest passes.
