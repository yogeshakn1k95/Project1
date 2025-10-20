#!/bin/bash

HOSTNAME=$(hostname)
TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
REPORT_DIR="/home/ec2-user/Project1/reports"
output_file="/home/ec2-user/Project1/archive/metrics_${TIMESTAMP}.tar.gz"
mkdir -p /home/ec2-user/Project1/archive
DATE=$(date '+%Y-%m-%d')



files_to_archive=$(find "$REPORT_DIR" -type f -name "metrics_${DATE}*.txt")

if [ -n "$files_to_archive" ]; then
    tar -czf "$output_file" $files_to_archive

    echo "Archived metrics to $output_file"
else
    echo "No metrics files to archive for $TIMESTAMP"
fi



#  (find /home/ec2-user/Project1/reports -type f -name "metrics_*.txt"

#  find /home/ec2-user/Project1/reports -type f -name "metrics_*.txt"
