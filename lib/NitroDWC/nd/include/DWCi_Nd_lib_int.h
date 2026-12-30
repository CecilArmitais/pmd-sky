#ifndef DWCI_ND_LIB_INT_H
#define DWCI_ND_LIB_INT_H

#include <nitro.h>
#include <nhttp/NHTTP.h>

#include "nd/DWCi_Nd.h"

#define DWC_ND_FILENAME_LEN	32
#define DWC_ND_FILEEXPLAIN_LEN	50

typedef struct tagDWCi_Ndi_HTTPREQ {
    int id;
    DWCNdCallbackReason reason;
    DWCNdCallback callback;
    void *threadEvent;
    union {
        struct {
            int *entrynum;
        } count;
        struct {
            DWCNdFileInfo *filelist;
            int intnum;
            char *recvbuf;
            char *offset;
            char *num;
        } list;
        struct {
            char *filename;
            unsigned int filesize;
        } file;
    } param;
} DWCi_Ndi_HTTPREQ;

BOOL DWCi_Ndi_getApInfo(char *apinfo);
BOOL DWCi_Ndi_getDSdesc(char *gamecode, char *userid);
void DWCi_Ndi_getUserAgent(char *userAgent);

void DWCi_Ndi_freeAttr(void);

int DWCi_Ndi_getDecodeLenBASE64(int len);
int DWCi_Ndi_getEncodeLenBASE64(int len);
int DWCi_Ndi_encodeBASE64(char *encstr, char *srcbin, int length);
int DWCi_Ndi_decodeBASE64(char *decbin, char *str, int length);

BOOL DWCi_Ndi_response_count(NHTTPRes *res, DWCi_Ndi_HTTPREQ *hrq);
BOOL DWCi_Ndi_response_contents(NHTTPRes *res, DWCi_Ndi_HTTPREQ *hrq);
BOOL DWCi_Ndi_response_list(NHTTPRes *res, DWCi_Ndi_HTTPREQ *hrq);

BOOL DWCi_Ndi_initLockGlobal(void);
void DWCi_Ndi_exitLockGlobal(void);
void DWCi_Ndi_lockGlobal(void);
void DWCi_Ndi_unlockGlobal(void);
BOOL DWCi_Ndi_initHttpCallback(void);
void DWCi_Ndi_exitHttpCallback(void);
BOOL DWCi_Ndi_prepareHttpCallback(void);
void DWCi_Ndi_unprepareHttpCallback(void);
void *DWCi_Ndi_createThreadEvent(void);
void DWCi_Ndi_destroyThreadEvent(void *threadEvent);
void DWCi_Ndi_kickThread(void *threadEvent);
void DWCi_Ndi_idleThread(void *threadEvent);
void DWCi_Ndi_getMacAddress(char *macaddr);

int DWCi_Ndi_strlen(const char *p);
int DWCi_Ndi_strcmp(const char *p1, const char *p2);
int DWCi_Ndi_strncmp(const char *p1, const char *p2, int size);
void DWCi_Ndi_memclr(void *p, int size);
void DWCi_Ndi_memcpy(void *dst, const void *src, int size);

int DWCi_Ndi_strToInt(char *p, int len);
int DWCi_Ndi_intToStr(char *p, u32 n);
int DWCi_Ndi_intToStrFigure(char *p, u64 n, int figure);
int DWCi_Ndi_hexToStrFigure(char *p, u32 n, int figure);

#endif
