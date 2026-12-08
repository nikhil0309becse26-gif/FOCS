#!/bin/bash
# Experiment 13: System Performance Monitoring (top, htop, vmstat, iostat, free)
# Run: bash Experiment_13_System_Performance_Monitoring.sh

# Generate CPU load for testing
yes > /dev/null &
yes > /dev/null &

# Interactive tools (run manually in terminal)
# top
# htop

uptime
vmstat 1 4
iostat
mpstat 1 1
free -h

# Finding busiest processes in batch mode
ps aux --sort=-%cpu | head -n 4
top -b -n 1 | head -n 12

# Clean up background load jobs
killall yes
