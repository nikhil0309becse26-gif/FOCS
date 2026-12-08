#!/bin/bash
# Experiment 2: Navigation, File Manipulation, Viewing & Locating Commands
# Run: bash Experiment_02_Basic_Linux_Commands.sh

# Create sample files in a new temporary folder
cd "$(mktemp -d)"
mkdir docs
printf 'Linux notes\nLine two\n' > notes.txt
printf 'name,marks\nAsha,80\nRohan,75\n' > data.csv
printf 'line1\nline2\nline3\nline4\n' > report.txt


# Navigation
ls
ls -l
ls -a
ls -lh
ls -lt
ls -R
cd docs
pwd
cd ..

# File Manipulation
cp notes.txt notes_backup.txt
mv data.csv docs/marks.csv
rm notes_backup.txt

# Viewing Files
cat notes.txt
cat -n docs/marks.csv
head -n 3 report.txt
tail -n 2 report.txt
more notes.txt
less report.txt

# Remove with confirmation (type y)
rm -i report.txt

# Locating Commands
whereis ls
whereis gcc
whatis ls
whatis cp mv rm cat
which gcc
ls --help | head -n 8
