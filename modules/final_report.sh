#!/bin/bash

# Determine the absolute path to the project root
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ "$1" == "generate" ]; then
    REPORT_FILE="$DIR/reports/system_report_$(date +%Y%m%d_%H%M%S).txt"
    echo "Generating full system report..."
    
    {
        echo "=================================================="
        echo "      UNIVERSITY SERVER - FULL SYSTEM REPORT"
        echo "      Generated on: $(date)"
        echo "=================================================="
        
        echo -e "\n[1] ONLINE USERS"
        who
        
        echo -e "\n[2] MEMORY STATUS"
        free -h
        
        echo -e "\n[3] TOP 5 MEMORY EATING PROCESSES"
        ps aux --sort=-%mem | head -n 6
        
        echo -e "\n[4] DISK USAGE"
        df -h /
        
        echo -e "\n================= END OF REPORT =================="
    } > "$REPORT_FILE"
    
    echo "Success! Report saved to: $REPORT_FILE"

elif [ "$1" == "cron" ]; then
    echo "=== SETTING UP AUTO-MONITORING ==="
    # Creates a cron job that runs the generate report command every 30 minutes
    CRON_CMD="*/30 * * * * cd $DIR && bash modules/final_report.sh generate"
    
    # Check if the cron job already exists to avoid duplicates
    if crontab -l 2>/dev/null | grep -q "final_report.sh"; then
        echo "Cron job is already running!"
    else
        (crontab -l 2>/dev/null; echo "$CRON_CMD") | crontab -
        echo "Auto-monitoring activated. A new report will generate every 30 minutes."
    fi
fi
