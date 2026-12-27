#!/bin/bash
COMPANY="Will 2 Serve"
LOG="log.csv"
TODAY=$(date +%F)

echo "$COMPANY daily check for $TODAY"

if [ -f "$LOG" ]; then
  echo "Found $LOG"
  wc -l $LOG
else
  echo "WARNING: $LOG is missing!"
fi
