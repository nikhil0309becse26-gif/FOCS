#!/bin/bash
# Experiment 4: Basic and User Status Commands
# Run: bash Experiment_04_User_System_Status.sh

whoami
id
who
sudo whoami
sudo su -c 'whoami; id -u'
hostname
uname -a
uname -r && uname -m

uptime
free
tty
cal
date
date '+%d-%m-%Y %H:%M:%S'
whoami && hostname && date +%A

# Help & History
man ls
help cd
history
type reboot; type clear; whereis reboot
sudo -l | tail -n 3
su --help | head -n 8
# clear   (clears the screen; run it manually)
