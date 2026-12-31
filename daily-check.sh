#!/bin/bash
COMPANY="Will 2 Serve"
LOG="log.csv"
TODAY=$(date +%F)
REPORT="reports/report-$TODAY.txt"

mkdir -p reports

if [ -f "$LOG" ]; then
  echo "$COMPANY daily report for $TODAY" > "$REPORT"
  python3 analyzer.py >> "$REPORT"
  echo "Report saved to $REPORT"
else
  echo "WARNING: $LOG is missing!"
fi
