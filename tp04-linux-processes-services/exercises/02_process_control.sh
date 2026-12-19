#!/bin/bash

# TP04 - Exercise 02: Process Control

set -e

echo "LINUX PROCESS CONTROL"
echo "---------------------"

echo ""
echo "1. Starting a background test process..."

sleep 300 &
PROCESS_PID=$!

echo "Process started with PID: $PROCESS_PID"

echo ""
echo "2. Verifying the process..."

ps -p "$PROCESS_PID" -o pid,ppid,stat,comm

echo ""
echo "3. Sending SIGTERM..."

kill -15 "$PROCESS_PID"

sleep 1

if kill -0 "$PROCESS_PID" 2>/dev/null; then
    echo "Process is still running."
else
    echo "SUCCESS: Process terminated gracefully."
fi

echo ""
echo "Process control exercise completed."
