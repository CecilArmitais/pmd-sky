#include "NHTTPlib_int.h"
#include "NHTTPlib_int_socket.h"

#include <nitro.h>

#include "nhttp/NHTTP.h"


static void setupGetcharFromHdrRecvBuf(NHTTPRes *res, int pos, NHTTPi_HDRBUFLIST **pphdrbuf, int *pblockpos)
{
    int blockidx;
    NHTTPi_HDRBUFLIST *hdrbuf;

    if (pos < NHTTP_HDRRECVBUF_INILEN) {
        *pphdrbuf = NULL;
        *pblockpos = pos;
        return;
    }

    pos -= NHTTP_HDRRECVBUF_INILEN;
    blockidx = pos >> NHTTP_HDRRECVBUF_BLOCKSHIFT;

    for (hdrbuf = res->pHdrBufBlock; blockidx--;) {
        hdrbuf = hdrbuf->next;
    }

    pos &= NHTTP_HDRRECVBUF_BLOCKMASK;
    *pphdrbuf = hdrbuf;
    *pblockpos = pos;
}

static char getcharFromHdrRecvBuf(NHTTPRes *res, NHTTPi_HDRBUFLIST **pphdrbuf, int *pblockpos)
{
    if (*pphdrbuf == NULL) {
        if (*pblockpos < NHTTP_HDRRECVBUF_INILEN) {
            return res->pHdrBufFirst[(*pblockpos)++];
        }
        *pblockpos = 0;
        *pphdrbuf = res->pHdrBufBlock;
    } else {
        if (*pblockpos == NHTTP_HDRRECVBUF_BLOCKLEN) {
            *pblockpos = 0;
            *pphdrbuf = (*pphdrbuf)->next;
        }
    }

    return (*pphdrbuf)->block[(*pblockpos)++];
}

int NHTTPi_findNextLineHdrRecvBuf(NHTTPRes *res, int pos, int limit, int *pcolon)
{
    NHTTPi_HDRBUFLIST *hdrbuf;
    int blockpos;
    BOOL det0x0d = FALSE;
    char c;
    if (pcolon != NULL) {
        *pcolon = -1;
    }

    if (pos < limit) {
        setupGetcharFromHdrRecvBuf(res, pos, &hdrbuf, &blockpos);
        for (; pos < limit; pos++) {
            c = getcharFromHdrRecvBuf(res, &hdrbuf, &blockpos);

            if (c == ':' && pcolon != NULL && *pcolon < 0) {
                *pcolon = pos;
            }

            if (!det0x0d) {
                if (c == '\r') {
                    det0x0d = TRUE;
                }
            } else if (c == '\n') {
                if (pos == limit - 1) {
                    return 0;
                } else {
                    return pos + 1;
                }
            } else {
                det0x0d = FALSE;
            }
        }
    }

    return -1;
}

int NHTTPi_skipSpaceHdrRecvBuf(NHTTPRes *res, int pos, int limit)
{
    NHTTPi_HDRBUFLIST *hdrbuf;
    int blockpos;

    if (pos < limit) {
        setupGetcharFromHdrRecvBuf(res, pos, &hdrbuf, &blockpos);
        for (; pos < limit; pos++) {
            if (getcharFromHdrRecvBuf(res, &hdrbuf, &blockpos) != ' ') {
                return pos;
            }
        }
    }

    return -1;
}

int NHTTPi_compareTokenN_HdrRecvBuf(NHTTPRes *res, int pos, int limit, char *str, char extdeli)
{
    NHTTPi_HDRBUFLIST *hdrbuf;
    int blockpos;
    char c;

    if (pos < limit) {
        setupGetcharFromHdrRecvBuf(res, pos, &hdrbuf, &blockpos);

        for (c = getcharFromHdrRecvBuf(res, &hdrbuf, &blockpos); toLower(c) == toLower(*str); pos++, str++) {
            if (*str == '\0' || *str == ' ' || *str == extdeli || pos == limit - 1) {
                return 0;
            }

            c = getcharFromHdrRecvBuf(res, &hdrbuf, &blockpos);
        }
    }

    return -1;
}

BOOL NHTTPi_loadFromHdrRecvBuf(NHTTPRes *res, char *dst, int pos, int len)
{
    int blockidx;
    int blocklen;
    NHTTPi_HDRBUFLIST *hdrbuf;

    if (pos + len <= res->nLenHeader) {
        if (len != 0) {
            if (pos < NHTTP_HDRRECVBUF_INILEN) {
                blocklen = NHTTP_MIN(len, NHTTP_HDRRECVBUF_INILEN - pos);
                NHTTPi_memcpy(dst, &res->pHdrBufFirst[pos], blocklen);
                pos += blocklen;
                len -= blocklen;
                dst += blocklen;
            }

            if (len != 0) {
                pos -= NHTTP_HDRRECVBUF_INILEN;
                blockidx = pos >> NHTTP_HDRRECVBUF_BLOCKSHIFT;
                pos &= NHTTP_HDRRECVBUF_BLOCKMASK;

                for (hdrbuf = res->pHdrBufBlock; blockidx--;) {
                    hdrbuf = hdrbuf->next;
                }

                while (len != 0) {
                    blocklen = NHTTP_MIN(len, NHTTP_HDRRECVBUF_BLOCKLEN - pos);
                    NHTTPi_memcpy(dst, &hdrbuf->block[pos], blocklen);
                    hdrbuf = hdrbuf->next;
                    pos += blocklen;
                    pos &= NHTTP_HDRRECVBUF_BLOCKMASK;
                    len -= blocklen;
                    dst += blocklen;
                }
            }
        }
        return TRUE;
    }

    return FALSE;
}

BOOL NHTTPi_isRecvBufFull(NHTTPRes *res, int pos)
{
    return res->nLenRecvBuf <= pos;
}

int NHTTPi_RecvBuf(NHTTPReq *req, int s, int pos, int flags)
{
    NHTTPRes *res = req->response;
    return NHTTPi_SocRecv(req, s, &res->pRecvBuf[pos], res->nLenRecvBuf - pos, flags);
}

int NHTTPi_RecvBufN(NHTTPReq *req, int s, int pos, int len, int flags)
{
    NHTTPRes *res = req->response;
    if (NHTTPi_isRecvBufFull(res, pos)) {
        return NHTTP_SOCKET_ERROR_BUFFULL;
    }

    len = NHTTP_MIN(len, (int)(res->nLenRecvBuf - pos));
    return NHTTPi_SocRecv(req, s, &res->pRecvBuf[pos], len, flags);
}
