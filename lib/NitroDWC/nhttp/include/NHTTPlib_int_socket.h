#ifndef NHTTPLIB_INT_SOCKET_H
#define NHTTPLIB_INT_SOCKET_H

#include "nhttp/NHTTP.h"

enum NHTTPSocketError {
    NHTTP_SOCKET_ERROR_NETWORK = -1001,
    NHTTP_SOCKET_ERROR_CANCELED = -1002,
    NHTTP_SOCKET_ERROR_BUFFULL = -1003,
};

int NHTTPi_RecvBuf(NHTTPReq *req, int s, int pos, int flags);
int NHTTPi_RecvBufN(NHTTPReq *req, int s, int pos, int len, int flags);

u32 NHTTPi_resolveHostname(NHTTPReq *req);

void NHTTPi_SetSSLseed(void);
int NHTTPi_SocOpen(NHTTPReq *req);
int NHTTPi_SocClose(NHTTPReq *req, int s);
int NHTTPi_SocCloseWait(NHTTPReq *req, int s);
int NHTTPi_SocConnect(NHTTPReq *req, int s, u32 hostaddr, int port);
int NHTTPi_SocRecv(NHTTPReq *req, int s, char *buf, int len, int flags);
int NHTTPi_SocSend(NHTTPReq *req, int s, char *buf, int len, int flags);
void NHTTPi_SocCancel(NHTTPReq *req, int s);

#endif
