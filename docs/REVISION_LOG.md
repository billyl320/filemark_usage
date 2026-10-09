# Revision log: TOSEM-2026-0909 major revision (R1)

Append-only. One entry per step: date, what was done, exact commands, counts,
checksums, and outcome, including failed or abandoned steps. Entries are never edited
after the fact; corrections are new entries.

Data retention rule (author, 2026-10-09): nothing from the original study is deleted,
moved, or overwritten. Every revision output goes to new files (re-runs and new arms in
`results/runs_r1/` and new CSVs; lenient re-scores in `results/runs_lenient/`).

The revision plan lives in the paper repository (`filemark_tosem/REVISION_PLAN.md`).

## 2026-10-09: freeze the pre-revision record

- Repository state referenced by the TOSEM-2026-0909 submission: commit `43a08c58`
  (2026-07-15), tagged `tosem-0909-submitted` (annotated, local; not yet pushed).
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
