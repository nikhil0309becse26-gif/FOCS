#!/bin/bash
# Experiment 7: Fundamental Git Operations
# Run: bash Experiment_07_Git_Basics.sh

# ----- Program files used in this experiment -----
CODE="$(mktemp -d)"
cat > "$CODE/hello.c" <<'END_OF_FILE'
#include <stdio.h>

int main()
{
    printf("Hello Everyone, This is Git Practical\n");
    return 0;
}
END_OF_FILE

# ----- Commands -----

SRC="$CODE"


git --version
cd "$(mktemp -d)"
mkdir focs-project && cd focs-project
git init -b main
# Settings apply to this repository only
git config user.name "Nikhil"
git config user.email "nikhil@example.com"
git config --list

echo '# FoCS Project' > README.md
git status
git add README.md
git commit -m "Add README file"

cp "$SRC/hello.c" .
git add hello.c && git commit -m "Add hello.c program"
echo 'Practical file of Fundamentals of Computer Science' >> README.md
git diff
git commit -am "Update README description"

git log
git log --oneline
git show --stat HEAD
git status
