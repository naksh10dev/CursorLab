#!/bin/bash

# =================================================================
# CursorLab (MouseTracking) Launcher
# Description: Validates environment and launches the PsiTurk server.
# =================================================================

CONT_NAME="psiturk.sif"
PORT=22361

echo "=========================================="
echo "🚀 Launching CursorLab Local Server"
echo "=========================================="

# 1. Validation Checks
if [ ! -f "$CONT_NAME" ]; then
    echo "⚠️  Container not found! Running setup first..."
    bash setup.sh
fi

if [ ! -d "psiturk/static/images/" ]; then
    echo "⚠️  Stimulus data missing! Running setup..."
    bash setup.sh
fi

# 2. Network Cleanup
# Kills any process already running on the PsiTurk port to prevent 'Address in Use' errors.
if lsof -Pi :$PORT -sTCP:LISTEN -t >/dev/null ; then
    echo "🧹 Port $PORT is busy. Cleaning up existing processes..."
    fuser -k $PORT/tcp
fi

# 3. Execution
echo "🖥️  Server starting at http://localhost:$PORT"
echo "💡 To stop the server, press Ctrl+C"
echo "------------------------------------------"

# Execute psiturk within the singularity container
singularity exec "$CONT_NAME" psiturk server