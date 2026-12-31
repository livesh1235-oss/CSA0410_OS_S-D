#!/bin/bash
# Experiment 12: Development of Shell Scripts for User Account and Group Management
# Course: CSA0410 - Operating Systems (CO1)
#
# Safely inspects current system user/group details and demonstrates full
# add/modify/group/lock/delete lifecycle using an isolated local database
# so system accounts are NOT altered (and no sudo is required).

set -euo pipefail

DB_DIR=$(mktemp -d /tmp/os_exp12.XXXXXX)
trap 'rm -rf "$DB_DIR"' EXIT
USERS_DB="$DB_DIR/users.db"
GROUPS_DB="$DB_DIR/groups.db"
touch "$USERS_DB" "$GROUPS_DB"

echo "============================================================"
echo " Exp 12: User Account and Group Management"
echo "============================================================"

echo
echo "--- [1] Current System Account Inspection ---"
echo "Current User : $(whoami)"
echo "User ID Info : $(id)"
echo "Group List   : $(groups)"
echo "Shell        : $SHELL"

echo
echo "--- [2] Group & User Lifecycle Simulation (Safe Sandbox DB) ---"
NEXT_UID=2001
NEXT_GID=3001

add_group() {
    local gname=$1
    echo "${gname}:${NEXT_GID}:" >> "$GROUPS_DB"
    echo "[GROUP ADD] $gname (GID=$NEXT_GID)  | Linux: sudo groupadd $gname"
    NEXT_GID=$((NEXT_GID + 1))
}

add_user() {
    local uname=$1 gname=$2
    echo "${uname}:${NEXT_UID}:${gname}:ACTIVE:/home/${uname}" >> "$USERS_DB"
    echo "[USER ADD ] $uname (UID=$NEXT_UID, group=$gname) | Linux: sudo useradd -m -g $gname $uname"
    NEXT_UID=$((NEXT_UID + 1))
}

add_user_to_group() {
    local uname=$1 gname=$2
    awk -F: -v g="$gname" -v u="$uname" 'BEGIN{OFS=":"}
        $1==g { $3 = ($3=="" ? u : $3 "," u) }
        { print }
    ' "$GROUPS_DB" > "${GROUPS_DB}.tmp" && mv "${GROUPS_DB}.tmp" "$GROUPS_DB"
    echo "[GROUP MOD] Added $uname -> $gname | Linux: sudo usermod -aG $gname $uname"
}

lock_user() {
    local uname=$1
    awk -F: -v u="$uname" 'BEGIN{OFS=":"}
        $1==u { $4="LOCKED" }
        { print }
    ' "$USERS_DB" > "${USERS_DB}.tmp" && mv "${USERS_DB}.tmp" "$USERS_DB"
    echo "[USER LOCK] Locked account $uname | Linux: sudo usermod -L $uname"
}

delete_user() {
    local uname=$1
    grep -v "^${uname}:" "$USERS_DB" > "${USERS_DB}.tmp" && mv "${USERS_DB}.tmp" "$USERS_DB"
    echo "[USER DEL ] Deleted account $uname | Linux: sudo userdel -r $uname"
}

add_group "developers"
add_group "os_students"
add_user "arun" "developers"
add_user "priya" "os_students"
add_user_to_group "priya" "developers"
lock_user "arun"

echo
echo "--- [3] Current Simulated Accounts & Groups ---"
echo "Users DB (user:uid:group:status:home):"
cat "$USERS_DB"
echo "Groups DB (group:gid:members):"
cat "$GROUPS_DB"

echo
echo "--- [4] Deleting User Account ---"
delete_user "arun"
echo "Updated Users DB:"
cat "$USERS_DB"

echo
echo "--- [5] macOS Equivalent Reference ---"
echo "List local users : dscl . -list /Users"
echo "List local groups: dscl . -list /Groups"
echo "Create user      : sudo sysadminctl -addUser <name> -fullName '<Name>' -password <pass>"

echo
echo "Experiment 12 completed successfully."
