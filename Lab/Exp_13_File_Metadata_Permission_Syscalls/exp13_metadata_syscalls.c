/*
 * Experiment 13: Implementation of System Calls for File Metadata and Permission Modification
 * Course: CSA0410 - Operating Systems (CO1)
 *
 * System calls demonstrated: open(), write(), stat(), fstat(), chmod(), access(), close(), unlink()
 */

#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

static void print_permissions(mode_t mode) {
    printf("%c%c%c%c%c%c%c%c%c%c",
           S_ISDIR(mode) ? 'd' : (S_ISLNK(mode) ? 'l' : '-'),
           (mode & S_IRUSR) ? 'r' : '-',
           (mode & S_IWUSR) ? 'w' : '-',
           (mode & S_IXUSR) ? 'x' : '-',
           (mode & S_IRGRP) ? 'r' : '-',
           (mode & S_IWGRP) ? 'w' : '-',
           (mode & S_IXGRP) ? 'x' : '-',
           (mode & S_IROTH) ? 'r' : '-',
           (mode & S_IWOTH) ? 'w' : '-',
           (mode & S_IXOTH) ? 'x' : '-');
}

static void show_metadata(const char *label, const struct stat *st) {
    char mtime_buf[64];
    strftime(mtime_buf, sizeof(mtime_buf), "%Y-%m-%d %H:%M:%S", localtime(&st->st_mtime));

    printf("\n--- %s ---\n", label);
    printf("Inode Number       : %llu\n", (unsigned long long)st->st_ino);
    printf("File Size          : %lld bytes\n", (long long)st->st_size);
    printf("Hard Links         : %lu\n", (unsigned long)st->st_nlink);
    printf("Owner UID / GID    : %u / %u\n", st->st_uid, st->st_gid);
    printf("Permissions        : ");
    print_permissions(st->st_mode);
    printf(" (octal %04o)\n", st->st_mode & 07777);
    printf("Last Modified      : %s\n", mtime_buf);
}

int main(void) {
    const char *filename = "/tmp/os_exp13_meta.txt";
    const char *data = "Metadata & permission syscall test data.\n";
    struct stat st;

    printf("============================================================\n");
    printf(" Exp 13: File Metadata & Permission Modification Syscalls\n");
    printf("============================================================\n");

    int fd = open(filename, O_CREAT | O_RDWR | O_TRUNC, 0644);
    if (fd == -1) {
        perror("open");
        return EXIT_FAILURE;
    }
    write(fd, data, strlen(data));

    if (fstat(fd, &st) == -1) {
        perror("fstat");
        close(fd);
        return EXIT_FAILURE;
    }
    show_metadata("[1] Initial Metadata via fstat() [mode 0644]", &st);
    close(fd);

    /* Change permissions to 0751 using chmod() */
    if (chmod(filename, 0751) == -1) {
        perror("chmod(0751)");
        return EXIT_FAILURE;
    }
    if (stat(filename, &st) == -1) {
        perror("stat");
        return EXIT_FAILURE;
    }
    show_metadata("[2] After chmod(0751) via stat()", &st);

    /* Check access() flags */
    printf("\n--- [3] Access Verification via access() ---\n");
    printf("Read permission  (R_OK) : %s\n", access(filename, R_OK) == 0 ? "GRANTED" : "DENIED");
    printf("Write permission (W_OK) : %s\n", access(filename, W_OK) == 0 ? "GRANTED" : "DENIED");
    printf("Exec permission  (X_OK) : %s\n", access(filename, X_OK) == 0 ? "GRANTED" : "DENIED");

    /* Change permissions to read-only 0400 */
    if (chmod(filename, 0400) == -1) {
        perror("chmod(0400)");
        return EXIT_FAILURE;
    }
    stat(filename, &st);
    show_metadata("[4] After chmod(0400) (Owner Read-Only)", &st);
    printf("Write permission (W_OK) : %s\n", access(filename, W_OK) == 0 ? "GRANTED" : "DENIED");

    unlink(filename);
    printf("\nCleaned up '%s'.\n", filename);
    printf("Experiment 13 completed successfully.\n");
    return EXIT_SUCCESS;
}
