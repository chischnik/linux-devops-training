#!/bin/bash

# TP01 - Exercise 04: Redirections and Logs

set -e

LOG_DIR="$HOME/tp01-logs"
LOG_FILE="$LOG_DIR/application.log"

echo "REDIRECTIONS AND LOGS EXERCISE"
echo "------------------------------"

mkdir -p "$LOG_DIR"

echo "Application started" > "$LOG_FILE"

echo "Checking database connection" >> "$LOG_FILE"
echo "Checking web service" >> "$LOG_FILE"
echo "Application running successfully" >> "$LOG_FILE"

echo "Log file content:"
cat "$LOG_FILE"

echo "Log file information:"
ls -lh "$LOG_FILE"

echo "Log exercise completed."
