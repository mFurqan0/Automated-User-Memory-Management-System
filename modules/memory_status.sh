#!/bin/bash

if [ "$1" == "status" ]; then
    echo "=== FULL SYSTEM MEMORY STATUS ==="
    free -h

elif [ "$1" == "peruser" ]; then
    echo "=== MEMORY USAGE BY USER ==="
    # Sums up memory usage per user using awk, converts KB to MB, and formats cleanly
    ps aux | awk 'NR>1 {usage[$1] += $6} END {for (u in usage) print u, usage[u]/1024}' | \
    sort -k2 -nr | \
    awk '{printf "User: %-15s | Memory Used: %6.2f MB\n", $1, $2}'
fi
