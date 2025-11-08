#!/bin/bash

echo "Updating package list"
sudo apt update

echo "Upgrading installed packages"
sudo apt upgrade -y

echo "Removing unused packages"
sudo apt autoremove -y

echo "Cleaning downloaded package files"
sudo apt autoclean

echo "System update and cleanup completed!"

