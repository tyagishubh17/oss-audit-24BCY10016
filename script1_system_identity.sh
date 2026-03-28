#!/bin/bash

#Script 1: System Identity Report

#Course: Open Source Software 
#Description: Displays a welcome screen with system info,
#             the logged-in user, uptime, and OS license info.


#Defined variables 
STUDENT_NAME="SHUBH TYAGI"       # Replace with your actual name
REG_NO="24BCY10016"           # Replace with your registration number
SOFTWARE_CHOICE="VLC Media Player" # The software we audited

#uname -r gives the kernel release version 
KERNEL=$(uname -r)

#whoami returns the username of whoever is running this script
USER_NAME=$(whoami)

#The HOME variable is set automatically by Linux for every user
USER_HOME=$HOME

#uptime -p gives system uptime like "up 2 hours, 34 minutes"
UPTIME=$(uptime -p)

#date with a format string gives us timestamp
CURRENT_DATE=$(date '+%A, %d %B %Y')
CURRENT_TIME=$(date '+%H:%M:%S')

#lsb_release -ds gives the full distribution description
#If lsb_release is not available, then we fall back to reading /etc/os-release
if command -v lsb_release &>/dev/null; then
    DISTRO=$(lsb_release -ds)
else
    #-r reads one line at a time, sourcing the file gives us the variables
    DISTRO=$(grep -oP '(?<=PRETTY_NAME=").*(?=")' /etc/os-release)
fi

#The Linux kernel is licensed under GPL v2 
OS_LICENSE="GNU General Public License version 2 (GPL v2)"

#This is the Welcome screen

echo "Script 1 — SYSTEM IDENTITY REPORT"
echo "Student  : $STUDENT_NAME ($REG_NO)"
echo "Software : $SOFTWARE_CHOICE"
echo "SYSTEM INFORMATION"

#Distro(Distribution) name — tells us which Linux distribution we are running our scripts on
echo "Distribution  : $DISTRO"

#Kernel version — the core of the OS
echo "Kernel Version: $KERNEL"

echo "USER INFORMATION"
#Who is currently logged in and where their files are located
echo "Logged-in User : $USER_NAME"
echo "Home Directory : $USER_HOME"

echo "TIME & UPTIME"
echo "Date   : $CURRENT_DATE"
echo "Time   : $CURRENT_TIME"

#Uptime tells us how long the system has been running without a reboot
echo "Uptime : $UPTIME"


echo "OPEN SOURCE LICENSE"

#The Linux kernel is free software.
#GPL v2 means anyone can read, modify, and share it, but must keep it open.
echo "This OS is powered by the Linux kernel."
echo "License: $OS_LICENSE"
echo "GPL v2 guarantees four freedoms:"
echo "    1. Freedom to run the program for any purpose"
echo "    2. Freedom to study and modify the source code"
echo "    3. Freedom to share copies with others"
echo "    4. Freedom to share your modified versions"
echo "SCRIPT 1 ends here..."
