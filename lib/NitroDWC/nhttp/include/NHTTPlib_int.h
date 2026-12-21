#ifndef NHTTPLIB_INT_H
#define NHTTPLIB_INT_H

#include <nitro.h>

#include "nhttp/NHTTP.h"

#define toLower(c) (('A' <= c && c <= 'Z') ? c - ('A' - 'a') : c)
#define NHTTP_MIN(a, b) (((a) > (b)) ? (b) : (a))
#define MULTIPART_BOUNDARY_LEN 18

typedef struct tagNHTTPi_REQLIST NHTTPi_REQLIST;

typedef struct tagNHTTPi_REQLIST {
    NHTTPi_REQLIST *prev;
    NHTTPi_REQLIST *next;
    int id;
    NHTTPReq *req;
    void *socket;
} NHTTPi_REQLIST;

typedef struct tagNHTTPi_HDRBUFLIST NHTTPi_HDRBUFLIST;
typedef struct tagNHTTPi_HDRBUFLIST {
    NHTTPi_HDRBUFLIST *next;
    char block[NHTTP_HDRRECVBUF_BLOCKLEN];
} NHTTPi_HDRBUFLIST;

typedef struct tagNHTTPi_DATALIST NHTTPi_DATALIST;

typedef struct tagNHTTPi_DATALIST {
    NHTTPi_DATALIST *prev;
    NHTTPi_DATALIST *next;
    char *label;
    char *value;
    u32 length;
    BOOL isBinary;
} NHTTPi_DATALIST;

struct _NHTTPRes {
    volatile int nLenHeader;
    volatile int nLenBody;
    BOOL isSuccess;
    u32 nLenRecvBuf;
    char *allHeader;
    char *foundHeader;
    char *pRecvBuf;
    NHTTPi_HDRBUFLIST *pHdrBufBlock;
    char pHdrBufFirst[NHTTP_HDRRECVBUF_INILEN];
};

struct _NHTTPReq {
    BOOL isStarted;
    volatile BOOL doCancel;
    BOOL isSSL;
    int nLenHost;
    int nLenHostDesc;
    int nContentLength;
    int n_ca;
    SOCCaInfo **cainfo;
    SOCSslConnection *sslConn;
    char *pURL;
    int port;
    void *param;
    NHTTPRes *response;
    NHTTPi_DATALIST *pListHeader;
    NHTTPi_DATALIST *pListPost;
    NHTTPReqCallback pCallback;
    NHTTPReqMethod method;
    char tagPost[MULTIPART_BOUNDARY_LEN + 2];
};

NHTTPi_DATALIST *NHTTPi_getHdrFromList(NHTTPi_DATALIST **pplst);

int NHTTPi_setReqQueue(NHTTPReq *req);
NHTTPi_REQLIST *NHTTPi_findReqQueue(int id);
BOOL NHTTPi_freeReqQueue(int id);
void NHTTPi_allFreeReqQueue(void);
NHTTPi_REQLIST *NHTTPi_getReqFromReqQueue(void);

BOOL NHTTPi_initLockReqList(void);
void NHTTPi_exitLockReqList(void);
void NHTTPi_lockReqList(void);
void NHTTPi_unlockReqList(void);
BOOL NHTTPi_createCommThread(u32 priority, u32 *stack);
void NHTTPi_destroyCommThread(void);
void NHTTPi_idleCommThread(void);
void NHTTPi_kickCommThread(void);

int NHTTPi_findNextLineHdrRecvBuf(NHTTPRes *res, int pos, int limit, int *pcolon);
int NHTTPi_skipSpaceHdrRecvBuf(NHTTPRes *res, int pos, int limit);
int NHTTPi_compareTokenN_HdrRecvBuf(NHTTPRes *res, int pos, int limit, char *str, char extdeli);
BOOL NHTTPi_loadFromHdrRecvBuf(NHTTPRes *res, char *dst, int pos, int len);
BOOL NHTTPi_isRecvBufFull(NHTTPRes *res, int pos);

BOOL NHTTPi_destroyRequestObject(NHTTPReq *req);
void NHTTPi_cancelAllRequests(void);

int NHTTPi_getHeaderValue(NHTTPRes *res, char *label, int *ppos);

int NHTTPi_strcmp(const char *p1, const char *p2);
int NHTTPi_stricmp(const char *p1, const char *p2);
int NHTTPi_strncmp(const char *p1, const char *p2, int size);
int NHTTPi_strnicmp(const char *p1, const char *p2, int size);
int NHTTPi_strlen(const char *p);
void NHTTPi_memclr(void *p, int size);
void NHTTPi_memcpy(void *dst, const void *src, int size);

void NHTTPi_CommThreadProc(void *param);

int NHTTPi_getUrlEncodedSize(char *p);
int NHTTPi_encodeUrlChar(char *p, char c);
int NHTTPi_strToHex(char *p, int len);
int NHTTPi_compareToken(char *p1, char *p2);
int NHTTPi_strtonum(char *p, int size);
int NHTTPi_memfind(char *p, int size, char *pattern, int patternsize);
int NHTTPi_strToInt(char *p, int len);
int NHTTPi_intToStr(char *p, u32 n);

#endif
