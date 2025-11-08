#!/bin/bash

echo "==== Maintenance Menu ===="
echo "1) Backup"
echo "2) Update & Clean"
echo "3) Log Monitor"
echo "4) Exit"
echo "=========================="

read -p "Choose an option: " choice

if [ "$choice" = "1" ]; then
    ./day1.sh
elif [ "$choice" = "2" ]; then
    ./day2.sh
elif [ "$choice" = "3" ]; then
    ./day4.sh
elif [ "$choice" = "4" ]; then
    echo "Goodbye!"
else
    echo "Invalid option."
fi

