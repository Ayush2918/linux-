#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Ayush Srivastava | 24BCY10192 | Course: Open Source Software

echo "Answer three questions to generate your open source manifesto."
echo ""

# --- Take interactive input from the user ---
read -p "1. One open-source tool you use every day: " TOOL
read -p "2. In one word, what does freedom mean to you? " FREEDOM
read -p "3. One thing you would build and share freely: " BUILD

# --- Capture current date and set output filename ---
DATE=$(date '+%d %B %Y')
USER=$(whoami)
OUTPUT="manifesto_$USER.txt"

# --- Compose manifesto and write to file using redirection ---
echo "Open Source Manifesto"          > $OUTPUT   # > overwrites the file
echo "Date: $DATE"                   >> $OUTPUT   # >> appends to the file
echo ""                              >> $OUTPUT
echo "I use $TOOL every day, which represents the power of open collaboration." >> $OUTPUT
echo "For me, freedom means $FREEDOM in the digital world."                     >> $OUTPUT
echo "In the future, I aim to build $BUILD and share it openly."                >> $OUTPUT
echo "I believe open source drives innovation and collective growth."            >> $OUTPUT

# --- Display result ---
echo ""
echo "Manifesto saved to $OUTPUT"
echo "--------------------------"
cat $OUTPUT   # print the saved manifesto to terminal
