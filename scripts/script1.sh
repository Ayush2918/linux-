#!/bin/bash
# Script 1: System Identity Report
# Author: Ayush Srivastava | 24BCY10192 | Course: Open Source Software

# --- Variables ---
STUDENT_NAME="Ayush Srivastava 24bcy10192"
SOFTWARE_CHOICE="Git"

# --- Fetch system information using command substitution ---
KERNEL=$(uname -r)           # get kernel version
USER_NAME=$(whoami)          # get current logged-in user
UPTIME=$(uptime -p)          # get system uptime in human-readable form
DATE=$(date)                 # get current date and time
HOME_DIR=$HOME               # get home directory of current user
DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')  # get distro name

# --- Display formatted output ---
echo "================================"
echo " Open Source Audit — $STUDENT_NAME"
echo "================================"
echo "Software : $SOFTWARE_CHOICE"
echo "Distro   : $DISTRO"
echo "Kernel   : $KERNEL"
echo "User     : $USER_NAME"
echo "Home     : $HOME_DIR"
echo "Uptime   : $UPTIME"
echo "Date     : $DATE"
echo "License  : Linux OS is under GPLv2"
echo "================================"
