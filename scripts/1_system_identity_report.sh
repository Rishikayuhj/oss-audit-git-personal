#!/bin/bash
# Script 1: System Identity Report
# Author: Rishika | Course: Open Source Software

# --- Student/project variables ---
STUDENT_NAME="Rishika"
REG_NO="24BCE11237"
SOFTWARE_CHOICE="Git"

# --- System information ---
KERNEL="$(uname -r)"
USER_NAME="$(whoami)"
HOME_DIR="$HOME"
UPTIME_INFO="$(uptime -p)"
CURRENT_TIME="$(date '+%d-%m-%Y %H:%M:%S')"

# Distro detection from os-release if present.
if [ -f /etc/os-release ]; then
  DISTRO_NAME="$(. /etc/os-release && echo "$PRETTY_NAME")"
else
  DISTRO_NAME="Unknown Linux Distribution"
fi

echo "==============================================="
echo " Open Source Audit - System Identity Report"
echo "==============================================="
echo " Student       : $STUDENT_NAME"
echo " Registration  : $REG_NO"
echo " Software      : $SOFTWARE_CHOICE"
echo "-----------------------------------------------"
echo " Distribution  : $DISTRO_NAME"
echo " Kernel        : $KERNEL"
echo " User          : $USER_NAME"
echo " Home Directory: $HOME_DIR"
echo " Uptime        : $UPTIME_INFO"
echo " Date/Time     : $CURRENT_TIME"
echo " OS License    : Linux kernel is licensed under GPL v2."
echo "==============================================="

