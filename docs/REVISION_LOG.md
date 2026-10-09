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
