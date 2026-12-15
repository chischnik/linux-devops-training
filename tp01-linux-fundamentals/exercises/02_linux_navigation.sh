#!/bin/bash

# TP01 - Exercise 02: Linux Navigation

echo "LINUX NAVIGATION EXERCISE"
echo "-------------------------"

echo "Current directory:"
pwd

echo "Home directory:"
cd "$HOME" || exit 1
pwd

echo "Project directory:"
cd "$HOME/formation-linux/projet-devops" || exit 1
pwd

echo "Project contents:"
ls -la

echo "Navigation exercise completed."
