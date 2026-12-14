#!/bin/bash

if [ "$1" == "create" ]; then
    echo "=== CREATE NEW USER ==="
    read -p "Enter new username to create: " username
    
    if id "$username" &>/dev/null; then
        echo "Error: User '$username' already exists!"
    else
        sudo useradd -m -s /bin/bash "$username"
        sudo passwd "$username"
        echo "Success: User '$username' created."
    fi

elif [ "$1" == "delete" ]; then
    echo "=== DELETE USER ==="
    read -p "Enter username to delete: " username
    
    if id "$username" &>/dev/null; then
        sudo userdel -r "$username"
        echo "Success: User '$username' and their home directory have been deleted."
    else
        echo "Error: User '$username' does not exist!"
    fi
fi
