#!/bin/bash
# Author: krishau (24BCE10942)
# Purpose: Accept a target log file as $1. Add a comment suggesting a realistic log path for Python.
# Use a 'while read' loop to count occurrences of a keyword ($2), then use 'tail' to print the last 5 matches.

echo "================================================================================"
echo "                   Python AUDIT - LOG FILE ANALYZER               "
echo "================================================================================"

# Suggest a realistic log path for Python: /var/log/syslog
LOG_FILE=$1
KEYWORD=$2
echo "Analyzing log file: $LOG_FILE"

count=0
while read -r line; do
    if [[ $line == *$KEYWORD* ]]; then
        ((count++))
    fi
done < $LOG_FILE
echo "Keyword '$KEYWORD' found $count times in the log file."

tail -n 5 $LOG_FILE | grep $KEYWORD
echo "================================================================================"