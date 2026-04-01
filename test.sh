#!/bin/bash

newUser="devops_junior"
sudo useradd -m -s /bin/bash "$newUser"
usermod -aG sudo "$newUser"
mkdir -p ~/linuxCourse/nightlyWatchman/logs
time=$(data +%F_%H-%M-%S)
file="diskUsage_$time.txt"
echo "The disk used is " > "$file"
df -h >> "$file"
