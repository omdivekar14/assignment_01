#! /usr/bin/bash

log_dir= "/var/log"
days=7
find "$log_dir" -type f -name "*.log" -mtime +$days -exec rm -f {} \:
echo "old log files older then $days days have been deleted from $log_dir."

