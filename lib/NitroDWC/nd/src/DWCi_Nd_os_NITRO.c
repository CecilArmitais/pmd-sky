#include "DWCi_Nd_lib_int.h"

#include <nitro.h>

#include "nd/DWCi_Nd.h"

typedef struct _THREADEVENTDESC {
    OSMessageQueue que;
    OSMessage msg[1];
} THREADEVENTDESC;

static BOOL g_rightHTTPComm;
static OSMutex g_MutexAttr;
static OSMutex g_MutexHttp;

extern DWCNdAlloc DWCi_Ndi_alloc;
extern DWCNdFree DWCi_Ndi_free;

BOOL DWCi_Ndi_initLockGlobal(void)
{
    OS_InitMutex(&g_MutexAttr);
    return TRUE;
}

void DWCi_Ndi_exitLockGlobal(void)
{
    return;
}

void DWCi_Ndi_lockGlobal(void)
{
    OS_LockMutex(&g_MutexAttr);
}

void DWCi_Ndi_unlockGlobal(void)
{
    OS_UnlockMutex(&g_MutexAttr);
}

BOOL DWCi_Ndi_initHttpCallback(void)
{
    OS_InitMutex(&g_MutexHttp);
    g_rightHTTPComm = FALSE;
    return TRUE;
}

void DWCi_Ndi_exitHttpCallback(void)
{
    return;
}

BOOL DWCi_Ndi_prepareHttpCallback(void)
{
    BOOL rc;
    OS_LockMutex(&g_MutexHttp);
    rc = !g_rightHTTPComm;
    if (rc) {
        g_rightHTTPComm = TRUE;
    }
    OS_UnlockMutex(&g_MutexHttp);

    return rc;
}

void DWCi_Ndi_unprepareHttpCallback(void)
{
    OS_LockMutex(&g_MutexHttp);
    g_rightHTTPComm = FALSE;
    OS_UnlockMutex(&g_MutexHttp);
}

void *DWCi_Ndi_createThreadEvent(void)
{
    THREADEVENTDESC *p = DWCi_Ndi_alloc(sizeof(THREADEVENTDESC), 8);
    OS_InitMessageQueue(&p->que, p->msg, 1);
    return p;
}

void DWCi_Ndi_destroyThreadEvent(void *threadEvent)
{
    DWCi_Ndi_free(threadEvent);
}

void DWCi_Ndi_kickThread(void *threadEvent)
{
    OS_SendMessage(&((THREADEVENTDESC *)threadEvent)->que, NULL, OS_MESSAGE_NOBLOCK);
}

void DWCi_Ndi_idleThread(void *threadEvent)
{
    OSMessage msg;
    OS_ReceiveMessage(&((THREADEVENTDESC *)threadEvent)->que, &msg, OS_MESSAGE_BLOCK);
}

void DWCi_Ndi_getMacAddress(char *macaddr)
{
    u8 madr[WM_SIZE_MACADDR];
    char strmadr[12];
    int i;

    OS_GetMacAddress(madr);

    for (i = 0; i < WM_SIZE_MACADDR; i++) {
        DWCi_Ndi_hexToStrFigure(&strmadr[i * 2], madr[i], 2);
    }

    DWCi_Ndi_encodeBASE64(macaddr, strmadr, 12);
}
