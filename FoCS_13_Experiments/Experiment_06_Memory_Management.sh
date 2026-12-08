#!/bin/bash
# Experiment 6: Memory Management Commands & System Calls
# Run: bash Experiment_06_Memory_Management.sh

# ----- Program files used in this experiment -----
CODE="$(mktemp -d)"
cat > "$CODE/mem1.c" <<'END_OF_FILE'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    void *start = sbrk(0);
    printf("Initial program break        : %p\n", start);

    int *a = (int *)malloc(10 * sizeof(int));
    printf("malloc(40 bytes) returned    : %p\n", (void *)a);
    printf("Program break after malloc   : %p\n", sbrk(0));

    void *old = sbrk(4096);
    printf("sbrk(4096) returned old break: %p\n", old);
    printf("New program break            : %p\n", sbrk(0));

    for (int i = 0; i < 10; i++)
        a[i] = i * i;
    printf("a[9] = %d\n", a[9]);

    free(a);
    return 0;
}
END_OF_FILE

cat > "$CODE/mem2.c" <<'END_OF_FILE'
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main()
{
    size_t size = 200 * 1024 * 1024; /* 200 MB */
    char *p = malloc(size);
    memset(p, 1, size);              /* touch every page so it becomes resident */
    printf("Allocated and used 200 MB, PID = %d\n", getpid());
    sleep(5);
    free(p);
    return 0;
}
END_OF_FILE

# ----- Commands -----

cd "$CODE"


free
free -h
free -m
head -n 8 /proc/meminfo

vmstat
vmstat 1 5
vmstat -s | head -n 8
vmstat -S M

gcc mem1.c -o mem1 && ./mem1

gcc mem2.c -o mem2
./mem2 &
sleep 1
ps -o pid,vsz,rss,cmd -C mem2
grep -E 'VmSize|VmRSS|VmData' /proc/$(pgrep mem2)/status
free -h
wait
