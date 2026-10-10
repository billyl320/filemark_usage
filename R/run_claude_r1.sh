#!/usr/bin/env bash
# run_claude_r1.sh: revision R1 hosted wave (docs/REVISION_EXPERIMENTS.md, approved;
# the author asked on 2026-10-09 to start it while the local re-run finishes). The
# pre-registered 72-call drift check runs first and is evaluated by R/drift_check.R,
# then the new arms (E-A and E-B, 756 calls) and E-C (288 calls): 1,116 calls in all,
# written to results/results_claude_r1.csv and results/runs_r1/ (run_ids ending __r1).
#
# Invocation as in July: claude -p --output-format json from the repository root, with
# the model pinned to the July IDs (R/config.R). Every CLAUDE* variable of the launching
# session is removed first, because a nested CLI would inherit them (for example the
# session's reasoning-effort setting). Usage-gated: each attempt is capped at 100 calls;
# when the harness stops on a rate limit the driver waits 30 minutes and resumes, and
# finished run_ids are always skipped. To stop between attempts: touch logs/claude_r1.STOP
#
#   setsid nohup bash R/run_claude_r1.sh >/dev/null 2>&1 &
#   tail -f logs/results_claude_r1.log
set -u
cd "$(dirname "$0")/.."
LOG=logs/results_claude_r1.log
STOP=logs/claude_r1.STOP
RSCRIPT=/usr/bin/Rscript

if ! grep -q 'call_id = "claude-opus-4-8"' R/config.R || ! grep -q 'call_id = "claude-sonnet-5"' R/config.R; then
  echo "Claude models are not pinned in R/config.R" >&2; exit 1
fi
if pgrep -f "^bash R/run_claude_r1\.sh" | grep -qv "^$$\$"; then
  echo "another run_claude_r1.sh is running" >&2; exit 1
fi
for v in $(env | grep -o '^CLAUDE[A-Za-z0-9_]*'); do unset "$v"; done

COMMON=(--full --order balanced --models claude-sonnet,claude-opus --runs-dir results/runs_r1
        --run-suffix r1 --out results/results_claude_r1.csv --max-calls 100)
T1_3="t1_diag_01,t1_kfold_01,t1_ml_01,t1_pipe_01,t1_reshape_01,t1_stat_01"
T1_3="$T1_3,t2_lib_01,t2_lib_02,t2_lib_03,t2_lib_04,t2_lib_05,t2_lib_06"
T1_3="$T1_3,t3_lib_01,t3_lib_02,t3_lib_03,t3_lib_04,t3_lib_05,t3_lib_06"
T4="t4_lib_01,t4_lib_02,t4_lib_03,t4_lib_04,t4_lib_05,t4_lib_06"
T4_6="$T4,t5_lib_01,t5_lib_02,t5_lib_03,t5_lib_04,t5_lib_05,t5_lib_06"
T4_6="$T4_6,t6_lib_01,t6_lib_02,t6_lib_03,t6_lib_04,t6_lib_05,t6_lib_06"

# run one harness job to completion: continue after --max-calls stops, and wait out
# rate limits (30-minute retries) for as long as they last, including a weekly limit
# that resets days later. The wait counter restarts whenever runs are added; after 7
# days (336 attempts) without progress the driver exits, so a broken CLI cannot loop
# forever. If another harness holds the CSV lock, wait for it to finish.
rows() { echo $(( $(wc -l < results/results_claude_r1.csv 2>/dev/null || echo 1) - 1 )); }
job() {
  local tries=0 out before
  while :; do
    if [ -f "$STOP" ]; then echo "=== $(date '+%F %T') STOP file found; exiting ===" >> "$LOG"; exit 0; fi
    out=$(mktemp); before=$(rows)
    echo "=== $(date '+%F %T') start: $* ===" >> "$LOG"
    "$RSCRIPT" R/harness.R "${COMMON[@]}" "$@" > "$out" 2>&1
    cat "$out" >> "$LOG"
    [ "$(rows)" -gt "$before" ] && tries=0
    if grep -q "RATE LIMIT\|consecutive failed calls" "$out"; then
      rm -f "$out"; tries=$((tries + 1))
      if [ "$tries" -ge 336 ]; then echo "=== $(date '+%F %T') 7 days of rate limits without progress; exiting ===" >> "$LOG"; exit 1; fi
      echo "=== $(date '+%F %T') rate-limited (attempt $tries); waiting 30 minutes ===" >> "$LOG"; sleep 1800; continue
    fi
    if grep -q "Reached --max-calls" "$out"; then rm -f "$out"; continue; fi
    if grep -q "^Done\." "$out"; then rm -f "$out"; return 0; fi
    if grep -q "holds the lock" "$out"; then rm -f "$out"; echo "=== $(date '+%F %T') CSV locked by another harness; waiting 10 minutes ===" >> "$LOG"; sleep 600; continue; fi
    rm -f "$out"; echo "=== $(date '+%F %T') unexpected harness exit; waiting 10 minutes ===" >> "$LOG"; sleep 600
  done
}

echo "=== $(date '+%F %T') driver start (pid $$); claude $(claude --version 2>/dev/null) ===" >> "$LOG"
# 1. pre-registered drift check (72 calls), then its evaluation
job --reps 1 --contract editblock --tasks "$T4_6" --arms control,treatment
echo "=== $(date '+%F %T') drift check evaluation ===" >> "$LOG"
[ -f results/drift_check.txt ] || "$RSCRIPT" R/drift_check.R >> "$LOG" 2>&1
# 2. decomposition and misplaced anchors (756 calls)
job --reps 3 --contract editblock --tasks "$T4_6" --arms fb_list,ci_export,fb_lines,fb_quote,off5,caller,symptom
# 3. contract control (216 + 72 calls)
job --reps 3 --contract editblock_force --tasks "$T1_3" --arms control,treatment
job --reps 3 --contract full_force --tasks "$T4" --arms control,treatment
echo "=== $(date '+%F %T') driver done ===" >> "$LOG"
