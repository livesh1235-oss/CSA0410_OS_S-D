#!/bin/bash
# Experiment 10: Development of Shell Scripts for Automated File Backup and Recovery
# Course: CSA0410 - Operating Systems (CO1)

set -euo pipefail

WORK_DIR=$(mktemp -d /tmp/os_exp10.XXXXXX)
trap 'rm -rf "$WORK_DIR"' EXIT

SRC_DIR="$WORK_DIR/data"
BACKUP_DIR="$WORK_DIR/backups"
RESTORE_DIR="$WORK_DIR/restored"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
ARCHIVE="$BACKUP_DIR/data_backup_${TIMESTAMP}.tar.gz"
CHECKSUM_FILE="${ARCHIVE}.sha256"

hash_file() {
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$1" | awk '{print $1}'
    else
        shasum -a 256 "$1" | awk '{print $1}'
    fi
}

echo "============================================================"
echo " Exp 10: Automated File Backup and Recovery"
echo "============================================================"

# 1. Setup sample source data
mkdir -p "$SRC_DIR/docs" "$BACKUP_DIR" "$RESTORE_DIR"
echo "OS Lab Report - Draft 1" > "$SRC_DIR/docs/report.txt"
echo "user=livesh,role=student" > "$SRC_DIR/config.cfg"
printf "1,Process,Running\n2,IO,Waiting\n" > "$SRC_DIR/tasks.csv"

echo
echo "--- [1] Original Source Files ---"
(cd "$SRC_DIR" && find . -type f | sort)

# 2. Automated Backup
echo
echo "--- [2] Creating Compressed Backup Archive ---"
tar -czf "$ARCHIVE" -C "$SRC_DIR" .
ARCHIVE_SIZE=$(wc -c < "$ARCHIVE" | tr -d ' ')
ORIGINAL_HASH=$(hash_file "$ARCHIVE")
echo "$ORIGINAL_HASH" > "$CHECKSUM_FILE"
echo "Archive created : $(basename "$ARCHIVE")"
echo "Archive size    : ${ARCHIVE_SIZE} bytes"
echo "SHA-256         : $ORIGINAL_HASH"

# 3. Verify archive contents
echo
echo "--- [3] Verifying Archive Contents & Checksum ---"
tar -tzf "$ARCHIVE" | sort
VERIFY_HASH=$(hash_file "$ARCHIVE")
SAVED_HASH=$(cat "$CHECKSUM_FILE")
if [ "$VERIFY_HASH" = "$SAVED_HASH" ]; then
    echo "Checksum status : VERIFIED (OK)"
else
    echo "Checksum status : FAILED!"
    exit 1
fi

# 4. Simulate accidental deletion
echo
echo "--- [4] Simulating Data Loss (Deleting report.txt & config.cfg) ---"
rm "$SRC_DIR/docs/report.txt" "$SRC_DIR/config.cfg"
echo "Remaining source files:"
(cd "$SRC_DIR" && find . -type f | sort)

# 5. Automated Recovery
echo
echo "--- [5] Recovering Files from Backup ---"
tar -xzf "$ARCHIVE" -C "$RESTORE_DIR"
echo "Recovered files:"
(cd "$RESTORE_DIR" && find . -type f | sort)
echo "Recovered report.txt content: $(cat "$RESTORE_DIR/docs/report.txt")"

# 6. Retention summary
echo
echo "--- [6] Backup Directory Listing ---"
ls -lh "$BACKUP_DIR"

echo
echo "Experiment 10 completed successfully."
