#!/bin/bash
#Script 4: Log File Analyzer
#Author: SHUBH TYAGI | Reg No: 24BCY10016
#Course: Open Source Software 
#Description: Reads a log file line by line, counts occurrences
#             of a given keyword, prints matching lines summary,
#             and retries if the file turns out to be empty.

#Usage:
#   ./script4_log_analyzer.sh /var/log/syslog
#   ./script4_log_analyzer.sh /var/log/syslog WARNING


#Command-line arguments
#$1 is the first argument passed to the script (the log file path)
#$2 is the optional second argument (the keyword to search for)
#${2:-"error"} means: use $2 if provided, otherwise default to "error"

LOGFILE=$1
KEYWORD=${2:-"error"}

#Counters (increment these inside the loop)
COUNT=0           #number of lines containing the keyword
TOTAL_LINES=0     #total lines processed

#Colours for good looking terminal output
RED='\e[1;31m'
GREEN='\e[1;32m'
YELLOW='\e[1;33m'
CYAN='\e[1;36m'
RESET='\e[0m'


echo -e "${CYAN}LOG FILE ANALYZER${RESET}"

#Validate that a filename was actually provided
if [ -z "$LOGFILE" ]; then
    echo -e "${RED}ERROR:${RESET} No log file specified."
    echo "Usage: $0 /path/to/logfile [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

#Check that the file exists and is a regular file
#-f returns true only if the path exists AND is a regular file
#(not a directory, not a device, etc.)
if [ ! -f "$LOGFILE" ]; then
    echo -e "${RED}ERROR:${RESET} File '$LOGFILE' not found."
    echo "Common log files to try on Ubuntu"
    echo "    /var/log/syslog"
    echo "    /var/log/auth.log"
    echo "    /var/log/dpkg.log"
    echo "    /var/log/kern.log"
    exit 1
fi

#Do-while style retry loop for empty files
#Bash doesn't have a built-in do-while, so we simulate it:
#we run the body first, then check the condition at the bottom.
#If the file is empty, we wait 2 seconds and check again (up to 3 times).
#This is useful if the script is called on a log that's still being written.

RETRY=0
MAX_RETRIES=3
while true; do
    # wc -l counts the number of lines in the file
    # The result is piped through awk to extract just the number (not the filename)
    LINE_COUNT=$(wc -l < "$LOGFILE")

    if [ "$LINE_COUNT" -gt 0 ]; then
        #File has content, break out of the retry loop and proceed
        break
    fi

    RETRY=$((RETRY + 1))

    if [ "$RETRY" -ge "$MAX_RETRIES" ]; then
        echo -e "${YELLOW}WARNING:${RESET} '$LOGFILE' appears to be empty after $MAX_RETRIES checks."
        echo "There is nothing to analyse."
        exit 0
    fi

    echo -e "${YELLOW}File is empty. Retrying in 2 seconds... (attempt $RETRY/$MAX_RETRIES)${RESET}"
    sleep 2

done

#Report what we are about to analyze
FILE_SIZE=$(du -sh "$LOGFILE" | cut -f1)
LAST_MODIFIED=$(date -r "$LOGFILE" '+%d %B %Y at %H:%M:%S' 2>/dev/null || stat -c '%y' "$LOGFILE" 2>/dev/null | cut -d'.' -f1)

echo "Log file     : $LOGFILE"
echo "File size    : $FILE_SIZE"
echo "Last modified: $LAST_MODIFIED"
echo "Keyword      : '$KEYWORD'"
echo "  Scanning..."

#Main loop: Read the file line by line
#'while IFS= read -r LINE' is the standard way to read a file line by line.
#IFS= prevents leading/trailing whitespace from being stripped.
#-r prevents backslash sequences from being interpreted.
#'< "$LOGFILE"' redirects the file as input to the entire while loop.

while IFS= read -r LINE; do
    # Count every line we process
    TOTAL_LINES=$((TOTAL_LINES + 1))

    # grep -iq does a case-insensitive search (-i) quietly (-q, no output)
    # It returns exit code 0 if found, 1 if not found
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi

done < "$LOGFILE"

#Printing the Results

echo "SCAN RESULTS"
echo "Total lines scanned : $TOTAL_LINES"
echo -e "Keyword matches     : ${RED}$COUNT${RESET}  (keyword: '$KEYWORD')"

#Calculate match percentage using awk (bash can't do floating point math)
if [ "$TOTAL_LINES" -gt 0 ]; then
    PERCENT=$(awk "BEGIN {printf \"%.2f\", ($COUNT/$TOTAL_LINES)*100}")
    echo "Match rate          : $PERCENT%"
fi

#Show the last 5 matching lines
# This gives context: Knowing *what* matched is more useful than just the count.
# grep -i does a case-insensitive search and prints matching lines
# tail -5 takes only the last 5 results

echo "LAST 5 MATCHING LINES:"
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)
if [ -n "$MATCHES" ]; then
    # We print each match indented for readability
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo -e "${RED}>>>${RESET} $MATCH_LINE"
    done
else
    echo " (NO MATCH FOUND)"
fi


#Verdict based on match count

echo "  VERDICT"

if [ "$COUNT" -eq 0 ]; then
    echo -e "${GREEN}All clear.${RESET} No occurrences of '$KEYWORD' found in this log."
elif [ "$COUNT" -lt 10 ]; then
    echo -e "${YELLOW}Low occurrence.${RESET} $COUNT match(es) found — worth a quick look."
elif [ "$COUNT" -lt 50 ]; then
    echo -e "${YELLOW}Moderate occurrence.${RESET} $COUNT matches found — investigate further."
else
    echo -e "${RED}High occurrence.${RESET} $COUNT matches — this log has significant activity for '$KEYWORD'."
fi

echo "Script 4 Ends here..."
