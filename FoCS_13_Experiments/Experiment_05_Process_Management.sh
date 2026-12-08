#!/bin/bash
# Experiment 5: Compiling & running process management programs
# Run: bash Experiment_05_Process_Management.sh

# ----- Program files used in this experiment -----
CODE="$(mktemp -d)"
cat > "$CODE/exec1.c" <<'END_OF_FILE'
#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child (PID %d) is replacing itself with ls -l\n", getpid());
        execlp("ls", "ls", "-l", NULL);
        perror("exec failed");
    } else {
        wait(NULL);
        printf("Parent (PID %d): child has finished\n", getpid());
    }
    return 0;
}
END_OF_FILE

cat > "$CODE/fork1.c" <<'END_OF_FILE'
#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();
    if (pid < 0) {
        perror("fork failed");
        return 1;
    } else if (pid == 0) {
        printf("Child  : PID = %d, Parent PID = %d\n", getpid(), getppid());
    } else {
        wait(NULL);
        printf("Parent : PID = %d, Child PID = %d\n", getpid(), pid);
    }
    return 0;
}
END_OF_FILE

cat > "$CODE/wait1.c" <<'END_OF_FILE'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    int status;
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  : working for 2 seconds...\n");
        sleep(2);
        exit(5);
    }
    pid_t done = wait(&status);
    if (WIFEXITED(status))
        printf("Parent : child %d finished with exit status %d\n", done, WEXITSTATUS(status));
    return 0;
}
END_OF_FILE

cat > "$CODE/zombie.c" <<'END_OF_FILE'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  : PID %d exiting immediately\n", getpid());
        exit(0);
    }
    printf("Parent : PID %d sleeping, never calls wait()\n", getpid());
    sleep(8);
    return 0;
}
END_OF_FILE

# ----- Commands -----

cd "$CODE"


gcc fork1.c -o fork1 && ./fork1
gcc exec1.c -o exec1 && ./exec1
gcc wait1.c -o wait1 && ./wait1
echo $?

gcc zombie.c -o zombie
./zombie &
sleep 1; ps -o pid,ppid,stat,cmd --forest

sleep 100 &
ps -f
pstree -p
kill $!
ps -f
