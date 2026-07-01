#!/usr/bin/env bash
# run_claude_loop.sh — fully unattended Claude-arm runner.
#
# Launch ONCE with nohup; it then needs NO approvals because it makes no
# Claude Code tool calls — it just drives the R harness (which self-stops on
# rate-limit, now that 429 detection is fixed) and sleeps between attempts
# until the Claude arm reaches TARGET, then runs the combined analysis+figures.
#
#   nohup bash R/run_claude_loop.sh > results_claude_loop.log 2>&1 &
#
# Stop it any time with:  pkill -f run_claude_loop.sh   (fully resumable)

cd "$(cd "$(dirname "$0")/.." && pwd)" || exit 1

OUT=results/results_claude.csv
TARGET=1872
BATCHMAX=500         # per-attempt ceiling; harness stops earlier on rate-limit
SLEEP_S=1800         # 30 min between attempts (wait out session/weekly caps)

INIT_DELAY="${1:-0}"   # arg1: sleep this many seconds before starting
MAX_NEW="${2:-0}"      # arg2: cap on NEW runs this launch (0 = until TARGET)

rows() { echo $(( $(wc -l < "$OUT" 2>/dev/null || echo 1) - 1 )); }

if [ "$INIT_DELAY" -gt 0 ]; then
  echo "[loop $(date)] initial delay ${INIT_DELAY}s (deferred start)"
  sleep "$INIT_DELAY"
fi

start_rows=$(rows)
echo "[loop $(date)] START rows=${start_rows}/$TARGET  cap=${MAX_NEW} new"
attempts=0
while [ "$(rows)" -lt "$TARGET" ]; do
  new=$(( $(rows) - start_rows ))
  if [ "$MAX_NEW" -gt 0 ] && [ "$new" -ge "$MAX_NEW" ]; then
    echo "[loop $(date)] hit run cap (${new}>=${MAX_NEW} new) — stopping (resumable)."
    break
  fi
  # never exceed the cap on the last attempt
  mc=$BATCHMAX
  if [ "$MAX_NEW" -gt 0 ]; then rem=$(( MAX_NEW - new )); [ "$rem" -lt "$mc" ] && mc=$rem; fi
  attempts=$((attempts+1))
  before=$(rows)
  rm -f "$OUT.lock"
  Rscript R/harness.R --full --reps 13 --order balanced \
    --models claude-sonnet,claude-opus \
    --out "$OUT" --max-calls "$mc"
  after=$(rows)
  echo "[loop $(date)] attempt $attempts: $before -> $after (new total $((after-start_rows)))"
  [ "$after" -ge "$TARGET" ] && break
  echo "[loop $(date)] sleeping ${SLEEP_S}s (awaiting usage reset)"
  sleep "$SLEEP_S"
done

if [ "$(rows)" -ge "$TARGET" ]; then
  echo "[loop $(date)] TARGET reached: $(rows). Running combined analysis..."
  Rscript R/analyze.R
  Rscript R/figures.R
  echo "[loop $(date)] DONE — analysis + figures written."
else
  echo "[loop $(date)] stopped at $(rows)/$TARGET (cap or interrupted); resumable. No analysis yet."
fi
