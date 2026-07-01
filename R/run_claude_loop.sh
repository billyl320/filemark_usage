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
MAXCALLS=500          # per attempt; harness stops earlier on rate-limit
SLEEP_S=1800          # 30 min between attempts (wait out session/weekly caps)

rows() { echo $(( $(wc -l < "$OUT" 2>/dev/null || echo 1) - 1 )); }

INIT_DELAY="${1:-0}"    # optional: sleep this many seconds before the first attempt
if [ "$INIT_DELAY" -gt 0 ]; then
  echo "[loop $(date)] initial delay ${INIT_DELAY}s (start deferred to this evening)"
  sleep "$INIT_DELAY"
fi

echo "[loop $(date)] START rows=$(rows)/$TARGET"
attempts=0
while [ "$(rows)" -lt "$TARGET" ]; do
  attempts=$((attempts+1))
  before=$(rows)
  rm -f "$OUT.lock"
  Rscript R/harness.R --full --reps 13 --order balanced \
    --models claude-sonnet,claude-opus \
    --out "$OUT" --max-calls "$MAXCALLS"
  after=$(rows)
  echo "[loop $(date)] attempt $attempts: $before -> $after"
  [ "$after" -ge "$TARGET" ] && break
  echo "[loop $(date)] sleeping ${SLEEP_S}s (awaiting usage reset)"
  sleep "$SLEEP_S"
done

echo "[loop $(date)] TARGET reached: $(rows) rows. Running combined analysis..."
Rscript R/analyze.R
Rscript R/figures.R
echo "[loop $(date)] DONE — analysis + figures written."
