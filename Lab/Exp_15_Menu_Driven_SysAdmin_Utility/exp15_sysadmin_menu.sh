#!/bin/bash
# Experiment 15: Implementation of a Menu-Driven Linux System Administration Utility
# Course: CSA0410 - Operating Systems (CO1)
#
# Run interactively with: ./exp15_sysadmin_menu.sh
# Run automated demo with: ./exp15_sysadmin_menu.sh --demo

set -euo pipefail

OS_TYPE=$(uname -s)

show_menu() {
    echo
    echo "=============================================="
    echo "   System Administration Utility Menu"
    echo "=============================================="
    echo " 1. System Information & Uptime"
    echo " 2. Disk Usage Summary"
    echo " 3. Memory Overview"
    echo " 4. Top 5 Running Processes (by CPU)"
    echo " 5. Current User & Active Sessions"
    echo " 6. Exit"
    echo "----------------------------------------------"
}

run_choice() {
    local choice=$1
    case "$choice" in
        1)
            echo "[Selected 1] System Information & Uptime:"
            echo "  Host   : $(hostname)"
            echo "  Kernel : $(uname -srm)"
            echo "  Uptime : $(uptime)"
            ;;
        2)
            echo "[Selected 2] Disk Usage Summary:"
            df -h / | sed 's/^/  /'
            ;;
        3)
            echo "[Selected 3] Memory Overview:"
            if [ "$OS_TYPE" = "Darwin" ]; then
                echo "  Total RAM : $(sysctl -n hw.memsize | awk '{printf "%.2f GB", $1/1024/1024/1024}')"
                vm_stat | head -n 5 | sed 's/^/  /'
            else
                free -h | sed 's/^/  /'
            fi
            ;;
        4)
            echo "[Selected 4] Top 5 Running Processes (by CPU):"
            if [ "$OS_TYPE" = "Darwin" ]; then
                ps -Ao pid,%cpu,%mem,ucomm -r | awk 'NR<=6' | sed 's/^/  /'
            else
                ps -eo pid,%cpu,%mem,comm --sort=-%cpu | awk 'NR<=6' | sed 's/^/  /'
            fi
            ;;
        5)
            echo "[Selected 5] Current User & Active Sessions:"
            echo "  User   : $(whoami) ($(id -u))"
            who | head -n 5 | sed 's/^/  /'
            ;;
        6)
            echo "[Selected 6] Exiting System Administration Utility. Goodbye!"
            return 10
            ;;
        *)
            echo "Invalid choice '$choice'. Please enter 1-6."
            ;;
    esac
    return 0
}

echo "============================================================"
echo " Exp 15: Menu-Driven System Administration Utility"
echo "============================================================"

if [ "${1:-}" = "--demo" ]; then
    echo "(Running automated demo with choices: 1, 2, 4, 6)"
    for CHOICE in 1 2 4 6; do
        show_menu
        echo "Enter choice [1-6]: $CHOICE"
        rc=0
        run_choice "$CHOICE" || rc=$?
        [ "$rc" -eq 10 ] && break
    done
else
    while true; do
        show_menu
        read -r -p "Enter choice [1-6]: " CHOICE
        rc=0
        run_choice "$CHOICE" || rc=$?
        [ "$rc" -eq 10 ] && break
    done
fi

echo
echo "Experiment 15 completed successfully."
