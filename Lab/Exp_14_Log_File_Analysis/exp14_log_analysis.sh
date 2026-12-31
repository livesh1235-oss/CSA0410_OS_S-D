#!/bin/bash
# Experiment 14: Development of Shell Scripts for Log File Analysis and Error Detection
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

DEMO_DIR=$(mktemp -d /tmp/os_exp14.XXXXXX)
trap 'rm -rf "$DEMO_DIR"' EXIT
LOG_FILE="$DEMO_DIR/system.log"
REPORT_FILE="$DEMO_DIR/analysis_report.txt"

cat <<EOF > "$LOG_FILE"
2026-12-29 09:00:01 [INFO]     systemd: Boot sequence completed
2026-12-29 09:02:14 [INFO]     sshd: Accepted login for user livesh
2026-12-29 09:05:33 [WARNING]  disk: Usage reached 82% on /dev/disk1s1
2026-12-29 09:07:10 [ERROR]    nginx: Connection refused on port 8080
2026-12-29 09:08:45 [INFO]     cron: Scheduled backup job started
2026-12-29 09:10:02 [ERROR]    db: Query timeout after 30s
2026-12-29 09:12:19 [CRITICAL] kernel: Out of memory event detected
2026-12-29 09:14:00 [WARNING]  auth: Failed password attempt for guest
2026-12-29 09:15:27 [ERROR]    nginx: Upstream gateway timeout (504)
2026-12-29 09:18:40 [INFO]     cron: Backup job finished successfully
2026-12-29 09:20:11 [ERROR]    nginx: Connection refused on port 8080
2026-12-29 09:22:05 [INFO]     systemd: Health check OK
EOF

echo "============================================================"
echo " Exp 14: Log File Analysis and Error Detection"
echo "============================================================"

TOTAL=$(wc -l < "$LOG_FILE" | tr -d ' ')
INFO_CNT=$(grep -c '\[INFO\]' "$LOG_FILE" || true)
WARN_CNT=$(grep -c '\[WARNING\]' "$LOG_FILE" || true)
ERR_CNT=$(grep -c '\[ERROR\]' "$LOG_FILE" || true)
CRIT_CNT=$(grep -c '\[CRITICAL\]' "$LOG_FILE" || true)

echo
echo "--- [1] Log Severity Summary ---"
printf "Total Entries : %d\n" "$TOTAL"
printf "INFO          : %d\n" "$INFO_CNT"
printf "WARNING       : %d\n" "$WARN_CNT"
printf "ERROR         : %d\n" "$ERR_CNT"
printf "CRITICAL      : %d\n" "$CRIT_CNT"

echo
echo "--- [2] Detected ERROR & CRITICAL Entries ---"
grep -E '\[(ERROR|CRITICAL)\]' "$LOG_FILE"

echo
echo "--- [3] Error Count by Service ---"
grep -E '\[(ERROR|CRITICAL)\]' "$LOG_FILE" \
    | awk '{print $4}' | tr -d ':' | sort | uniq -c | sort -nr

echo
echo "--- [4] Duplicate/Recurring Error Messages ---"
grep '\[ERROR\]' "$LOG_FILE" \
    | awk '{$1=$2=$3=""; sub(/^   */, ""); print}' \
    | sort | uniq -c | sort -nr

# Save summary report
{
    echo "Log Analysis Report - $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Total=$TOTAL INFO=$INFO_CNT WARNING=$WARN_CNT ERROR=$ERR_CNT CRITICAL=$CRIT_CNT"
} > "$REPORT_FILE"

echo
echo "--- [5] Saved Analysis Report ---"
cat "$REPORT_FILE"

if [ "$CRIT_CNT" -gt 0 ]; then
    echo
    echo "[ALERT] $CRIT_CNT CRITICAL issue(s) require immediate attention!"
fi

echo
echo "Experiment 14 completed successfully."
