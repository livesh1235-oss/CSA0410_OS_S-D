/*
 * Experiment 8: Implementation of Process Information Retrieval Using System Interfaces
 * Course: CSA0410 - Operating Systems (CO1)
 *
 * Uses POSIX process system calls plus:
 *   - On macOS (Darwin): libproc (proc_pidinfo / proc_pidpath)
 *   - On Linux:          /proc/self/status
 */

#include <stdio.h>
#include <stdlib.h>
#include <sys/resource.h>
#include <sys/utsname.h>
#include <unistd.h>

#ifdef __APPLE__
#include <libproc.h>
#endif

int main(void) {
    struct utsname sys_info;
    struct rusage usage;

    printf("============================================================\n");
    printf(" Exp 08: Process Information Retrieval (System Interfaces)\n");
    printf("============================================================\n\n");

    printf("--- [1] Basic Process Identifiers ---\n");
    printf("Process ID (PID)        : %d\n", getpid());
    printf("Parent PID (PPID)       : %d\n", getppid());
    printf("Process Group ID (PGID) : %d\n", getpgrp());
    printf("Session ID (SID)        : %d\n", getsid(0));
    printf("Real / Effective UID    : %u / %u\n", getuid(), geteuid());
    printf("Real / Effective GID    : %u / %u\n", getgid(), getegid());

    printf("\n--- [2] Current Working Directory ---\n");
    char cwd[1024];
    if (getcwd(cwd, sizeof(cwd)) != NULL) {
        printf("CWD                     : %s\n", cwd);
    }

    if (uname(&sys_info) == 0) {
        printf("\n--- [3] Kernel / OS Interface (uname) ---\n");
        printf("System Name             : %s\n", sys_info.sysname);
        printf("Node Name               : %s\n", sys_info.nodename);
        printf("Release                 : %s\n", sys_info.release);
        printf("Machine                 : %s\n", sys_info.machine);
    }

#ifdef __APPLE__
    printf("\n--- [4] Process Details (macOS libproc interface) ---\n");
    char pathbuf[PROC_PIDPATHINFO_MAXSIZE];
    if (proc_pidpath(getpid(), pathbuf, sizeof(pathbuf)) > 0) {
        printf("Executable Path         : %s\n", pathbuf);
    }
    struct proc_taskinfo pti;
    if (proc_pidinfo(getpid(), PROC_PIDTASKINFO, 0, &pti, sizeof(pti)) > 0) {
        printf("Virtual Memory Size     : %.2f MB\n", pti.pti_virtual_size / (1024.0 * 1024.0));
        printf("Resident Memory (RSS)   : %.2f MB\n", pti.pti_resident_size / (1024.0 * 1024.0));
        printf("Active Threads          : %d\n", pti.pti_threadnum);
        printf("Priority                : %d\n", pti.pti_priority);
    }
#elif defined(__linux__)
    printf("\n--- [4] Process Details (/proc/self/status) ---\n");
    FILE *fp = fopen("/proc/self/status", "r");
    if (fp != NULL) {
        char line[256];
        int count = 0;
        while (fgets(line, sizeof(line), fp) && count < 10) {
            printf("%s", line);
            count++;
        }
        fclose(fp);
    }
#endif

    if (getrusage(RUSAGE_SELF, &usage) == 0) {
        printf("\n--- [5] Resource Usage (getrusage) ---\n");
        printf("User CPU Time           : %ld.%06ld sec\n",
               (long)usage.ru_utime.tv_sec, (long)usage.ru_utime.tv_usec);
        printf("System CPU Time         : %ld.%06ld sec\n",
               (long)usage.ru_stime.tv_sec, (long)usage.ru_stime.tv_usec);
        printf("Max Resident Set Size   : %ld\n", usage.ru_maxrss);
    }

    printf("\nExperiment 8 completed successfully.\n");
    return EXIT_SUCCESS;
}
