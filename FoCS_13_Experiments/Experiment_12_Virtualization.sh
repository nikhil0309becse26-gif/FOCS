#!/bin/bash
# Experiment 12: Virtualization Detection & VM Resource Inspection
# Run: bash Experiment_12_Virtualization.sh

lscpu | head -n 14
lscpu | grep -i -E 'virtualization|hypervisor'
grep -c hypervisor /proc/cpuinfo
grep -m1 -o -w -E 'vmx|svm|hypervisor' /proc/cpuinfo
uname -m

cat /sys/devices/system/clocksource/clocksource0/current_clocksource
free -h
df -h /
sudo dmesg | grep -i -E 'hypervisor|kvm' | head -n 4
