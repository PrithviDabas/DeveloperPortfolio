#!/usr/bin/env bash
# sysinfo.sh — Displays student metadata and live Linux workstation diagnostics.

set -euo pipefail

STUDENT_NAME="Prithvi Dabas"
ROLL_NUMBER="2601410052"
UNIVERSITY="K.R. Mangalam University (B.Tech. CSE)"

echo "=================================================="
echo "           WORKSTATION DIAGNOSTIC REPORT          "
echo "=================================================="
echo "Student Name  : $STUDENT_NAME"
echo "Roll Number   : $ROLL_NUMBER"
echo "University    : $UNIVERSITY"
echo "Generated On  : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "--------------------------------------------------"
echo "Current User  : $(whoami)"
echo "Hostname      : $(hostname)"
echo "OS & Kernel   : $(uname -s) $(uname -r) ($(uname -m))"
echo "System Uptime : $(uptime -p)"
echo "CPU Cores     : $(nproc)"
echo "--------------------------------------------------"
echo "Memory Usage:"
free -h | awk 'NR==1 || NR==2 {print "  " $0}'
echo "--------------------------------------------------"
echo "Root Disk Usage:"
df -h / | awk 'NR==1 || NR==2 {print "  " $0}'
echo "=================================================="
