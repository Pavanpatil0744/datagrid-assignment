#!/bin/bash

# Check if log file is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <log_file>"
  exit 1
fi

LOG_FILE=$1

if [ ! -f "$LOG_FILE" ]; then
  echo "Log file not found"
  exit 1
fi

# Extract IP addresses and show unique list
awk '{print $1}' "$LOG_FILE" | sort | uniq
