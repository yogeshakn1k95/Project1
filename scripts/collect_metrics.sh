#!/bin/bash

HOSTNAME=$(hostname)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
CPU_USAGE=$(top -b -n 1 | grep "Cpu(s)")
DISK_USAGE=$(df -h | grep "/$" | awk -F " " '{print$(NF-1)}' | sed 's/%/ /g')
MEMORY_USAGE=$(free -h | awk 'NR==2{print $3}' | sed 's/Mi//g')
SYSTEM_UPTIME=$(cat /proc/uptime)
LOAD_AVERAGE=$(cat /proc/loadavg)
output_file="/home/ec2-user/Project1/reports/metrics_${TIMESTAMP}.txt"
mkdir -p /home/ec2-user/Project1/reports


echo "Current Disk Usage is $DISK_USAGE" >> "$output_file"
echo "Current Memory Usage is $MEMORY_USAGE" >> "$output_file"
echo "The CPU usage of the server is $CPU_USAGE" >> "$output_file"
echo "The system uptime of the sarver is $SYSTEM_UPTIME" >> "$output_file"
echo "The load average of the system is $LOAD_AVERAGE" >> "$output_file"
