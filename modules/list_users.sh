#!/bin/bash

echo "=== CURRENTLY ONLINE USERS ==="
who

echo -e "\n=== ALL SYSTEM USERS (Standard Accounts) ==="
# Grabs users with UID >= 1000 from /etc/passwd (standard users)
awk -F':' -v uid_min="$(grep '^UID_MIN' /etc/login.defs | awk '{print $2}')" \
    '{ if ($3 >= uid_min && $3 != 65534) print "Username: "$1" | UID: "$3 }' /etc/passwd
