#!/bin/bash
# Experiment 1: Linux verification, GCC compilation stages, Timestamping & Makefile
# Run: bash Experiment_01_Linux_GCC_Makefile.sh

# ----- Program files used in this experiment -----
CODE="$(mktemp -d)"
cat > "$CODE/File1.c" <<'END_OF_FILE'
#include <stdio.h>

int main()
{
    printf("Hello Everyone, This is Fundamentals of Computer Science Practical\n");
    return 0;
}
END_OF_FILE

cat > "$CODE/Makefile" <<'END_OF_FILE'
hello: File1.c
	gcc -Wall File1.c -o hello

run: hello
	./hello

clean:
	rm -f hello a.out File1.i File1.s File1.o
END_OF_FILE

# ----- Commands -----

cd "$CODE"


lsb_release -a
uname -r
cat /etc/os-release | head -4
df -h /
free -h

# Environment customization
grep -qxF "alias ll='ls -alF'" ~/.bashrc 2>/dev/null || echo "alias ll='ls -alF'" >> ~/.bashrc
export PATH=$PATH:$HOME/bin

# GCC compilation stages
gcc --version
gcc File1.c
./a.out
gcc -Wall -o hello File1.c
gcc -E File1.c -o File1.i
gcc -S File1.c -o File1.s
gcc -c File1.c -o File1.o
./hello

# Time stamping
touch File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# Makefile automation
make clean
make
make run
