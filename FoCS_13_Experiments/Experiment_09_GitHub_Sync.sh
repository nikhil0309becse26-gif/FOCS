#!/bin/bash
# Experiment 9: GitHub Repository & Synchronising Local and Remote
# Run: bash Experiment_09_GitHub_Sync.sh <empty-GitHub-repo-URL>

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

# Needs an EMPTY GitHub repository. Run as:
#   bash commands.sh https://github.com/<username>/focs-lab.git
REPO="${1:?Give the URL of an empty GitHub repository}"
SRC="$CODE"


cd "$(mktemp -d)"
mkdir focs-lab && cd focs-lab && git init -b main
git config user.name "Nikhil"
git config user.email "nikhil@example.com"
echo '# FoCS Lab' > README.md
git add . && git commit -m "Initial commit"

git remote add origin "$REPO"
git remote -v
git push -u origin main

cp "$SRC/hello.c" .
git add hello.c && git commit -m "Add hello.c"
git push
git branch
git log --oneline

# Cloning & Pulling
cd ..
git clone "$REPO" focs-lab-clone
cd focs-lab-clone
git config user.name "Nikhil"
git config user.email "nikhil@example.com"
echo 'Edited from the cloned copy' >> README.md
git commit -am "Edit README in clone"
git push

cd ../focs-lab
git fetch
git status
git pull
cat README.md
git log --oneline
