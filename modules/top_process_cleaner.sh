#!/bin/bash

if [ "$1" == "top" ]; then
    echo "=== TOP 10 MEMORY CONSUMING PROCESSES ==="
    # Sorts by %mem descending, grabs top 11 lines (header + 10 processes)
    ps aux --sort=-%mem | awk 'NR<=11 {print $1, $2, $3, $4, $11}' | column -t

elif [ "$1" == "clean" ]; then
    echo "=== AUTO MEMORY CLEANER ==="
    
    # Calculate RAM usage percentage
    total=$(free | grep Mem | awk '{print $2}')
    used=$(free | grep Mem | awk '{print $3}')
    pct=$(( 100 * used / total ))
    
    echo "Current Memory Usage: $pct%"
    
    if [ "$pct" -ge 80 ]; then
        echo "Memory usage is above 80%. Initiating automated cleanup..."
        # Safely drops pagecache, dentries, and inodes without affecting running apps
        sudo sync
        echo 3 | sudo tee /proc/sys/vm/drop_caches > /dev/null
        echo "Cleanup complete! New memory status:"
        free -h
    else
        echo "Memory usage is stable (under 80%). No cleanup necessary."
    fi
fi
