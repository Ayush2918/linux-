#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Ayush Srivastava | 24BCY10192 | Course: Open Source Software

# --- Package to inspect ---
PACKAGE="git"

echo "Checking package: $PACKAGE"
echo "--------------------------"

# --- Check if Git is installed using dpkg ---
if dpkg -l | grep -q "^ii  $PACKAGE"; then
    echo "$PACKAGE is installed."
    dpkg -l $PACKAGE | grep -E 'Version'   # display installed version
    echo "Location: $(which $PACKAGE)"      # display binary path
else
    echo "$PACKAGE is NOT installed."
fi

echo ""

# --- Case statement: print description for known FOSS packages ---
case $PACKAGE in
    git)     echo "Git: distributed version control system for open collaboration" ;;
    apache2) echo "Apache: open-source web server powering the internet" ;;
    mysql)   echo "MySQL: open-source relational database system" ;;
    vlc)     echo "VLC: open-source media player that plays anything" ;;
    *)       echo "Unknown package" ;;
esac
