# Revision R1 add-ons: minimal designs for the October 21 checkpoint

Status (2026-10-22): NOT RUN, future work. Author decision of 2026-10-22 at the
October 21 checkpoint: A1 (SWE-bench subset) is future work, because the remaining weeks go
to the author's review and editing rounds, and it would be revisited only if time
unexpectedly allows, which the author does not expect. A2 and A4 are not run either
and are named as future work in the paper (Threats, external validity; Conclusion). The
response letter answers R1.4, R2.3, and R3.2 with explicit future-work statements. The
designs below are kept for a later study.

Earlier status: DRAFT. Nothing here has run. Author decisions of 2026-10-09: A1 is an optional
task, run only if time allows after the core work progresses, with its caveats stated
(including that the Claude models may have been trained on these public repositories
and fixes). A3 is declined. A2 and A4 stay open for the October 21 checkpoint. The author deferred all four add-ons on 2026-10-08 ("none for now,
revisit this later"). Any add-on that is chosen gets its own pre-registration addendum,
committed before its first run, in the style of `docs/REVISION_EXPERIMENTS.md`.

## What the core revision leaves open

The approved revision answers every referee comment with analysis, new arms, or text.
Four requests are answered only in the Discussion so far:

| Ask | Referees | Current answer | Add-on |
|---|---|---|---|
| Validate on real repository tasks | R1.4, R2.3 | Discussion "Scope and transfer"; claims narrowed | A1 |
| Test with an agent framework that applies edits itself | R3.2 | Lenient scoring, failure taxonomy, contract control (E-C), function-patch wave | A2 |
| Measure the reviewer's effort | R3.3 | Keystroke-level estimate (about 5 s per comment) | A3 |
| Multi-turn interactions | R2.2 | Discussion "Multi-turn exchanges"; offset arm as a harsher stale-export case | A4 |

Interim observation that bears on the choice (run-level and descriptive, not the
pre-registered analysis): in the corrected local re-run, the two coder models are
correct in 91% to 100% of treatment runs at T5 and T6 against 17% to 51% of control
runs. The submitted "capability floor" at T5 and T6 was the context truncation. The
core result is therefore stronger than in the submission, and the add-ons mainly
address external validity rather than the internal story.

## A1: Real repositories (SWE-bench Verified subset)

Decision (2026-10-09): OPTIONAL, if there is time. The author accepts the caveats below
and the training-contamination risk, and decides after seeing how the core work goes.


- Question: does anchored delivery help on real bug fixes in real Python projects?
- Instances: 12 SWE-bench Verified instances whose gold patch changes exactly one file
  of at most 1,500 lines, chosen by a fixed rule before any run (sort by instance id,
  take the first 4 in each of three file-length bands: under 500, 500 to 1,000, and
  1,000 to 1,500 lines).
- Arms: the same comment text in both arms, so only delivery differs (the format
  contrast of E-A). Control: the issue text and one holistic comment per gold-patch
  hunk ("Fix the issue in the code that ..."), plus the whole file. Treatment: the same
  comments as a FileMark export anchored to each hunk's pre-image lines. This simulates
  a reviewer who has pinpointed the location, which is the construct the paper studies.
- Contract: edit blocks on the one file, applied by the existing exact-match applier
  (`R/apply_patch.R`), then the instance's FAIL_TO_PASS and PASS_TO_PASS tests in the
  official SWE-bench Docker harness.
- Models and counts: Claude Opus and Sonnet, 3 replicates: 12 x 2 x 3 x 2 = 144 hosted
  calls. Optional: qwen3-coder:30b locally (72 runs, about 3 GPU-hours).
- Analysis: per-instance results and a paired sign-flip test over the 12 instances.
  With 12 instances only large effects are detectable, so it is reported as exploratory.
- Cost: about 1 day for the adapter (prompt rendering from the gold patch, harness
  call), 20 to 40 GB of Docker images (920 GB free), about 1 day of runs.
- Risks: issue texts already hint at the location, which shrinks the contrast; some
  instances fail in the harness for reasons unrelated to the edit (checked on the gold
  patch first and replaced by the next instance under the same rule).

## A2: Agent framework that applies its own edits

- Question: does the effect hold when an agent edits the file with its own tools?
- Design: one Claude Code session per run (`claude -p`, only the Read and Edit tools
  allowed, no shell), started in a scratch copy holding `seed.R` and the feedback file
  (the control list or the FileMark export). The edited `seed.R` is scored by the
  task's validator and the collateral-damage check. Tokens, turns, and tool calls come
  from the session record.
- Tasks and counts: the 18 T4 to T6 tasks, 2 arms, 3 replicates, 2 Claude models: 216
  sessions.
- Local option: OpenCode with qwen3-coder through Ollama. It is not installed, and
  its setup and reliability are unknown, so it is listed only as a stretch goal.
- Cost: about half a day of setup; sessions run longer than single calls (several
  turns each).
- Risks: shares the interactive usage pool with the 1,116 approved hosted calls; the
  CLI version differs from July, so results are exploratory like the other Claude arms.

## A3: Reviewer timing exercise

Decision (2026-10-09): DECLINED. A self-timed exercise by one person (the author, who
knows every flaw and built FileMark) would not be scientific and would weaken the paper.
Measuring reviewer effort needs a proper study with human volunteers, which is out of
scope for this project. The paper keeps the keystroke-level estimate, labeled as an
estimate, and names a user study as future work.


- Question: how long does recording anchored comments take compared with writing
  holistic ones? This checks the keystroke-level estimate.
- Design: the author records the change list of 12 tasks (T2 to T6) in both formats,
  in counterbalanced order (6 tasks anchored first), with a small script that logs the
  start and end of each comment. Within-person comparison per comment.
- Cost: about 2 hours of the author's time; no model calls.
- Limits: one participant who already knows every flaw (so no search time, which
  matches the estimate's assumption). It is a feasibility check, not evidence about
  reviewers in general, and the paper would say so.

## A4: Two-turn exchanges

- Question: does the effect grow or shrink in a second review round?
- Design: T4 (6 tasks). Turn 1 is the main design's exchange. Turn 2 adds one new
  change on the model's edited file, delivered as a regenerated export, as a stale
  export whose line numbers predate the turn-1 edits, or holistically.
- Counts: 6 tasks x 3 arms x 3 replicates: 54 runs per model (qwen3-coder and
  qwen2.5-coder locally, 108 runs), plus 108 hosted calls if the Claude models are
  included.
- Cost: needs new task content (a second-round change per task, with validator
  checks), about 1 to 2 days to build and validate.
- Risks: the most new material of the four, so the most room for error late in the
  schedule.

## Recommendation for the checkpoint

If there is room for one add-on, A1 answers two referees (R1 and R2) on the most cited
weakness, external validity (now listed as optional, if time allows). A3 is declined. A2 answers
R3.2's explicit request, which E-C and the function-patch wave already address in part.
A4 is the costliest per answer and fits only if the schedule has slack. The schedule
allows runs in week 3 (October 22 to 28) without moving the submission date for A1 or
for A2, not both.
