#!/bin/bash
# run_editblock_overnight.sh — zero-approval overnight driver for the FULL
# Claude edit-block experiment (see docs/EDITBLOCK_VALIDATION.md).
#
# Phase 1 (immediately): batches of <=100 new runs until 400 new rows this
#   phase, backing off 30 min whenever a batch stops early (rate limit).
# Then: sleep until launch+4h.
# Phase 2 (the bigger batch): uncapped attempts with 30-min backoff until
#   results/results_claude_editblock.csv holds 936 data rows
#   (2 models x 18 tasks x 2 arms x 13 reps; the 144 validation rows count —
#   the harness skips run_ids already present).
#
# Detached single process; the harness's per-CSV lockfile keeps it the sole
# writer. Logs to results_editblock_loop.log. Exits when done.

set -u
cd "$(dirname "$0")/.."
export PATH="$HOME/bin:$HOME/.local/bin:$PATH"   # claude CLI lives in ~/.local/bin

CSV=results/results_claude_editblock.csv
LOG=results_editblock_loop.log
TASKS="t4_lib_01,t4_lib_02,t4_lib_03,t4_lib_04,t4_lib_05,t4_lib_06,t5_lib_01,t5_lib_02,t5_lib_03,t5_lib_04,t5_lib_05,t5_lib_06,t6_lib_01,t6_lib_02,t6_lib_03,t6_lib_04,t6_lib_05,t6_lib_06"
MODELS="claude-sonnet,claude-opus"
TARGET_ROWS=936          # total data rows when the full grid is complete
PHASE1_CAP=400           # new rows to add in Phase 1
BACKOFF_S=1800           # 30 min between attempts after an early stop
START=$(date +%s)
PHASE2_AT=$((START + 4*3600))
HARD_STOP=$((START + 30*3600))   # safety backstop: never loop past +30 h

rows() { if [ -f "$CSV" ]; then tail -n +2 "$CSV" | wc -l; else echo 0; fi; }
log()  { echo "[$(date '+%F %T')] $*" >> "$LOG"; }

attempt() {  # $1 = max-calls (0 = uncapped). Returns rows added.
  local before after cap="$1" extra=()
  [ "$cap" -gt 0 ] && extra=(--max-calls "$cap")
  before=$(rows)
  /usr/bin/Rscript R/harness.R --full --reps 13 --order balanced \
      --contract editblock --models "$MODELS" --tasks "$TASKS" \
      --out "$CSV" "${extra[@]}" >> "$LOG" 2>&1
  after=$(rows)
  echo $((after - before))
}

log "=== overnight edit-block driver started (rows now: $(rows); target $TARGET_ROWS) ==="

# ---------------- Phase 1: 400 new rows now, in <=100-run batches -----------
P1_NEW=0
while [ "$P1_NEW" -lt "$PHASE1_CAP" ] && [ "$(date +%s)" -lt "$PHASE2_AT" ] \
      && [ "$(rows)" -lt "$TARGET_ROWS" ]; do
  REMAIN=$((PHASE1_CAP - P1_NEW)); CAP=$(( REMAIN < 100 ? REMAIN : 100 ))
  log "phase1 attempt: cap=$CAP (phase new so far: $P1_NEW)"
  ADDED=$(attempt "$CAP")
  P1_NEW=$((P1_NEW + ADDED))
  log "phase1 attempt done: added=$ADDED (phase total $P1_NEW/$PHASE1_CAP, csv $(rows))"
  if [ "$ADDED" -lt "$CAP" ] && [ "$P1_NEW" -lt "$PHASE1_CAP" ]; then
    log "phase1 stopped early (likely rate limit) — sleeping ${BACKOFF_S}s"
    sleep "$BACKOFF_S"
  fi
done
log "phase1 complete: $P1_NEW new rows (csv $(rows))"

# ---------------- Sleep until launch+4h -------------------------------------
NOW=$(date +%s)
if [ "$NOW" -lt "$PHASE2_AT" ]; then
  log "sleeping $((PHASE2_AT - NOW))s until phase 2 ($(date -d "@$PHASE2_AT" '+%F %T'))"
  sleep $((PHASE2_AT - NOW))
fi

# ---------------- Phase 2: uncapped until 936 rows ---------------------------
log "phase2 start (csv $(rows))"
while [ "$(rows)" -lt "$TARGET_ROWS" ] && [ "$(date +%s)" -lt "$HARD_STOP" ]; do
  ADDED=$(attempt 0)
  log "phase2 attempt done: added=$ADDED (csv $(rows)/$TARGET_ROWS)"
  if [ "$(rows)" -lt "$TARGET_ROWS" ]; then
    log "not finished — sleeping ${BACKOFF_S}s"
    sleep "$BACKOFF_S"
  fi
done

if [ "$(rows)" -ge "$TARGET_ROWS" ]; then
  log "=== DONE: $(rows)/$TARGET_ROWS rows — experiment complete ==="
else
  log "=== HARD STOP after 30 h with $(rows)/$TARGET_ROWS rows (resumable) ==="
fi
