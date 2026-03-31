#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Ayush Srivastava | 24BCY10192 | Course: Open Source Software

# --- List of key system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Audit Report"
echo "----------------------"

# --- Loop through each directory in the array ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, group using awk
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        # Get human-readable disk usage, suppress permission errors
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist on this system"
    fi
done

echo "----------------------"

# --- Check if Git config file exists and show its permissions ---
GIT_CONFIG="$HOME/.gitconfig"
if [ -f "$GIT_CONFIG" ]; then
    echo "Git config found: $(ls -la $GIT_CONFIG)"
else
    echo "No .gitconfig found in home directory"
fi
