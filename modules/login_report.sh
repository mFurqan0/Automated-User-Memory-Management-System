#!/bin/bash

read -p "Enter username to check: " username

if ! id "$username" &>/dev/null; then
    echo "Error: User '$username' does not exist in the system."
    exit 1
fi

if [ "$1" == "lastlogin" ]; then
    echo "=== LAST 5 LOGINS FOR $username ==="
    last -n 5 "$username" | head -n 5
    
    echo -e "\n=== LAST SEEN ==="
    lastlog -u "$username"

elif [ "$1" == "activity" ]; then
    echo "=== ACTIVE PROCESSES FOR $username ==="
    # Shows all running processes for this specific user
    ps -u "$username" -o pid,pcpu,pmem,stat,time,command
    
    if [ $(ps -u "$username" | wc -l) -le 1 ]; then
        echo "User is currently not running any active processes."
    fi
fi
