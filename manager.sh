#!/bin/bash

# Ensure directories exist
mkdir -p modules reports

while true; do
    clear
    echo "=========================================="
    echo "     UNIVERSITY SERVER - ADMIN PANEL"
    echo "=========================================="
    echo "--- USER MANAGEMENT ---"
    echo "1. List All Users & Who is Online"
    echo "2. Create New User"
    echo "3. Delete User"
    echo "4. Check Last Login of a User"
    echo "5. Show User Activity Report"
    echo ""
    echo "--- MEMORY MANAGEMENT ---"
    echo "6. Show Full Memory Status (RAM/SWAP)"
    echo "7. Show How Much Memory Each User is Using"
    echo "8. Show Top 10 Memory Eating Processes"
    echo "9. Auto Clean Memory If Full"
    echo ""
    echo "--- AUTOMATION ---"
    echo "10. Generate Full System Report"
    echo "11. Setup Auto-Monitoring (Every 30 mins)"
    echo "12. Exit"
    echo "=========================================="
    read -p "Enter your choice [1-12]: " choice

    case $choice in
        1) bash modules/list_users.sh ;;
        2) bash modules/create_delete.sh create ;;
        3) bash modules/create_delete.sh delete ;;
        4) bash modules/login_report.sh lastlogin ;;
        5) bash modules/login_report.sh activity ;;
        6) bash modules/memory_status.sh status ;;
        7) bash modules/memory_status.sh peruser ;;
        8) bash modules/top_process_cleaner.sh top ;;
        9) bash modules/top_process_cleaner.sh clean ;;
        10) bash modules/final_report.sh generate ;;
        11) bash modules/final_report.sh cron ;;
        12) echo "Exiting Admin Panel. Goodbye!"; exit 0 ;;
        *) echo "Invalid option. Please enter a number between 1 and 12." ;;
    esac
    
    echo ""
    read -p "Press Enter to return to the main menu..."
done
