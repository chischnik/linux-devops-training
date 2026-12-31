#!/bin/bash

# Interactive package maintenance tool.

if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Administrator privileges are required."
    echo "Please run this script using: sudo $0"
    exit 1
fi

echo "========================================"
echo "       PACKAGE MAINTENANCE TOOL"
echo "========================================"
echo
echo "1. Install a package"
echo "2. Remove a package"
echo "3. Clean unused packages"
echo "4. Show package information"
echo "5. Exit"
echo

read -rp "Choose an option (1-5): " CHOICE

case "$CHOICE" in
    1)
        read -rp "Enter package name: " PACKAGE
        if [[ -z "$PACKAGE" ]]; then
            echo "ERROR: Package name cannot be empty."
            exit 1
        fi
        read -rp "Confirm installation of $PACKAGE? (y/n): " CONFIRM
        if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
            apt-get install "$PACKAGE"
        else
            echo "Installation cancelled."
        fi
        ;;
    2)
        read -rp "Enter package name: " PACKAGE
        if [[ -z "$PACKAGE" ]]; then
            echo "ERROR: Package name cannot be empty."
            exit 1
        fi
        read -rp "Confirm removal of $PACKAGE? (y/n): " CONFIRM
        if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
            apt-get remove "$PACKAGE"
        else
            echo "Removal cancelled."
        fi
        ;;
    3)
        read -rp "Confirm removal of unused packages? (y/n): " CONFIRM
        if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
            apt-get autoremove
        else
            echo "Cleanup cancelled."
        fi
        ;;
    4)
        read -rp "Enter package name: " PACKAGE
        if [[ -z "$PACKAGE" ]]; then
            echo "ERROR: Package name cannot be empty."
            exit 1
        fi
        apt-cache show "$PACKAGE" | head -n 20
        ;;
    5)
        echo "Exiting package maintenance tool."
        exit 0
        ;;
    *)
        echo "ERROR: Invalid option."
        exit 1
        ;;
esac
