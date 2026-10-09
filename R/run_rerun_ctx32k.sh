#!/usr/bin/env bash
# run_rerun_ctx32k.sh: revision R1 re-run of the local cells damaged by the 4,096-token
# Ollama context (docs/REVISION_R1.md, Section 2). Whole cells only: both arms, all 13
# replicates, the original seeds, temperature and generation cap; only num_ctx changes.
#
# Sequential and resumable: running it again skips run_ids already in the output CSVs.
# Writes only to results/runs_r1/ (run_ids end in __ctx32k) and the two *_ctx32k.csv
# files; the original results/runs/ and CSVs are never touched.
#
#   setsid nohup bash R/run_rerun_ctx32k.sh >/dev/null 2>&1 &
#   tail -f logs/results_rerun_ctx32k.log
set -u
cd "$(dirname "$0")/.."

LOG=logs/results_rerun_ctx32k.log
RSCRIPT=/usr/bin/Rscript
COMMON=(--full --reps 13 --num-ctx 32768 --runs-dir results/runs_r1 --run-suffix ctx32k --order model)

T1_3="t1_diag_01,t1_kfold_01,t1_ml_01,t1_pipe_01,t1_reshape_01,t1_stat_01"
T1_3="$T1_3,t2_lib_01,t2_lib_02,t2_lib_03,t2_lib_04,t2_lib_05,t2_lib_06"
T1_3="$T1_3,t3_lib_01,t3_lib_02,t3_lib_03,t3_lib_04,t3_lib_05,t3_lib_06"
T4="t4_lib_01,t4_lib_02,t4_lib_03,t4_lib_04,t4_lib_05,t4_lib_06"
T5="t5_lib_01,t5_lib_02,t5_lib_03,t5_lib_04,t5_lib_05,t5_lib_06"
T6="t6_lib_01,t6_lib_02,t6_lib_03,t6_lib_04,t6_lib_05,t6_lib_06"
FOUR="qwen3-coder:30b,llama3.1:latest,gemma3:27b,gemma4:26b"   # damaged at T4 too
EB=results/results_local_editblock_ctx32k.csv
PW=results/results_local_ctx32k.csv

run() {
  echo "=== $(date '+%F %T') start: $* ===" >> "$LOG"
  "$RSCRIPT" R/harness.R "${COMMON[@]}" "$@" >> "$LOG" 2>&1
  echo "=== $(date '+%F %T') exit $? ===" >> "$LOG"
}

echo "=== $(date '+%F %T') driver start (pid $$) ===" >> "$LOG"
nvidia-smi --query-gpu=memory.used,memory.total --format=csv,noheader >> "$LOG" 2>&1

# 1. main design, edit-block wave (T4-T6): 312 + 1,872 runs
run --contract editblock --models qwen2.5-coder:14b --tasks "$T5,$T6" --out "$EB"
run --contract editblock --models "$FOUR" --tasks "$T4,$T5,$T6" --out "$EB"
# 2. main design, shared small tiers: gemma4 only (hidden reasoning overflowed 4,096): 468 runs
run --models gemma4:26b --tasks "$T1_3" --out "$PW"
# 3. exploratory function-patch wave (T4-T6): 312 + 1,872 runs
run --models qwen2.5-coder:14b --tasks "$T5,$T6" --out "$PW"
run --models "$FOUR" --tasks "$T4,$T5,$T6" --out "$PW"

echo "=== $(date '+%F %T') driver done ===" >> "$LOG"
