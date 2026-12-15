#!/bin/bash

# TP01 - Exercise 05: File Search

set -e

PROJECT_DIR="$HOME/formation-linux/projet-devops"

echo "FILE SEARCH EXERCISE"
echo "--------------------"

echo "Searching for Markdown files:"
find "$PROJECT_DIR" -type f -name "*.md"

echo ""
echo "Searching for Bash scripts:"
find "$PROJECT_DIR" -type f -name "*.sh"

echo ""
echo "Searching for log files:"
find "$PROJECT_DIR" -type f -name "*.log"

echo ""
echo "File search exercise completed."
