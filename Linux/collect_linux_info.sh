#!/bin/bash
# collect_linux_info.sh - saves the Q1 command outputs to Linux/commands_output.txt
# Author: Tanishk Choudhary
# Usage (from the DeveloperPortfolio folder): ./Linux/collect_linux_info.sh

cd "$(dirname "$0")/.." || exit 1
OUT="Linux/commands_output.txt"

echo "Linux Command Outputs - generated on $(date)" > "$OUT"

run() {
    echo "" >> "$OUT"
    echo "==================================================" >> "$OUT"
    echo "\$ $1" >> "$OUT"
    echo "==================================================" >> "$OUT"
    bash -c "$1" >> "$OUT" 2>&1
}

run "ls -la ~"
run "ps aux | head -10"
run "df -h"
run "free -h"

echo "Saved command outputs to $OUT"
