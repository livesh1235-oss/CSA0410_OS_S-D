#!/bin/bash
# Experiment 11: Implementation of Command Pipelines, Input Redirection, and Output Redirection
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

DEMO_DIR=$(mktemp -d /tmp/os_exp11.XXXXXX)
trap 'rm -rf "$DEMO_DIR"' EXIT
cd "$DEMO_DIR"

echo "============================================================"
echo " Exp 11: Command Pipelines and I/O Redirection"
echo "============================================================"

echo
echo "--- [1] Output Redirection (> overwrite, >> append) ---"
echo "apple" > fruits.txt
echo "banana" >> fruits.txt
echo "apple" >> fruits.txt
echo "cherry" >> fruits.txt
echo "banana" >> fruits.txt
echo "apple" >> fruits.txt
echo "date" >> fruits.txt
echo "Created fruits.txt with $(wc -l < fruits.txt | tr -d ' ') lines."

echo
echo "--- [2] Input Redirection (<) ---"
echo "Sorted lines read via 'sort < fruits.txt':"
sort < fruits.txt

echo
echo "--- [3] Here-Document Redirection (<<EOF) ---"
cat <<EOF > scores.txt
Arun 88
Bala 95
Divya 72
Kiran 91
Meena 84
EOF
echo "scores.txt content:"
cat scores.txt

echo
echo "--- [4] Error Redirection (2> and 2>&1) ---"
ls /nonexistent_path_os_lab 2> error.log || true
echo "Captured stderr in error.log:"
cat error.log
{ echo "stdout message"; ls /nonexistent_path_os_lab; } > combined.log 2>&1 || true
echo "Combined stdout+stderr lines: $(wc -l < combined.log | tr -d ' ')"

echo
echo "--- [5] Multi-Stage Pipeline (sort | uniq -c | sort -nr) ---"
echo "Word frequency in fruits.txt:"
cat fruits.txt | sort | uniq -c | sort -nr

echo
echo "--- [6] Pipeline with tee (save intermediate & display) ---"
echo "Students scoring >= 85:"
awk '$2 >= 85 {print $1, $2}' scores.txt | sort -k2 -nr | tee top_students.txt
echo "Saved to top_students.txt ($(wc -l < top_students.txt | tr -d ' ') entries)."

echo
echo "--- [7] Pipeline with grep & wc ---"
echo "Count of lines containing 'apple': $(grep -c 'apple' fruits.txt)"

echo
echo "Experiment 11 completed successfully."
