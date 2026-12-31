#!/bin/bash
# Experiment 9: Implementation of CPU and Memory Utilization Monitoring Scripts
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

OS_TYPE=$(uname -s)
SAMPLES=3

echo "============================================================"
echo " Exp 09: CPU and Memory Utilization Monitoring"
echo "============================================================"
echo "Host OS : $OS_TYPE | Samples: $SAMPLES"

echo
echo "--- [1] Periodic Utilization Samples ---"
printf "%-10s %-38s %-20s\n" "Timestamp" "CPU Usage" "Memory Usage"
printf "%-10s %-38s %-20s\n" "---------" "---------" "------------"

for i in $(seq 1 "$SAMPLES"); do
    TS=$(date '+%H:%M:%S')
    if [ "$OS_TYPE" = "Darwin" ]; then
        CPU_LINE=$(top -l 1 -n 0 | grep "CPU usage:" | sed 's/CPU usage: //')
        TOTAL_MB=$(sysctl -n hw.memsize | awk '{printf "%.0f", $1/1024/1024}')
        PAGE_SIZE=$(sysctl -n hw.pagesize)
        MEM_USED_MB=$(vm_stat | awk -v ps="$PAGE_SIZE" '
            /Pages active:/     { gsub(/\./,"",$3); a=$3 }
            /Pages wired down:/ { gsub(/\./,"",$4); w=$4 }
            /Pages occupied by compressor:/ { gsub(/\./,"",$5); c=$5 }
            END { printf "%.0f", (a + w + c) * ps / 1024 / 1024 }
        ')
        MEM_PCT=$(awk -v u="$MEM_USED_MB" -v t="$TOTAL_MB" 'BEGIN { printf "%.1f%%", (u/t)*100 }')
        printf "%-10s %-38s %s/%s MB (%s)\n" "$TS" "$CPU_LINE" "$MEM_USED_MB" "$TOTAL_MB" "$MEM_PCT"
    else
        CPU_USED=$(top -bn1 | awk '/Cpu\(s\)/ {printf "%.1f%% used", 100-$8}')
        MEM_INFO=$(free -m | awk '/Mem:/ {printf "%s/%s MB (%.1f%%)", $3, $2, ($3/$2)*100}')
        printf "%-10s %-38s %s\n" "$TS" "$CPU_USED" "$MEM_INFO"
    fi
    if [ "$i" -lt "$SAMPLES" ]; then
        sleep 1
    fi
done

echo
echo "--- [2] Load Average & Core Count ---"
if [ "$OS_TYPE" = "Darwin" ]; then
    echo "Logical Cores : $(sysctl -n hw.ncpu)"
    echo "Load Average  : $(sysctl -n vm.loadavg)"
else
    echo "Logical Cores : $(nproc)"
    uptime
fi

echo
echo "--- [3] Top 5 Memory-Consuming Processes ---"
if [ "$OS_TYPE" = "Darwin" ]; then
    ps -Ao pid,%mem,%cpu,ucomm -m | awk 'NR<=6'
else
    ps -eo pid,%mem,%cpu,comm --sort=-%mem | awk 'NR<=6'
fi

echo
echo "Experiment 9 completed successfully."
