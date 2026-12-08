#!/bin/bash
# Experiment 8: Basic Linux Command-line Operations
# Run: bash Experiment_08_Linux_CLI_Operations.sh

# Work in a new temporary folder
cd "$(mktemp -d)"

touch students.txt
echo 'Asha' > students.txt
echo 'Rohan' >> students.txt
echo 'Nikhil' >> students.txt
echo 'Meera' >> students.txt
cat students.txt
wc students.txt
sort students.txt
sort -r students.txt | head -n 2

cp students.txt backup.txt
mv backup.txt class_list.txt
mkdir archive && cp class_list.txt archive/
cp -r archive archive_copy
ls -l
chmod 600 class_list.txt
ls -l class_list.txt
rm -r archive_copy && ls

find . -name '*.txt'
grep 'Nikhil' students.txt
grep -n -i 'a' students.txt
du -sh .
df -h /
head -n 2 students.txt; tail -n 1 students.txt

man cp
mkdir --help | head -n 6
whatis grep find
history | tail -n 4
