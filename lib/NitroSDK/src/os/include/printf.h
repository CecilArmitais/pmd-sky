#ifndef NITRO_SDK_SRC_OS_PRINTF_H
#define NITRO_SDK_SRC_OS_PRINTF_H

#include <nitro/types.h>
#include <size_t.h>

typedef struct dst_string_tag {
    size_t len;
    char * cur;
    char * base;
} dst_string;

void string_put_char(dst_string * p, char c);
void string_fill_char(dst_string * p, char c, int n);
void string_put_string(dst_string * p, const char * s, int n);

#endif
