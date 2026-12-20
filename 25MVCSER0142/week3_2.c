#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>

int main(void) {
    const char *src_path = "source.txt";
    const char *dst_path = "copy.txt";

    int src_fd = open(src_path, O_RDONLY);
    if (src_fd < 0) {
        perror("open source");
        return 1;
    }

    int dst_fd = open(dst_path, O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (dst_fd < 0) {
        perror("open destination");
        close(src_fd);
        return 1;
    }

    char buf[1024];
    ssize_t bytes_read;
    while ((bytes_read = read(src_fd, buf, sizeof(buf))) > 0) {
        ssize_t total_written = 0;
        while (total_written < bytes_read) {
            ssize_t written = write(dst_fd, buf + total_written, (size_t)(bytes_read - total_written));
            if (written < 0) {
                perror("write");
                close(src_fd);
                close(dst_fd);
                return 1;
            }
            total_written += written;
        }
    }

    if (bytes_read < 0) {
        perror("read");
    }

    close(src_fd);
    close(dst_fd);
    return (bytes_read < 0) ? 1 : 0;
}
