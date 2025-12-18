#!/bin/bash

# =================================================================
# CursorLab (MouseTracking) Setup Script
# Description: Automates container build and stimulus data sync.
# =================================================================

echo "=========================================="
echo "🖱️  Initializing CursorLab Environment"
echo "=========================================="

# 1. PRE-FLIGHT CHECKS
# -----------------------------------------------------------------
# Check if Singularity is installed
if ! command -v singularity &> /dev/null; then
    echo "❌ Error: Singularity/Apptainer not found."
    echo "   Required for containerized research. Please install it first."
    exit 1
fi

# Check for wget (needed for data pulling)
if ! command -v wget &> /dev/null; then
    echo "⚠️  wget not found. Attempting to install..."
    sudo apt-get install wget -y
fi

# 2. CONTAINER SETUP (Build vs. Pull)
# -----------------------------------------------------------------
CONT_NAME="psiturk.sif"

if [ -f "$CONT_NAME" ]; then
    echo "✅ Container $CONT_NAME already exists. Skipping build."
else
    echo "📦 Building singularity container from source..."
    # We use /var/tmp to ensure there is enough space for the build
    SINGULARITY_TMPDIR=/var/tmp sudo -E singularity build "$CONT_NAME" Singularity
    
    if [ $? -ne 0 ]; then
        echo "❌ Build failed. Check your Singularity definition file."
        exit 1
    fi
fi

# 3. DATA SYNCHRONIZATION (Stimulus Pull)
# -----------------------------------------------------------------
# We only download if the images folder is missing or empty
TARGET_DIR="psiturk/static/images/"

if [ ! -d "$TARGET_DIR" ] || [ -z "$(ls -A $TARGET_DIR)" ]; then
    echo "🖼️  Pulling stimulus data from Google Drive..."
    
    # Secure download using your original Drive ID
    wget --load-cookies /tmp/cookies.txt "https://docs.google.com/uc?export=download&confirm=$(wget --quiet --save-cookies /tmp/cookies.txt --keep-session-cookies --no-check-certificate 'https://docs.google.com/uc?export=download&id=125jyebnjrvxP4OTI2q0oCxjC0VoG7CId' -O- | sed -rn 's/.*confirm=([0-9A-Za-z_]+).*/\1\n/p')&id=125jyebnjrvxP4OTI2q0oCxjC0VoG7CId" -O "images.zip" && rm -rf /tmp/cookies.txt
    
    # Unpack and cleanup
    mkdir -p "$TARGET_DIR"
    unzip -q images.zip
    mv images/* "$TARGET_DIR"
    rm -rf images images.zip
    echo "✅ Stimulus data synchronized successfully."
else
    echo "✅ Stimulus data already present in $TARGET_DIR"
fi

echo "=========================================="
echo "🎉 SETUP COMPLETE: Run './start_local.sh' to begin."
echo "=========================================="