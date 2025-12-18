#!/bin/bash

# =================================================================
# CursorLab Cleanup Utility
# Description: Resets the local database and clears logs/cache.
# =================================================================

echo "🗑️  Preparing to reset local experiment data..."

# Confirm with user to prevent accidental data loss
read -p "Are you sure you want to delete the database and logs? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]
then
    echo "❌ Reset cancelled."
    exit 1
fi

# 1. Kill any running psiturk servers
fuser -k 22361/tcp &> /dev/null

# 2. Remove transient files
echo "🧹 Removing database and log files..."
rm -f participants.db
rm -f psiturk.log
rm -rf __pycache__/
rm -rf psiturk/static/images/.DS_Store

echo "✅ Reset complete. Your environment is clean."