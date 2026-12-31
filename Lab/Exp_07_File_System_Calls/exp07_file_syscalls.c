/*
 * Experiment 7: Implementation of System Calls for File Creation, Reading, Writing, and Deletion
 * Course: CSA0410 - Operating Systems (CO1)
 *
 * System calls demonstrated: open(), write(), lseek(), read(), close(), unlink()
 */

#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(void) {
    const char *filename = "/tmp/os_exp07_demo.txt";
    const char *message1 = "Hello from POSIX system calls!\n";
    const char *message2 = "Line 2: Appended using write().\n";
    char buffer[256];

    printf("============================================================\n");
    printf(" Exp 07: System Calls - File Create, Write, Read, Delete\n");
    printf("============================================================\n\n");

    /* 1. Create and open file using open() */
    int fd = open(filename, O_CREAT | O_RDWR | O_TRUNC, 0644);
    if (fd == -1) {
        perror("open() failed");
        return EXIT_FAILURE;
    }
    printf("[1] open()   : Created '%s' (fd = %d)\n", filename, fd);

    /* 2. Write data using write() */
    ssize_t w1 = write(fd, message1, strlen(message1));
    ssize_t w2 = write(fd, message2, strlen(message2));
    if (w1 == -1 || w2 == -1) {
        perror("write() failed");
        close(fd);
        return EXIT_FAILURE;
    }
    printf("[2] write()  : Wrote %zd bytes total\n", w1 + w2);

    /* 3. Reposition offset to start using lseek() */
    off_t pos = lseek(fd, 0, SEEK_SET);
    if (pos == -1) {
        perror("lseek() failed");
        close(fd);
        return EXIT_FAILURE;
    }
    printf("[3] lseek()  : Offset reset to %lld\n", (long long)pos);

    /* 4. Read data back using read() */
    ssize_t bytes_read = read(fd, buffer, sizeof(buffer) - 1);
    if (bytes_read == -1) {
        perror("read() failed");
        close(fd);
        return EXIT_FAILURE;
    }
    buffer[bytes_read] = '\0';
    printf("[4] read()   : Read %zd bytes:\n", bytes_read);
    printf("----------------------------------------\n");
    printf("%s", buffer);
    printf("----------------------------------------\n");

    /* 5. Close file descriptor using close() */
    if (close(fd) == -1) {
        perror("close() failed");
        return EXIT_FAILURE;
    }
    printf("[5] close()  : Closed fd = %d\n", fd);

    /* 6. Delete file using unlink() */
    if (unlink(filename) == -1) {
        perror("unlink() failed");
        return EXIT_FAILURE;
    }
    printf("[6] unlink() : Deleted '%s'\n", filename);

    /* Verify deletion */
    if (access(filename, F_OK) == -1) {
        printf("[7] Verify   : File no longer exists on disk.\n");
    }

    printf("\nExperiment 7 completed successfully.\n");
    return EXIT_SUCCESS;
}
