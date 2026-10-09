#!/usr/bin/env bash
# run_local_r1.sh: revision R1 new arms on the five local models
# (docs/REVISION_EXPERIMENTS.md, approved 2026-10-09): 2,610 runs, 3 replicates each,
# num_ctx 32768, run_ids ending in __r1, written to results/runs_r1/ and
# results/results_local_r1.csv. Sequential and resumable.
#
# Refuses to start while the damaged-cell re-run is still running (one harness at a
# time on the GPU), or before the pre-specified local sensitivity addendum (Section 7
# of the design document) is in place.
#
#   setsid nohup bash R/run_local_r1.sh >/dev/null 2>&1 &
#   tail -f logs/results_local_r1.log
set -u
cd "$(dirname "$0")/.."

if pgrep -f run_rerun_ctx32k.sh >/dev/null; then
  echo "run_rerun_ctx32k.sh is still running; start this after it finishes." >&2; exit 1
fi
if ! grep -q "Local sensitivity addendum" docs/REVISION_EXPERIMENTS.md; then
  echo "docs/REVISION_EXPERIMENTS.md has no local sensitivity addendum yet (Section 7)." >&2; exit 1
fi

LOG=logs/results_local_r1.log
RSCRIPT=/usr/bin/Rscript
LOCAL="qwen2.5-coder:14b,qwen3-coder:30b,llama3.1:latest,gemma3:27b,gemma4:26b"
COMMON=(--full --reps 3 --num-ctx 32768 --runs-dir results/runs_r1 --run-suffix r1
        --order model --models "$LOCAL" --out results/results_local_r1.csv)
T1_3="t1_diag_01,t1_kfold_01,t1_ml_01,t1_pipe_01,t1_reshape_01,t1_stat_01"
T1_3="$T1_3,t2_lib_01,t2_lib_02,t2_lib_03,t2_lib_04,t2_lib_05,t2_lib_06"
T1_3="$T1_3,t3_lib_01,t3_lib_02,t3_lib_03,t3_lib_04,t3_lib_05,t3_lib_06"
T4="t4_lib_01,t4_lib_02,t4_lib_03,t4_lib_04,t4_lib_05,t4_lib_06"
T4_6="$T4,t5_lib_01,t5_lib_02,t5_lib_03,t5_lib_04,t5_lib_05,t5_lib_06"
T4_6="$T4_6,t6_lib_01,t6_lib_02,t6_lib_03,t6_lib_04,t6_lib_05,t6_lib_06"

run() {
  echo "=== $(date '+%F %T') start: $* ===" >> "$LOG"
  "$RSCRIPT" R/harness.R "${COMMON[@]}" "$@" >> "$LOG" 2>&1
  echo "=== $(date '+%F %T') exit $? ===" >> "$LOG"
}

echo "=== $(date '+%F %T') driver start (pid $$) ===" >> "$LOG"
# E-A decomposition (1,080 runs), then E-B misplaced anchors (810), then E-C (720)
run --contract editblock --tasks "$T4_6" --arms fb_list,ci_export,fb_lines,fb_quote
run --contract editblock --tasks "$T4_6" --arms off5,caller,symptom
run --contract editblock_force --tasks "$T1_3" --arms control,treatment
run --contract full_force --tasks "$T4" --arms control,treatment
echo "=== $(date '+%F %T') driver done ===" >> "$LOG"
