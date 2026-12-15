#!/bin/bash

# TP01 - Exercise 03: File Management

set -e

WORK_DIR="$HOME/tp01-file-management"

echo "FILE MANAGEMENT EXERCISE"
echo "------------------------"

mkdir -p "$WORK_DIR"
cd "$WORK_DIR"

echo "Creating files..."
touch notes.txt commands.txt

echo "Writing content..."
echo "Linux file management practice" > notes.txt
echo "mkdir, touch, cp, mv, cat and rm" > commands.txt

echo "Copying a file..."
cp notes.txt notes_backup.txt

echo "Renaming a file..."
mv commands.txt linux_commands.txt

echo "Displaying file content..."
cat notes.txt
cat linux_commands.txt

echo "Current directory contents:"
ls -lh

echo "File management exercise completed."
