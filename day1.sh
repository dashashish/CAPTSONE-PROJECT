#!/bin/bash
src="${1:-$HOME/SOA}"
dstn="${2:-$HOME/backups}"
date="$(date +%Y-%m-%d_%H-%M-%S)"
file="$dstn/backup_$date.tar.gz"

if [ ! -d "$src" ]; then
  echo "$src folder not found"
  echo "Create it and add files."
  exit 1
fi

mkdir -p "$dstn" || { echo "Cannot create destination: $dstn"; exit 1; }
tar -czf "$file" -C "$src" . || { echo "tar failed"; exit 1; }
echo "Backup created: $file"

