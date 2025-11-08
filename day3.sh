#!/bin/bash
log="/var/log/syslog"
pattern="ERROR|FAILED|CRITICAL"

echo "Monitoring log file: $log"
echo "Looking for: $pattern"
echo

tail -F "$log" | while read LINE
do
    
    echo "$LINE" | grep -E "$pattern" >/dev/null

    if [ $? -eq 0 ]; then
        echo "ALERT: $LINE"
    fi
done

