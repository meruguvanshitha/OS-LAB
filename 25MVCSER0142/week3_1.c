#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main(void) {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork");
        return 1;
    }

    if (pid == 0) {
        printf("Child PID: %d, Parent PID: %d\n", getpid(), getppid());
        execlp("echo", "echo", "Hello from execlp", (char *)NULL);
        perror("execlp");
        return 1;
    }

    int status = 0;
    wait(&status);
    printf("Parent PID: %d finished waiting for child %d\n", getpid(), pid);
    return 0;
}
