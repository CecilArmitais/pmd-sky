#ifndef PMDSKY_FILE_H
#define PMDSKY_FILE_H

#include <nitro/fs/file.h>

struct file_stream {
    FSFile file;
};

struct iovec {
    void* iov_base;
    u32 iov_len;
};

#endif
