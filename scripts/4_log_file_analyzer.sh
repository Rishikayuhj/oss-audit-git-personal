#!/bin/bash
# Script 4: Log File Analyzer
# Usage: ./4_log_file_analyzer.sh /path/to/logfile [keyword]

LOGFILE="$1"
KEYWORD="${2:-error}"
COUNT=0
MAX_RETRY=3
RETRY=0

if [ -z "$LOGFILE" ]; then
  echo "Usage: $0 /path/to/logfile [keyword]"
  exit 1
fi

if [ ! -f "$LOGFILE" ]; then
  echo "Error: File $LOGFILE not found."
  exit 1
fi

# Retry loop for empty file (do-while style with while true + break).
while true; do
  if [ -s "$LOGFILE" ]; then
    break
  fi

  RETRY=$((RETRY + 1))
  if [ "$RETRY" -gt "$MAX_RETRY" ]; then
    echo "Log file is empty after $MAX_RETRY retries. Exiting."
    exit 1
  fi

  echo "Log file is empty. Retry $RETRY/$MAX_RETRY in 2 seconds..."
  sleep 2
done

while IFS= read -r LINE; do
  if echo "$LINE" | grep -iq "$KEYWORD"; then
    COUNT=$((COUNT + 1))
  fi
done < "$LOGFILE"

echo "==============================================="
echo " Log File Analyzer Summary"
echo "==============================================="
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "Count   : $COUNT"
echo "-----------------------------------------------"
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5
echo "==============================================="

