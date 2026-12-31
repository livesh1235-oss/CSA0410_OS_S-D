#!/bin/bash
# Experiment 1: Implementation of Linux Commands for File and Directory Operations
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

DEMO_DIR=$(mktemp -d /tmp/os_exp01.XXXXXX)
trap 'rm -rf "$DEMO_DIR"' EXIT

echo "============================================================"
echo " Exp 01: File and Directory Operations"
echo "============================================================"
echo "Working directory (temp): $DEMO_DIR"
cd "$DEMO_DIR"

echo
echo "--- [1] pwd (Print Working Directory) ---"
pwd

echo
echo "--- [2] mkdir -p (Create nested directories) ---"
mkdir -p projects/os_lab/src projects/os_lab/docs backup
ls -R

echo
echo "--- [3] touch & redirection (Create files) ---"
touch projects/os_lab/docs/notes.txt
echo "CSA0410 Operating Systems Lab" > projects/os_lab/docs/readme.txt
echo "Process management and scheduling" >> projects/os_lab/docs/readme.txt
echo "int main() { return 0; }" > projects/os_lab/src/main.c
ls -la projects/os_lab/docs

echo
echo "--- [4] cat, head, tail, wc (Inspect file contents) ---"
echo "cat readme.txt:"
cat projects/os_lab/docs/readme.txt
echo "wc readme.txt (lines words bytes):"
wc projects/os_lab/docs/readme.txt

echo
echo "--- [5] cp (Copy file & directory) ---"
cp projects/os_lab/docs/readme.txt backup/readme_copy.txt
cp -r projects/os_lab/src backup/src_copy
ls -la backup

echo
echo "--- [6] mv (Move / Rename file) ---"
mv backup/readme_copy.txt backup/readme_renamed.txt
ls -la backup

echo
echo "--- [7] find (Search files by extension) ---"
find . -type f | sort

echo
echo "--- [8] ln -s (Create symbolic link) ---"
ln -s "$DEMO_DIR/projects/os_lab/docs/readme.txt" readme_link.txt
ls -l readme_link.txt

echo
echo "--- [9] rm & rmdir (Delete file and empty directory) ---"
mkdir empty_dir
rmdir empty_dir
rm readme_link.txt backup/readme_renamed.txt
echo "Remaining files after cleanup:"
find . -type f | sort

echo
echo "Experiment 1 completed successfully."
