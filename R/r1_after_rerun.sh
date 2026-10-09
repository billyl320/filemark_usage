#!/usr/bin/env bash
# r1_after_rerun.sh: analysis pipeline for revision R1 once the ctx32k re-run has
# finished (docs/REVISION_R1.md). Read-only on every original file: it verifies the
# pre-revision manifest first and writes only new outputs. Stops at the first failure.
#
#   bash R/r1_after_rerun.sh            # log: logs/r1_after_rerun.log
#
# Steps: corrected datasets; strict gate and lenient re-score of the re-run rows;
# lenient tables; task-level analysis, power, tokens and cost, failure taxonomy, and
# collateral damage on the corrected data (main design and function-patch wave);
# run accounting. The local new arms (R/run_local_r1.sh) start only after the
# pre-specified local sensitivity addendum is committed, which needs these outputs.
set -euo pipefail
cd "$(dirname "$0")/.."
RS=/usr/bin/Rscript
LOG=logs/r1_after_rerun.log

if pgrep -f run_rerun_ctx32k.sh >/dev/null; then
  echo "run_rerun_ctx32k.sh is still running; wait for it to finish." >&2; exit 1
fi
sha256sum -c --quiet results/MANIFEST_pre_r1.sha256 || { echo "manifest check failed" >&2; exit 1; }

step() {
  echo "=== $(date '+%F %T') $* ===" | tee -a "$LOG"
  "$@" >> "$LOG" 2>&1 || { echo "FAILED: $* (see $LOG)" | tee -a "$LOG"; exit 1; }
}

# strict re-score that must print GATE: PASS for its own run
gate() {
  local out; out=$(mktemp)
  echo "=== $(date '+%F %T') $* ===" | tee -a "$LOG"
  "$@" > "$out" 2>&1 || true; cat "$out" >> "$LOG"
  grep -q "^GATE: PASS" "$out" || { echo "GATE FAILED: $*" | tee -a "$LOG"; rm -f "$out"; exit 1; }
  rm -f "$out"
}

EB=results/results_local_editblock_ctx32k.csv
PW=results/results_local_ctx32k.csv
MAIN=results/results_main_agentic_r1.csv
PATCH=results/results_patch_r1.csv

# 1. corrected datasets (refuses unless every damaged cell is complete)
step $RS R/build_r1_datasets.R
# 2. strict gate (must reproduce every recorded outcome) and lenient re-score
gate $RS R/rescore.R --mode strict --csv $EB --runs-dir results/runs_r1 --out results/rescore_strict_ctx32k_editblock.csv
gate $RS R/rescore.R --mode strict --csv $PW --runs-dir results/runs_r1 --out results/rescore_strict_ctx32k_local.csv
step $RS R/rescore.R --mode lenient --csv $EB --runs-dir results/runs_r1 --out results/rescore_lenient_ctx32k_editblock.csv
step $RS R/rescore.R --mode lenient --csv $PW --runs-dir results/runs_r1 --out results/rescore_lenient_ctx32k_local.csv
step $RS R/build_r1_datasets.R --lenient-tables
# 3. analyses on the corrected data
step $RS R/analyze_clustered.R --csv $MAIN --tag r1_strict
step $RS R/analyze_clustered.R --csv $MAIN --lenient results/rescore_lenient_main_r1.csv --tag r1_lenient
step $RS R/analyze_clustered.R --csv $PATCH --tag r1_patch_strict
step $RS R/analyze_clustered.R --csv $PATCH --lenient results/rescore_lenient_patch_r1.csv --tag r1_patch_lenient
step $RS R/power_clustered.R --csv $MAIN --lenient results/rescore_lenient_main_r1.csv --tag r1_lenient
step $RS R/tokens_cost.R --csv $MAIN --lenient results/rescore_lenient_main_r1.csv --tag r1
step $RS R/failure_taxonomy.R --csv $MAIN --lenient results/rescore_lenient_main_r1.csv --tag r1_main
step $RS R/failure_taxonomy.R --csv $PATCH --lenient results/rescore_lenient_patch_r1.csv --tag r1_patch
step $RS R/collateral.R --csv $MAIN --tag r1_strict
step $RS R/collateral.R --csv $MAIN --lenient results/rescore_lenient_main_r1.csv --tag r1_lenient
step $RS R/collateral.R --csv $PATCH --tag r1_patch_strict
step $RS R/collateral.R --csv $PATCH --lenient results/rescore_lenient_patch_r1.csv --tag r1_patch_lenient
step $RS R/accounting.R
echo "=== $(date '+%F %T') done ===" | tee -a "$LOG"
