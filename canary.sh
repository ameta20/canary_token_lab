#!/bin/bash
LOG=/var/log/canary.log
FILE=/opt/canary/employee_salaries.docx

mkdir -p "$(dirname "$LOG")"
touch "$LOG"

# Monitor for open/access events and append timestamped entries to the log
inotifywait -m -e open,access --format "%T %w %e %f" --timefmt "%F %T" "$FILE" |
while read ts path ev file; do
  echo "$ts TOKEN_TRIGGERED: $path$file event=$ev" | tee -a "$LOG"
done
