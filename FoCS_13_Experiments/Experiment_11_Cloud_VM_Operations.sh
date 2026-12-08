#!/bin/bash
# Experiment 11: Cloud-based Virtual Machine & Basic Linux Operations
# Run: bash Experiment_11_Cloud_VM_Operations.sh

# ----- Program files used in this experiment -----
CODE="$(mktemp -d)"
cat > "$CODE/hello.c" <<'END_OF_FILE'
#include <stdio.h>

int main()
{
    printf("Hello Everyone, This is Cloud VM Practical\n");
    return 0;
}
END_OF_FILE

# ----- Commands -----

cd "$CODE"


hostname
lsb_release -d
nproc
lscpu | grep -E 'Model name|^CPU\(s\)|Hypervisor vendor'
free -h
df -h /
uptime

sudo apt update
sudo apt install -y tree

mkdir -p ~/cloudlab && cp hello.c ~/cloudlab/ && cd ~/cloudlab
gcc hello.c -o hello
./hello
echo 'Cloud VM test file' > test.txt && cp test.txt test_copy.txt
ls -l
whoami && pwd
