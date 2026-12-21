#include <nitro.h>
#include <nitroWiFi.h>

void CPSi_rc4_init(CPSRc4Ctx *ctx, u8 *key, int len)
{
    int i;
    u8 *m;
    u8 j, k;
    u8 m_i;
    ctx->x = 0;
    ctx->y = 0;
    m = ctx->m;
    for (i = 0; i < 256; i++) {
        m[i] = i;
    }

    j = k = 0;
    for (i = 0; i < 256; i++) {
        m_i = m[i];
        j += m_i + key[k];
        m[i] = m[j];
        m[j] = m_i;
        if (++k >= len) {
            k = 0;
        }
    }
}

void CPSi_rc4_crypt(CPSRc4Ctx *ctx, u8 *data, int len)
{
    int i;
    u8 x = ctx->x, y = ctx->y;
    u8 *m = ctx->m;
    u8 m_x, m_y;
    for (i = 0; i < len; i++) {
        m_x = m[++x];
        y += m_x;
        m_y = m[y];
        m[x] = m_y;
        m[y] = m_x;
        data[i] ^= m[(m_x + m_y) & 255];
    }

    ctx->x = x;
    ctx->y = y;
}
