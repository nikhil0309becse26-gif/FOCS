#!/bin/bash
# Experiment 3: Directory-oriented Commands (cd, pwd, mkdir, rmdir)
# Run: bash Experiment_03_Directory_Commands.sh

# Work in a new temporary folder
WORK="$(mktemp -d)"
cd "$WORK"


pwd
mkdir Lab3
cd Lab3
mkdir Project1 Project2
mkdir -v Reports
mkdir -p Project1/src/utils
mkdir -m 700 Private
ls -l

# Navigating directory tree
tree
cd Project1/src
pwd
cd ../..
pwd
cd -
cd ~
pwd

# Removing directories
cd "$WORK/Lab3"
rmdir Reports
rmdir -v Private
rmdir -p Project1/src/utils
rm -r Project2

# Absolute & Relative Paths
mkdir -p Sem1/Linux/{Notes,Programs} Sem1/GCC
cd Sem1/Linux/Programs
pwd
cd /usr
pwd
ls
cd "$WORK/Lab3" && tree Sem1
