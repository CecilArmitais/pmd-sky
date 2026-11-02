






#ifndef NITRO_CRYPTO_UTIL_H_
#define NITRO_CRYPTO_UTIL_H_

#ifdef __cplusplus
extern "C" {
#endif




void CRYPTO_SetAllocator(
    void* (*alloc) (u32),
    void  (*free) (void*)
);

#ifdef __cplusplus
}
#endif

#endif
