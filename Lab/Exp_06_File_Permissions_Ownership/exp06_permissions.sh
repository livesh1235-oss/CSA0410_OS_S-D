#!/bin/bash
# Experiment 6: Implementation of File Permissions and Ownership Management
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

DEMO_DIR=$(mktemp -d /tmp/os_exp06.XXXXXX)
trap 'rm -rf "$DEMO_DIR"' EXIT
cd "$DEMO_DIR"

echo "============================================================"
echo " Exp 06: File Permissions and Ownership Management"
echo "============================================================"

print_meta() {
    local file=$1
    if [ "$(uname -s)" = "Darwin" ]; then
        stat -f "  %Sp (%Lp)  owner=%Su(%u)  group=%Sg(%g)  file=%N" "$file"
    else
        stat -c "  %A (%a)  owner=%U(%u)  group=%G(%g)  file=%n" "$file"
    fi
}

echo "echo 'Permission test file' > demo.txt"
echo "Permission test file" > demo.txt
echo "Initial state:"
print_meta demo.txt

echo
echo "--- [1] Symbolic chmod: chmod u+x,go-r demo.txt ---"
chmod u+x,go-r demo.txt
print_meta demo.txt

echo
echo "--- [2] Octal chmod: chmod 754 demo.txt ---"
chmod 754 demo.txt
print_meta demo.txt

echo
echo "--- [3] Octal chmod (read-only): chmod 444 demo.txt ---"
chmod 444 demo.txt
print_meta demo.txt
if [ -r demo.txt ] && [ ! -w demo.txt ]; then
    echo "  Verified: readable by owner, NOT writable by owner"
fi

echo
echo "--- [4] Restore writable permission: chmod 644 demo.txt ---"
chmod 644 demo.txt
print_meta demo.txt

echo
echo "--- [5] umask Demonstration ---"
CURRENT_UMASK=$(umask)
echo "Current umask : $CURRENT_UMASK"
touch default_file.txt
mkdir default_dir
echo "Newly created file with current umask:"
print_meta default_file.txt
echo "Newly created directory with current umask:"
print_meta default_dir

echo
echo "--- [6] Ownership Information & chown/chgrp Syntax ---"
echo "Current UID/User : $(id -u) ($(id -un))"
echo "Current GID/Group: $(id -g) ($(id -gn))"
chgrp "$(id -gn)" demo.txt
echo "After chgrp $(id -gn) demo.txt:"
print_meta demo.txt
echo "Note: Changing owner to a different user requires elevated privileges:"
echo "  Linux/macOS: sudo chown <new_user>:<new_group> demo.txt"

echo
echo "Experiment 6 completed successfully."
