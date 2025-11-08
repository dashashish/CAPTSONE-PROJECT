#!/bin/bash

echo "Testing backup..."
./day1.sh
echo

echo "Testing update..."
./day2.sh --help 2>/dev/null
echo "Update script opened."
echo

echo "Testing log monitor..."
echo "Press CTRL+C after a few seconds."
./day3.sh

