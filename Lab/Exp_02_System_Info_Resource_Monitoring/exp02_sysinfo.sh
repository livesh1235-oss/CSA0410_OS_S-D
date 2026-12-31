#!/bin/bash
# Experiment 2: Development of Shell Scripts for System Information and Resource Monitoring
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

OS_TYPE=$(uname -s)

echo "============================================================"
echo " Exp 02: System Information and Resource Monitoring"
echo "============================================================"

echo
echo "--- [1] System Identity ---"
echo "Hostname      : $(hostname)"
echo "Current User  : $(whoami)"
echo "OS / Kernel   : $(uname -srm)"
echo "Date & Time   : $(date '+%Y-%m-%d %H:%M:%S %Z')"
if [ "$OS_TYPE" = "Darwin" ]; then
    echo "OS Version    : $(sw_vers -productName) $(sw_vers -productVersion) (Build $(sw_vers -buildVersion))"
elif [ -f /etc/os-release ]; then
    echo "Distribution  : $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '\"')"
fi

echo
echo "--- [2] Uptime and Load Average ---"
uptime

echo
echo "--- [3] CPU Information ---"
if [ "$OS_TYPE" = "Darwin" ]; then
    echo "CPU Brand     : $(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo 'Apple Silicon')"
    echo "Logical CPUs  : $(sysctl -n hw.ncpu)"
    echo "Physical CPUs : $(sysctl -n hw.physicalcpu)"
else
    echo "CPU Cores     : $(nproc)"
    grep -m 1 "model name" /proc/cpuinfo 2>/dev/null || true
fi

echo
echo "--- [4] Memory Summary ---"
if [ "$OS_TYPE" = "Darwin" ]; then
    TOTAL_BYTES=$(sysctl -n hw.memsize)
    TOTAL_GB=$(awk -v b="$TOTAL_BYTES" 'BEGIN { printf "%.2f GB", b/1024/1024/1024 }')
    echo "Total RAM     : $TOTAL_GB"
    vm_stat | head -n 8
else
    free -h
fi

echo
echo "--- [5] Disk Usage (Root Filesystem) ---"
df -h /

echo
echo "--- [6] Top 5 Processes by CPU ---"
if [ "$OS_TYPE" = "Darwin" ]; then
    ps -Ao pid,user,%cpu,%mem,ucomm -r | awk 'NR<=6'
else
    ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | awk 'NR<=6'
fi

echo
echo "Experiment 2 completed successfully."
