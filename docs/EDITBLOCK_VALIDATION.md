# Edit-block validation study — design & full re-run recipe

## Why this exists

The main experiment's large-tier (T4–T6) **output contract** asks the model to return the
complete corrected *functions*, which the harness applies to the seed by name
(`R/apply_patch.R`). That simulates the FileMark workflow at *function granularity*: assistant
returns fixes, fixes get applied. Modern agentic editors, however, edit at *line/hunk
granularity* via search-and-replace operations. This study tests whether the main findings
(large token savings at ceiling correctness for frontier models) hold under an
**aider-style SEARCH/REPLACE edit contract** — the closest scriptable analogue of agentic
in-place editing.

Decision path (user, 2026-07-06): keep the main data and describe it precisely in the paper;
run this validation on **Claude models only**; if results are promising, decide on a full
re-run using the recipe below.

## The edit-block contract

The ONLY change vs. the main experiment is the output-contract paragraph of the prompt
(identical in both arms, as always). Everything else — seeds, feedback.md / control prompts,
sandbox, validators, scoring, token accounting — is byte-identical to the main experiment.

Prompt paragraph (replaces the patch-mode paragraph in `build_prompt`):

> This script is large. Return your changes ONLY as one or more edit blocks, nothing else.
> Each block has exactly this form:
> ```
> <<<<<<< SEARCH
> (exact lines copied verbatim from the current script)
> =======
> (the replacement lines)
> >>>>>>> REPLACE
> ```
> The SEARCH text must match the current script exactly (including whitespace) and must be
> unique in the file. Use one block per change. Do not include any other text.

## Applier semantics (`apply_editblocks()` in R/apply_patch.R)

1. Parse blocks with the exact `<<<<<<< SEARCH` / `=======` / `>>>>>>> REPLACE` fences
   (tolerating leading/trailing whitespace on fence lines and an optional ```-fence wrapper).
2. For each block, locate SEARCH text in the seed via **exact fixed-string match**
   (no regex). Rules:
   - zero matches → the block fails;
   - more than one match → the block fails (ambiguous);
   - otherwise replace that single occurrence with the REPLACE text.
3. Blocks apply sequentially to the progressively edited text.
4. If NO block parses, or EVERY parsed block fails to match → run recorded as `error`
   (mirrors "patch failed" in the main experiment). If at least one block applies, the edited
   program proceeds to the sandbox; unapplied blocks simply leave their flaw in place (partial
   credit captures the consequence).
5. Failure-mode note: exact-match search is intentionally strict — inability to reproduce the
   file's own lines verbatim is itself an editing-competence failure, exactly as in agentic
   tools (aider, Claude Code) whose edits fail when the search text drifts.

## Harness wiring

- `R/run_model.R::build_prompt(..., contract)` — `contract="editblock"` selects the paragraph
  above for tasks whose `meta$output_mode == "patch"`; T1–T3 tasks are unaffected (they are not
  part of this study).
- `R/harness.R --contract editblock` — passes the contract through; **results file must be
  given explicitly** (`--out results/results_claude_editblock.csv`) so edit-block rows are never
  mixed with the main data. run_ids gain no suffix; separation is by file.
- `call_model` stores `model_code.R` (raw blocks) and `candidate.R` (edited program) exactly as
  in the main runs, so every edit-block run is auditable.

## The Claude-only validation (this study)

```bash
cd ~/Documents/Projects/research/filemark_usage
Rscript R/harness.R --full --reps 2 --order balanced --contract editblock \
  --models claude-sonnet,claude-opus \
  --tasks $(ls tasks | grep -E '^t[456]' | paste -sd,) \
  --out results/results_claude_editblock.csv --max-calls 50   # repeat batches, usage-gated
```
Size: 18 tasks × 2 models × 2 arms × 2 reps = **144 runs** (all Claude; run in small batches
respecting session limits; resumable — rerun the command to fill missing cells).

Comparison (after completion):
```bash
Rscript R/compare_editblock.R   # paired token change + score, editblock vs patch, same cells
```
Promising = treatment token savings on T4–T6 similar in direction/magnitude to the patch
contract (Sonnet −50 to −57%, Opus −36 to −43%) at unchanged ceiling correctness.

## Full re-run recipe (IF the validation is promising and the user approves)

1. All seven models, T4–T6, both arms, 13 reps:
   `Rscript R/harness.R --full --reps 13 --order model --contract editblock \
    --models qwen2.5-coder:14b,qwen3-coder:30b,llama3.1:latest,gemma3:27b,gemma4:26b \
    --tasks <t4..t6 list> --out results/results_local_editblock.csv`
   plus the Claude command above with `--reps 13` (usage-gated batches; ~936 Claude calls).
   Total: 18 × 7 × 2 × 13 = **3,276 runs**.
2. Analysis: rerun `R/analyze.R` pointed at the editblock CSVs; compare contract × arm × tier.
3. Paper: report as a second experiment (contract as a factor), or as a replication appendix.

## Provenance

- Main-experiment mechanics verified from stored artifacts before this design was written
  (see `results/parity_audit.txt` and `paper/main.feedback.md` round 5 discussion).
- This document is the authoritative spec; any deviation during implementation must be
  recorded here.
