/*
  Project:  MOV
  File:     dwc_mov_wh.c
 */

#include <nitro.h>
#include <nitro/wm.h>
#include <nitro/cht.h>
#include <base/dwc_report.h>

#include "dwc_report.h"
#include "dwc_mov_wh.h"

/* ======================================================================
   static contents
   ====================================================================== */
typedef struct
{
	WMParentParam sParentParam ATTRIBUTE_ALIGN(32);

	// wh の状態（WH状態とは別モノです。外からは参照のみ）
	int sSysState;// = DWCi_MOV_WH_SYSSTATE_STOP;

	// 接続モード（外から設定し、このソース内では触りません）
	int sConnectMode;

	// MP 通信モードでのデータ受信ユーザ関数
	DWCi_MOV_WHReceiverFunc sReceiverFunc;

	// 接続許可判定用ユーザ関数
	DWCi_MOV_WHJudgeAcceptFunc sJudgeAcceptFunc;

	// 自分の aid が入ります（子機は切断・再接続時に変化する可能性あり）
	u16 sMyAid;

	// 接続状態を示す bitmap が格納されます
	u16 sConnectBitmap;

	// エラーコード格納用
	int sErrCode;

	// 乱数用
	u32 sRand;

	/* 通信利用率測定用 (DWCi_MOV_WH_StartMeasureChannel, DWCi_MOV_WH_GetMeasureChannel で使用) */
	u16 sChannel;
	u16 sChannelBusyRatio;
	u16 sChannelBitmap;

	/* WM 用システムワーク領域バッファ */
	u8 sWmBuffer[WM_SYSTEM_BUF_SIZE] ATTRIBUTE_ALIGN(32);
// 内部使用する送受信バッファとそのサイズ
	u8 sSendBuffer[MATH_MAX(DWCi_MOV_WH_PARENT_SEND_BUFFER_SIZE, DWCi_MOV_WH_CHILD_SEND_BUFFER_SIZE)]
	ATTRIBUTE_ALIGN(32);
	 u8 sRecvBuffer[MATH_MAX(DWCi_MOV_WH_PARENT_RECV_BUFFER_SIZE, DWCi_MOV_WH_CHILD_RECV_BUFFER_SIZE)]
	ATTRIBUTE_ALIGN(32);
	
	s32 sSendBufferSize;
	s32 sRecvBufferSize;


	/* 親機検索用 */
	WMBssDesc sBssDesc ATTRIBUTE_ALIGN(32);

	WMScanParam sScanParam ATTRIBUTE_ALIGN(32);
	DWCi_MOV_WHStartScanCallbackFunc sScanCallback;

	u16 sChannelIndex;
	u16 sAutoConnectFlag;

	BOOL sPictoCatchFlag;// = FALSE;

	/* WEP 設定用 */
	DWCi_MOV_WHParentWEPKeyGeneratorFunc sParentWEPKeyGenerator;// = NULL;

	DWCi_MOV_WHChildWEPKeyGeneratorFunc sChildWEPKeyGenerator;// = NULL;
	u16 sWEPKey[20/sizeof(u16)] ATTRIBUTE_ALIGN(32);

	/* データシェアリング用 */
	WMDataSharingInfo sDSInfo ATTRIBUTE_ALIGN(32);
	WMDataSet sDataSet ATTRIBUTE_ALIGN(32);

	WMKeySetBuf sWMKeySetBuf ATTRIBUTE_ALIGN(32);

} DWCi_MOV_WH_WORK;

DWCi_MOV_WH_WORK		*wh;//構造体へのアドレス

/* デバッグ出力フック関数 */
static void (*wh_trace) (unsigned long x, const char *, ...) =
#if !defined(SDK_FINALROM)
    DWC_Printf;
#else
    NULL;
#endif


/* ======================================================================
   state functions
   ====================================================================== */

// 乱数マクロ
#define DWCi_MOV_RAND()  ( (wh->sRand) = (wh->sRand) * 69069UL + 12345 )
#define DWCi_MOV_RAND_INIT(x) ( (wh->sRand) = (u32)(x) )

#define DWCi_MOV_WH_MAX(a, b) ( ((a) > (b)) ? (a) : (b) )

/* 不定期な通知を受け取る関数 */
static void DWCi_MOV_WH_IndicateHandler(void *arg);

/* (stateless) -> READY -> STOP -> IDLE */
static BOOL DWCi_MOV_WH_StateInInitialize(void);

#ifndef DWCi_MOV_WH_USE_DETAILED_INITIALIZE
static void DWCi_MOV_WH_StateOutInitialize(void *arg);
#else
static BOOL DWCi_MOV_WH_StateInEnable(void);
static void DWCi_MOV_WH_StateOutEnable(void *arg);
static BOOL DWCi_MOV_WH_StateInPowerOn(void);
static void DWCi_MOV_WH_StateOutPowerOn(void *arg);
#endif

/* IDLE -> MEASURECHANNEL -> IDLE */
static u16 DWCi_MOV_WH_StateInMeasureChannel(u16 channel);
static void DWCi_MOV_WH_StateOutMeasureChannel(void *arg);
static WMErrCode WHi_MeasureChannel(WMCallbackFunc func, u16 channel);
static s16 SelectChannel(u16 bitmap);


/* IDLE -> PARENT -> MP-PARENT */
static BOOL DWCi_MOV_WH_StateInSetParentParam(void);
static void DWCi_MOV_WH_StateOutSetParentParam(void *arg);
static BOOL DWCi_MOV_WH_StateInSetParentWEPKey(void);
static void DWCi_MOV_WH_StateOutSetParentWEPKey(void *arg);
static BOOL DWCi_MOV_WH_StateInStartParent(void);
static void DWCi_MOV_WH_StateOutStartParent(void *arg);
static BOOL DWCi_MOV_WH_StateInStartParentMP(void);
static void DWCi_MOV_WH_StateOutStartParentMP(void *arg);

/* IDLE -> SCAN */
static BOOL DWCi_MOV_WH_StateInStartScan(void);
static void DWCi_MOV_WH_StateOutStartScan(void *arg);

/* SCAN -> IDLE */
static BOOL DWCi_MOV_WH_StateInEndScan(void);
static void DWCi_MOV_WH_StateOutEndScan(void *arg);

/* IDLE -> CHILD -> MP-CHILD */
static BOOL DWCi_MOV_WH_StateInSetChildWEPKey(void);
static void DWCi_MOV_WH_StateOutSetChildWEPKey(void *arg);
static BOOL DWCi_MOV_WH_StateInStartChild(void);
static void DWCi_MOV_WH_StateOutStartChild(void *arg);
static BOOL DWCi_MOV_WH_StateInStartChildMP(void);
static void DWCi_MOV_WH_StateOutStartChildMP(void *arg);

/* MP + key sharing */
static BOOL DWCi_MOV_WH_StateInStartParentKeyShare(void);
static void DWCi_MOV_WH_StateOutStartParentKeyShare(void *arg);
static BOOL DWCi_MOV_WH_StateInEndParentKeyShare(void);
static void DWCi_MOV_WH_StateOutEndParentKeyShare(void *arg);
static BOOL DWCi_MOV_WH_StateInStartChildKeyShare(void);
static void DWCi_MOV_WH_StateOutStartChildKeyShare(void *arg);
static BOOL DWCi_MOV_WH_StateInEndChildKeyShare(void);
static void DWCi_MOV_WH_StateOutEndChildKeyShare(void *arg);

/* MP + SetMPData */
static BOOL DWCi_MOV_WH_StateInSetMPData(void *data, u16 datasize, DWCi_MOV_WHSendCallbackFunc callback);
static void DWCi_MOV_WH_StateOutSetMPData(void *arg);
static void DWCi_MOV_WH_PortReceiveCallback(void *arg);

/* MP-PARENT -> IDLE */
static BOOL DWCi_MOV_WH_StateInEndParentMP(void);
static void DWCi_MOV_WH_StateOutEndParentMP(void *arg);
static BOOL DWCi_MOV_WH_StateInEndParent(void);
static void DWCi_MOV_WH_StateOutEndParent(void *arg);
static BOOL DWCi_MOV_WH_StateInDisconnectChildren(u16 bitmap);
static void DWCi_MOV_WH_StateOutDisconnectChildren(void *arg);

/* MP-CHILD -> IDLE */
static BOOL DWCi_MOV_WH_StateInEndChildMP(void);
static void DWCi_MOV_WH_StateOutEndChildMP(void *arg);
static BOOL DWCi_MOV_WH_StateInEndChild(void);
static void DWCi_MOV_WH_StateOutEndChild(void *arg);

/* IDLE -> STOP -> READY -> (stateless) */
static BOOL DWCi_MOV_WH_StateInPowerOff(void);
static void DWCi_MOV_WH_StateOutPowerOff(void *arg);
static BOOL DWCi_MOV_WH_StateInDisable(void);
static void DWCi_MOV_WH_StateOutDisable(void *arg);
static void DWCi_MOV_WH_StateOutEnd(void *arg);

/* X -> IDLE */
static BOOL DWCi_MOV_WH_StateInReset(void);
static void DWCi_MOV_WH_StateOutReset(void *arg);


/* ======================================================================
   debug codes
   ====================================================================== */
#define DWCi_MOV_WMHIGH_DEBUG

#if defined(DWCi_MOV_WMHIGH_DEBUG)

#define DWCi_MOV_WH_TRACE    if(wh_trace) wh_trace

#define DWCi_MOV_WH_TRACE_STATE DWC_Printf(DWC_REPORTFLAG_UTIL, "%s (wh->sSysState) = %d\n", __func__, (wh->sSysState))

#define DWCi_MOV_WH_REPORT_FAILURE(result)                \
    do{ DWC_Printf(DWC_REPORTFLAG_UTIL, "Failed in %s, %s = %s\n",      \
                  __func__,                      \
                  #result,                       \
                  DWCi_MOV_WH_GetWMErrCodeName(result));  \
        DWCi_MOV_WH_SetError(result); }while(0)

#define DWCi_MOV_WH_ASSERT(exp) \
    (void) ((exp) || (OSi_Panic(__FILE__, __LINE__, "Failed assertion " #exp), 0))

#else  /* defined(DWCi_MOV_WMHIGH_DEBUG) */

#define DWCi_MOV_WH_TRACE_STATE                 /* */
#define DWCi_MOV_WH_TRACE(...)               ((void)0)
#define DWCi_MOV_WH_REPORT_FAILURE(result)   DWCi_MOV_WH_SetError(result)
#define DWCi_MOV_WH_ASSERT(exp)              ((void) 0)

#endif


//初期化関数
void DWCi_MOV_WH_MemInit(void *mw)
{
	int	size;

	wh = (DWCi_MOV_WH_WORK *)mw;
	
	size = sizeof(DWCi_MOV_WH_WORK);
	DWC_Printf(DWC_REPORTFLAG_UTIL, "size = %04x\n", size);
	//各変数初期化処理
	//whについて
	(wh->sSysState) = DWCi_MOV_WH_SYSSTATE_STOP;
	(wh->sPictoCatchFlag) = FALSE;
	(wh->sParentWEPKeyGenerator) = NULL;
	(wh->sChildWEPKeyGenerator) = NULL;

}



#if defined(DWCi_MOV_WMHIGH_DEBUG)
static const char *sStateNames[] = {
    "WM_STATE_READY",
    "WM_STATE_STOP",
    "WM_STATE_IDLE",
    "WM_STATE_CLASS1",
    "WM_STATE_TESTMODE",
    "WM_STATE_SCAN",
    "WM_STATE_CONNECT",
    "WM_STATE_PARENT",
    "WM_STATE_CHILD",
    "WM_STATE_MP_PARENT",
    "WM_STATE_MP_CHILD",
    "WM_STATE_DCF_CHILD",
};

static const char *DWCi_MOV_WH_GetWMErrCodeName(int result)
{
    static const char *errnames[] = {
        "WM_ERRCODE_SUCCESS",
        "WM_ERRCODE_FAILED",
        "WM_ERRCODE_OPERATING",
        "WM_ERRCODE_ILLEGAL_STATE",
        "WM_ERRCODE_WM_DISABLE",
        "WM_ERRCODE_NO_DATASET",
        "WM_ERRCODE_INVALID_PARAM",
        "WM_ERRCODE_NO_CHILD",
        "WM_ERRCODE_FIFO_ERROR",
        "WM_ERRCODE_TIMEOUT",
        "WM_ERRCODE_SEND_QUEUE_FULL",
        "WM_ERRCODE_NO_ENTRY",
        "WM_ERRCODE_OVER_MAX_ENTRY",
        "WM_ERRCODE_INVALID_POLLBITMAP",
        "WM_ERRCODE_NO_DATA",
        "WM_ERRCODE_SEND_FAILED",
        "WM_ERRCODE_DCF_TEST",
        "WM_ERRCODE_WL_INVALID_PARAM",
        "WM_ERRCODE_WL_LENGTH_ERR",
        "WM_ERRCODE_FLASH_ERROR",

        "DWCi_MOV_WH_ERRCODE_DISCONNECTED",
        "DWCi_MOV_WH_ERRCODE_PARENT_NOT_FOUND",
        "DWCi_MOV_WH_ERRCODE_NO_RADIO",
    };

    if (0 <= result && result < sizeof(errnames) / sizeof(char *))
    {
        return errnames[result];
    }
    else
    {
        return "N/A";
    }
}

static const char *DWCi_MOV_WH_GetWMStateCodeName(u16 code)
{
    static const char *statenames[] = {
        "WM_STATECODE_PARENT_START",
        "N/A",
        "WM_STATECODE_BEACON_SENT",
        "WM_STATECODE_SCAN_START",
        "WM_STATECODE_PARENT_NOT_FOUND",
        "WM_STATECODE_PARENT_FOUND",
        "WM_STATECODE_CONNECT_START",
        "WM_STATECODE_CONNECTED",
        "WM_STATECODE_BEACON_LOST",
        "WM_STATECODE_DISCONNECTED",
        "WM_STATECODE_MP_START",
        "WM_STATECODE_MPEND_IND",
        "WM_STATECODE_MP_IND",
        "WM_STATECODE_MPACK_IND",
        "WM_STATECODE_DCF_START",
        "WM_STATECODE_DCF_IND",
        "WM_STATECODE_BEACON_RECV",
        "WM_STATECODE_DISASSOCIATE",
        "WM_STATECODE_REASSOCIATE",
        "WM_STATECODE_AUTHENTICATE",
        "WM_STATECODE_PORT_SEND",
        "WM_STATECODE_PORT_RECV",
        "WM_STATECODE_FIFO_ERROR",
    };

    if (0 <= code && code < sizeof(statenames) / sizeof(char *))
    {
        return statenames[code];
    }
    else
    {
        return "N/A";
    }
}

static const char *DWCi_MOV_WH_GetWMApiidName(u16 apiid)
{
    static const char *apinames[] = {
        "WM_APIID_INITIALIZE",
        "WM_APIID_RESET",
        "WM_APIID_END",

        "WM_APIID_ENABLE",
        "WM_APIID_DISABLE",
        "WM_APIID_POWER_ON",
        "WM_APIID_POWER_OFF",

        "WM_APIID_SET_P_PARAM",
        "WM_APIID_START_PARENT",
        "WM_APIID_END_PARENT",
        "WM_APIID_START_SCAN",
        "WM_APIID_END_SCAN",
        "WM_APIID_START_CONNECT",
        "WM_APIID_DISCONNECT",
        "WM_APIID_START_MP",
        "WM_APIID_SET_MP_DATA",
        "WM_APIID_END_MP",
        "WM_APIID_START_DCF",
        "WM_APIID_SET_DCF_DATA",
        "WM_APIID_END_DCF",
        "WM_APIID_SET_WEPKEY",
        "WM_APIID_START_KS",
        "WM_APIID_END_KS",
        "WM_APIID_GET_KEYSET",
        "WM_APIID_SET_GAMEINFO",
        "WM_APIID_SET_BEACON_IND",
        "WM_APIID_START_TESTMODE",
        "WM_APIID_STOP_TESTMODE",
        "WM_APIID_VALARM_MP",
        "WM_APIID_SET_LIFETIME",
        "WM_APIID_MEASURE_CHANNEL",
        "WM_APIID_INIT_W_COUNTER",
        "WM_APIID_GET_W_COUNTER",
        "WM_APIID_SET_ENTRY",
        "WM_APIID_AUTO_DEAUTH",
        "WM_APIID_SET_MP_FREQ",
        "WM_APIID_SET_BEACON_PERIOD",
        "WM_APIID_AUTO_DISCONNECT",

        "WM_APIID_KICK_MP_PARENT",
        "WM_APIID_KICK_MP_CHILD",
        "WM_APIID_KICK_MP_RESUME",
    };
    static const char *apinames_indicates[] = {
        "WM_APIID_INDICATION",
        "WM_APIID_PORT_SEND",
        "WM_APIID_PORT_RECV",
        "WM_APIID_READ_STATUS"
    };
    static const char *apiname_unknown = "WM_APIID_UNKNOWN";

    if (0 <= apiid && apiid < sizeof(apinames) / sizeof(char *))
    {
        return apinames[apiid];
    }
    else if (WM_APIID_INDICATION <= apiid &&
             apiid < WM_APIID_INDICATION + sizeof(apinames_indicates) / sizeof(char *))
    {
        return apinames_indicates[apiid - WM_APIID_INDICATION];
    }
    else if (apiid == WM_APIID_UNKNOWN)
    {
        return apiname_unknown;
    }
    else
    {
        return "N/A";
    }
}

static void DWCi_MOV_WH_OutputWMState(void)
{
    WMStatus s;

    if (WM_ReadStatus(&s) == WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "state = %s\n", DWCi_MOV_WH_GetWMStateCodeName(s.state));
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "apiid = %s\n", DWCi_MOV_WH_GetWMApiidName(s.BusyApiid));
    }
    else
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "WM not Initialized\n");
    }
}

static void DWCi_MOV_WH_OutputBitmap(u16 bitmap)
{
    u16 i;
    for (i = 15; i >= 0; --i)
    {
        if ((bitmap >> i) & 0x01)
        {
            DWC_Printf(DWC_REPORTFLAG_UTIL, "o");
        }
        else
        {
            DWC_Printf(DWC_REPORTFLAG_UTIL, "-");
        }
    }

    DWC_Printf(DWC_REPORTFLAG_UTIL, "\n");
}

static void DWCi_MOV_WH_ChangeSysState(int state)
{
    static const char *statenames[] = {
        "DWCi_MOV_WH_SYSSTATE_STOP",
        "DWCi_MOV_WH_SYSSTATE_IDLE",
        "DWCi_MOV_WH_SYSSTATE_SCANNING",
        "DWCi_MOV_WH_SYSSTATE_BUSY",
        "DWCi_MOV_WH_SYSSTATE_CONNECTED",
        "DWCi_MOV_WH_SYSSTATE_DATASHARING",
        "DWCi_MOV_WH_SYSSTATE_KEYSHARING",
        "DWCi_MOV_WH_SYSSTATE_MEASURECHANNEL",
        "DWCi_MOV_WH_SYSSTATE_CONNECT_FAIL",
        "DWCi_MOV_WH_SYSSTATE_ERROR",
    };

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "%s -> ", statenames[(wh->sSysState)]);
    (wh->sSysState) = state;
    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "%s\n", statenames[(wh->sSysState)]);
}

#else

#define DWCi_MOV_WH_GetWMErrCodeName(result)    ("")
#define DWCi_MOV_WH_GetWMStateCodeName(result)  ("")
#define DWCi_MOV_WH_GetWMApiidName(result)      ("")

static void DWCi_MOV_WH_OutputWMState(void)
{;
}
static void DWCi_MOV_WH_OutputBitmap(void)
{;
}

static void DWCi_MOV_WH_ChangeSysState(int state)
{
    (wh->sSysState) = state;
}

#endif

static void DWCi_MOV_WH_SetError(int code)
{
    // 既にシステムが ERROR 状態になっている場合は、上書きしない。
    if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_ERROR || (wh->sSysState) == DWCi_MOV_WH_SYSSTATE_FATAL)
    {
        return;
    }

    (wh->sErrCode) = code;
}



/* ======================================================================
   state functions
   ====================================================================== */

/* ----------------------------------------------------------------------
   state : setparentparam
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInSetParentParam(void)
{
    // この状態では、親機の持っているゲーム情報を ARM7 に渡しています。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    result = WM_SetParentParameter(DWCi_MOV_WH_StateOutSetParentParam, &(wh->sParentParam));
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutSetParentParam(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    if ((wh->sParentWEPKeyGenerator) != NULL)
    {
        // WEP Key Generator が設定されていれば、WEP Key の設定へ
        if (!DWCi_MOV_WH_StateInSetParentWEPKey())
        {
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        }
    }
    else
    {
        // 正常に進行していれば次は StartParent 状態へ。
        if (!DWCi_MOV_WH_StateInStartParent())
        {
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        }
    }
}

static BOOL DWCi_MOV_WH_StateInSetParentWEPKey(void)
{
    u16 wepmode;
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    wepmode = (*(wh->sParentWEPKeyGenerator))((wh->sWEPKey), &(wh->sParentParam));
    result = WM_SetWEPKey(DWCi_MOV_WH_StateOutSetParentWEPKey, wepmode, (wh->sWEPKey));
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutSetParentWEPKey(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    // 正常に進行していれば次は StartParent 状態へ。
    if (!DWCi_MOV_WH_StateInStartParent())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
    }
}


/* ----------------------------------------------------------------------
   state : StartParent
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartParent(void)
{
    // この状態では StartParent 関数を呼び、親機としての設定を開始します。

    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    if ( ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_CONNECTED)
         || ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_KEYSHARING) 
         || ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_DATASHARING) )
    {
        // 以上の場合には既に親としての設定は済んでいるはず。
        return TRUE;
    }

    result = WM_StartParent(DWCi_MOV_WH_StateOutStartParent);

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    (wh->sMyAid) = 0;
    (wh->sConnectBitmap) = DWCi_MOV_WH_BITMAP_EMPTY;

    return TRUE;
}

static void DWCi_MOV_WH_StateOutStartParent(void *arg)
{
    // StartParent で設定したコールバック関数は、
    // 1) ビーコンが送信された
    // 2) 新しく子機が接続した
    // 3) StartParent が終了した
    // 4) 子機の切断を検知
    // と、何通りかのケースで呼ばれるので、区別する必要があります。

    WMStartParentCallback *cb = (WMStartParentCallback *)arg;
    const u16 target_bitmap = (u16)(1 << cb->aid);

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    switch (cb->state)
    {
        //-----------------------------------
        // ビーコン送信通知
    case WM_STATECODE_BEACON_SENT:
        // ビーコン送信通知は無視します。
        break;

        //-----------------------------------
        // 子機の接続を通知
    case WM_STATECODE_CONNECTED:
        {
            // cb->macAddress に接続してきた子機の MAC アドレスが入っています。
            // cb->ssid は子機が WM_StartConnect の ssid 引数にセットしたデータです。
            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "StartParent - new child (aid %x) connected\n", cb->aid);
            // 接続してきた子機が接続許可条件を満たしているかどうかをチェック
            if ((wh->sJudgeAcceptFunc) != NULL)
            {
                if (!(wh->sJudgeAcceptFunc)(cb))
                {
                    WMErrCode result;
                    // 接続を切断します。
                    result = WM_Disconnect(NULL, cb->aid);
                    if (result != WM_ERRCODE_OPERATING)
                    {
                        DWCi_MOV_WH_REPORT_FAILURE(result);
                        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
                    }
                    break;
                }
            }
            (wh->sConnectBitmap) |= target_bitmap;
        }
        break;

        //-----------------------------------
        // 子機の切断を通知
    case WM_STATECODE_DISCONNECTED:
        {
            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "StartParent - child (aid %x) disconnected\n", cb->aid);
            // cb->macAddress には, 切断された子機の MAC アドレスが入っています。
            (wh->sConnectBitmap) &= ~target_bitmap;
        }
        break;

        //-----------------------------------
        // StartParentの処理が終了
    case WM_STATECODE_PARENT_START:
        {
            // MP 通信状態に移行します。
            if (!DWCi_MOV_WH_StateInStartParentMP())
            {
                DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
            }
        }
        break;

        //-----------------------------------
    default:
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "unknown indicate, state = %d\n", cb->state);
    }
}

/* ----------------------------------------------------------------------
   state : StartParentMP
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartParentMP(void)
{
    // WM_Start 関数を呼び、 MP 通信プロトコルによる接続を開始します。

    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    if (((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_CONNECTED)
        || ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_KEYSHARING) || ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_DATASHARING))
    {
        return TRUE;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_CONNECTED);
    result = WM_StartMP(DWCi_MOV_WH_StateOutStartParentMP,
                        (u16 *)(wh->sRecvBuffer),
                        (u16)(wh->sRecvBufferSize), (u16 *)(wh->sSendBuffer), (u16)(wh->sSendBufferSize), 1);

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutStartParentMP(void *arg)
{
    // StartMP で指定したコールバック関数は、
    // 1) StartMP によるモード開始時
    // 2) MP シーケンス完了（親機のみ）
    // 3) MP 受信（子機のみ）
    // 4) MP シーケンス完了通知(ACK受信)を検出（子機のみ）
    // の４通りのケースで呼ばれるため、区別する必要があります。

    WMstartMPCallback *cb = (WMstartMPCallback *)arg;
    // DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    switch (cb->state)
    {
    case WM_STATECODE_MP_START:
        // StartMP 正常終了の通知。
        // これ以降、送受信可能になります。

        if ((wh->sConnectMode) == DWCi_MOV_WH_CONNECTMODE_KS_PARENT)
        {
            // キーシェアリング指定だった場合は、更に StartParentKeyShare へ
            // 移行します。
            if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_CONNECTED)
            {
                // 通常の MP 接続。
                if (!DWCi_MOV_WH_StateInStartParentKeyShare())
                {
                    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInStartParentKeyShare failed\n");
                    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
                }
                return;

            }
            else if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_KEYSHARING)
            {
                // 既にキーシェアリング状態になっている模様。
                return;
            }
        }
        else if ((wh->sConnectMode) == DWCi_MOV_WH_CONNECTMODE_DS_PARENT)
        {
            // データシェアリング指定の場合は、StartDataSharing を呼びます。
            // この関数は同期動作関数なので、WH状態の遷移はしません。
            WMErrCode result;
            u16 aidBitmap;

            aidBitmap = (u16)((1 << (DWCi_MOV_WH_CHILD_MAX + 1)) - 1);   // 下位 DWCi_MOV_WH_CHILD_MAX+1 ビットが1の bitmap
            result = WM_StartDataSharing(&(wh->sDSInfo), DWCi_MOV_WH_DS_PORT, aidBitmap, DWCi_MOV_WH_DS_DATA_SIZE, TRUE);

            if (result != WM_ERRCODE_SUCCESS)
            {
                DWCi_MOV_WH_REPORT_FAILURE(result);
                DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
                return;
            }
            // DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "WM_StartDataSharing OK\n");
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_DATASHARING);
            return;
        }

        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_CONNECTED);
        break;

    case WM_STATECODE_MPEND_IND:
        // 親機の受信完了通知。

        // cb->recvBuf で子機から受信したデータフレームの内容を受け取れますが、
        // 通常のデータ受信は WM_SetPortCallback でコールバックを設定してください。
        // また、データシェアリング・キーシェアリングを使う場合は、
        // 受信処理は内部的に行われますので、WM_SetPortCallback を使う必要もありません。
        break;

    case WM_STATECODE_MP_IND:
    case WM_STATECODE_MPACK_IND:
        // 親機ならここへは来ないはずです。

    default:
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "unknown indicate, state = %d\n", cb->state);
        break;
    }
}

/* ----------------------------------------------------------------------
  state : StartParentKeyShare
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartParentKeyShare(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_KEYSHARING);

    // WM_StartKeySharing 関数を呼び、キーシェアリングを開始します。
//    result = WM_StartKeySharing(DWCi_MOV_WH_StateOutStartParentKeyShare, &(wh->sWMKeySetBuf));
    result = WM_StartKeySharing(&(wh->sWMKeySetBuf), DWCi_MOV_WH_DS_PORT);

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutStartParentKeyShare(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
    }
}

/* ----------------------------------------------------------------------
   state : EndParentKeyShare
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEndParentKeyShare(void)
{
    // WM_EndKeySharing を呼び、キーシェアリングを終了します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

//    result = WM_EndKeySharing(DWCi_MOV_WH_StateOutEndParentKeyShare);
    result = WM_EndKeySharing(&(wh->sWMKeySetBuf));

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndParentKeyShare(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_Reset();
        return;
    }

    // 自動的に、 MP 通信の終了処理を開始します。
    if (!DWCi_MOV_WH_StateInEndParentMP())
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInEndParentMP failed\n");
        DWCi_MOV_WH_Reset();
        return;
    }
}

/* ----------------------------------------------------------------------
   state : EndParentMP
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEndParentMP(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    // これ以降、送受信不可能になります。
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    result = WM_EndMP(DWCi_MOV_WH_StateOutEndParentMP);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndParentMP(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_Reset();
        return;
    }

    // 自動的に、終了処理を開始します。
    if (!DWCi_MOV_WH_StateInEndParent())
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInEndParent failed\n");
        DWCi_MOV_WH_Reset();
        return;
    }
}

/* ----------------------------------------------------------------------
   state : EndParent
   ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEndParent(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    // ここで、親機としての動作を終了します。
    // 接続中の子機がいる場合は、個別に認証を切断した後
    // 親機としての活動が停止されます。
    result = WM_EndParent(DWCi_MOV_WH_StateOutEndParent);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndParent(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }

    // ここで、親機としての切断処理は完了し アイドリング（待機中）状態に戻ります。
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_ChildConnectAuto
   Description: 子機接続シーケンスを開始します。
                ただし、DWCi_MOV_WH_ParentConnect や DWCi_MOV_WH_ChildConnect で指定する
                各種設定を内部の自動処理に任せます。
   Arguments:   mode    - DWCi_MOV_WH_CONNECTMODE_MP_CHILD ならば子機としてMP開始。
                          DWCi_MOV_WH_CONNECTMODE_DS_CHILD ならば子機としてDataSharing開始。
                          DWCi_MOV_WH_CONNECTMODE_KS_CHILD ならば子機としてKeySharing開始。

                macAddr - 接続する親機のMACアドレスを指定
                          0xFFFFFFならばすべての親機を検索する。
                          
                channel - 親を検索するチャンネルを指定
                          0ならばすべてのチャンネルを検索する。
                          
   ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_ChildConnectAuto(int mode, const u8 *macAddr, u16 channel)
{
    DWCi_MOV_WH_TRACE_STATE;

    // WM_StartMP() 用の送受信バッファサイズ計算
    // 事前に静的にバッファを確保したい場合は WM_SIZE_MP_* 関数マクロを、
    // 動的に確保して構わない場合は、親子接続後で WM_StartMP() を呼び出す直前に
    // WM_GetReceiveBufferSize() API を用います。
    // 同様に事前に静的にバッファを確保したい場合は WM_SIZE_MP_* 関数マクロを、
    // 動的に確保して構わない場合は、親子接続後で WM_StartMP() を呼び出す直前に
    // WM_GetSendBufferSize() API を用います。
    (wh->sRecvBufferSize) = DWCi_MOV_WH_CHILD_RECV_BUFFER_SIZE;
    (wh->sSendBufferSize) = DWCi_MOV_WH_CHILD_SEND_BUFFER_SIZE;

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "recv buffer size = %d\n", (wh->sRecvBufferSize));
    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "send buffer size = %d\n", (wh->sSendBufferSize));

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_SCANNING);

    // 子機モードで検索開始。
    (wh->sBssDesc).channel = 1;
    *(u16 *)(&(wh->sScanParam).bssid[4]) = *(u16 *)(macAddr + 4);
    *(u16 *)(&(wh->sScanParam).bssid[2]) = *(u16 *)(macAddr + 2);
    *(u16 *)(&(wh->sScanParam).bssid[0]) = *(u16 *)(macAddr + 0);

    (wh->sConnectMode) = mode;

    (wh->sScanCallback) = NULL;
    (wh->sChannelIndex) = channel;
    (wh->sScanParam).channel = 0;
    (wh->sAutoConnectFlag) = TRUE;

    if (!DWCi_MOV_WH_StateInStartScan())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }

    return TRUE;
}


/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_TurnOnPictoCatch

  Description:  ピクトチャットサーチ機能を有効にする。
                DWCi_MOV_WH_StartScanにてスキャン中に、ピクトチャットを発見した場合にも
                コールバック関数が呼ばれるようになる。

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_TurnOnPictoCatch(void)
{
    (wh->sPictoCatchFlag) = TRUE;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_TurnOffPictoCatch

  Description:  ピクトチャットサーチ機能を無効にする。
                DWCi_MOV_WH_StartScanにてスキャン中に、ピクトチャットを発見した場合でも
                無視されるようになる。

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_TurnOffPictoCatch(void)
{
    (wh->sPictoCatchFlag) = FALSE;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_StartScan

  Description:  親機のビーコンを取得する関数

  Arguments:    callback - 親機発見時に返すコールバックを設定する。
                
                macAddr  - 接続する親機のMACアドレスを指定
                           0xFFFFFFならばすべての親機を検索する。
                           
                channel  - 親を検索するチャンネルを指定
                           0ならばすべてのチャンネルを検索する。

  Returns:      None.
 *---------------------------------------------------------------------------*/
BOOL DWCi_MOV_WH_StartScan(DWCi_MOV_WHStartScanCallbackFunc callback, const u8 *macAddr, u16 channel)
{
    DWCi_MOV_WH_TRACE_STATE;
    DWCi_MOV_WH_ASSERT((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_CONNECTED);

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_SCANNING);

    (wh->sScanCallback) = callback;
    (wh->sChannelIndex) = channel;
    (wh->sScanParam).channel = 0;
    (wh->sAutoConnectFlag) = FALSE;          // 自動接続はしない

    // 検索するMACアドレスの条件を設定
    *(u16 *)(&(wh->sScanParam).bssid[4]) = *(u16 *)(macAddr + 4);
    *(u16 *)(&(wh->sScanParam).bssid[2]) = *(u16 *)(macAddr + 2);
    *(u16 *)(&(wh->sScanParam).bssid[0]) = *(u16 *)(macAddr);

    if (!DWCi_MOV_WH_StateInStartScan())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }

    return TRUE;
}

/* ----------------------------------------------------------------------
  state : StartScan
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartScan(void)
{
    // この状態の時、親機を探索します。
    WMErrCode result;
    u16 chanpat;

    DWCi_MOV_WH_ASSERT((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_SCANNING);

    chanpat = WM_GetAllowedChannel();

    // 無線が使用可能かどうかをチェックする
    if (chanpat == 0x8000)
    {
        // 0x8000 が返ってきた場合は、無線が初期化されていないなど
        // 無線ライブラリの状態異常を表しているのでエラーにします。
        DWCi_MOV_WH_REPORT_FAILURE(WM_ERRCODE_ILLEGAL_STATE);
        return FALSE;
    }
    if (chanpat == 0)
    {
        // 無線が使えない状態。
        DWCi_MOV_WH_REPORT_FAILURE(DWCi_MOV_WH_ERRCODE_NO_RADIO);
        return FALSE;
    }

    if ((wh->sChannelIndex) == 0)
    {
        /* 現在の指定から昇順に、可能なチャンネルを検索します */
        while (TRUE)
        {
            (wh->sScanParam).channel++;
            if ((wh->sScanParam).channel > 16)
            {
                (wh->sScanParam).channel = 1;
            }

            if (chanpat & (0x0001 << ((wh->sScanParam).channel - 1)))
            {
                break;
            }
        }
    }
    else
    {
        (wh->sScanParam).channel = (u16)(wh->sChannelIndex);
    }

    (wh->sScanParam).maxChannelTime = WM_GetDispersionScanPeriod();
    (wh->sScanParam).scanBuf = &(wh->sBssDesc);
    result = WM_StartScan(DWCi_MOV_WH_StateOutStartScan, &(wh->sScanParam));

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }
    return TRUE;
}


static void DWCi_MOV_WH_StateOutStartScan(void *arg)
{
    WMstartScanCallback *cb = (WMstartScanCallback *)arg;

    // スキャンコマンドに失敗した場合
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    if ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_SCANNING)
    {
        // 状態が変更されていればスキャン終了
        if (!DWCi_MOV_WH_StateInEndScan())
        {
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        }
        return;
    }

    switch (cb->state)
    {
    case WM_STATECODE_SCAN_START:
        return;

    case WM_STATECODE_PARENT_NOT_FOUND:
        break;

    case WM_STATECODE_PARENT_FOUND:
        // 親機が見つかった場合
        // GUIDELINE : ガイドライン準拠ポイント(6.3.5)
        // ggid を比較し、違っていたら失敗とします。
        // まず、WMBssDesc.gameInfoLength を確認し、
        // ggid に有効な値が入っていることから調べる必要があります。

        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateOutStartScan : MAC=%02x%02x%02x%02x%02x%02x ",
                 cb->macAddress[0],
                 cb->macAddress[1],
                 cb->macAddress[2], cb->macAddress[3], cb->macAddress[4], cb->macAddress[5]);

        // BssDescの情報がARM7側から書き込まれているため
        // バッファに設定されたBssDescのキャッシュを破棄
        DC_InvalidateRange(&(wh->sBssDesc), sizeof(WMbssDesc));

        // 親機がピクトチャットかどうか判定
        if ((wh->sPictoCatchFlag))
        {
            if (CHT_IsPictochatParent(&(wh->sBssDesc)))
            {
                // 親機がピクトチャットである場合
                DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "pictochat parent find\n");
                if ((wh->sScanCallback) != NULL)
                {
                    (wh->sScanCallback)(&(wh->sBssDesc));
                }
                break;
            }
        }

        if (cb->gameInfoLength < 8 || cb->gameInfo.ggid != (wh->sParentParam).ggid)
        {
            // GGIDが違っていれば無視する
            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "not my parent ggid \n");
            break;
        }

        // エントリーフラグが立っていなければ子機を受付中でないので無視する
        // またマルチブートフラグが立っている場合は、DSダウンロード親機であるので無視する。
        if ( ( cb->gameInfo.gameNameCount_attribute & (WM_ATTR_FLAG_ENTRY | WM_ATTR_FLAG_MB) )
             != WM_ATTR_FLAG_ENTRY )
        {
            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "not recieve entry\n");
            break;
        }

        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "parent find\n");

        // コールバックが必要ならば呼び出し
        if ((wh->sScanCallback) != NULL)
        {
            (wh->sScanCallback)(&(wh->sBssDesc));
        }

        // 見つかった親機に自動接続のためスキャン終了
        if ((wh->sAutoConnectFlag))
        {
            if (!DWCi_MOV_WH_StateInEndScan())
            {
                DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
            }
            return;
        }
        break;
    }

    // チャンネルを変更して再スキャンを開始します。
    if (!DWCi_MOV_WH_StateInStartScan())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
    }
}

/* ----------------------------------------------------------------------
   state : EndScan
  ---------------------------------------------------------------------- */

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_EndScan

  Description:  親機のビーコンを取得する関数

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
BOOL DWCi_MOV_WH_EndScan(void)
{
    if ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_SCANNING)
    {
        return FALSE;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
    return TRUE;
}


static BOOL DWCi_MOV_WH_StateInEndScan(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    // この状態では、スキャンの終了処理を行います。
    result = WM_EndScan(DWCi_MOV_WH_StateOutEndScan);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndScan(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);

    if (!(wh->sAutoConnectFlag))
    {
        return;
    }

    if ((wh->sChildWEPKeyGenerator) != NULL)
    {
        // WEP Key Generator が設定されていれば、WEP Key の設定へ
        if (!DWCi_MOV_WH_StateInSetChildWEPKey())
        {
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        }
    }
    else
    {
        // スキャン終了処理が終了したので、そのまま子機としての活動を
        // 開始します。
        if (!DWCi_MOV_WH_StateInStartChild())
        {
            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateOutEndScan : startchild failed\n");
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        }
    }
}

static BOOL DWCi_MOV_WH_StateInSetChildWEPKey(void)
{
    u16 wepmode;
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    wepmode = (*(wh->sChildWEPKeyGenerator))((wh->sWEPKey), &(wh->sBssDesc));
    result = WM_SetWEPKey(DWCi_MOV_WH_StateOutSetChildWEPKey, wepmode, (wh->sWEPKey));
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutSetChildWEPKey(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    // 子機として親機に接続します
    if (!DWCi_MOV_WH_StateInStartChild())
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateOutSetChildWEPKey : startchild failed\n");
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
    }
}


/* ----------------------------------------------------------------------
   state : StartChild
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartChild(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    if (((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_CONNECTED)
        || ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_KEYSHARING) || ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_DATASHARING))
    {
        // 既に接続済み。
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInStartChild : already connected?\n");
        return TRUE;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    result = WM_StartConnectEx(DWCi_MOV_WH_StateOutStartChild, &(wh->sBssDesc), NULL, TRUE,
                               (u16)(((wh->sChildWEPKeyGenerator)!=NULL) ? WM_AUTHMODE_SHARED_KEY : WM_AUTHMODE_OPEN_SYSTEM));
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutStartChild(void *arg)
{
    // StartConnect で設定されたコールバックは、
    // 1) 接続処理の開始時
    // 2) 認証終了時
    // 3) 接続完了後、親機側から切断された時
    // 4) 最大台数以上の接続をしようとした時
    // という複数のケースで呼ばれるので、各々区別する必要があります。
    // この関数の場合、次へ進んで良いのは 2) のときのみです。

    WMStartConnectCallback *cb = (WMStartConnectCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);

        if (cb->errcode == WM_ERRCODE_OVER_MAX_ENTRY)
        {
            // GUIDELINE : ガイドライン準拠ポイント(6.3.7)
            // 自分（子機）が親機の対応台数からあふれてしまっている場合。
            // ここでは致命的エラーとします。
            // この時は、メイン側で何か表示する必要があります。
            // エラーコードが WM_ERRCODE_OVER_MAX_ENTRY だったかどうかは
            // DWCi_MOV_WH_GetLastError 関数でチェック出来ます。
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
            return;
        }
        else if (cb->errcode == WM_ERRCODE_NO_ENTRY)
        {
            // 自分（子機）が接続しようと試みた親機が
            // エントリーを受け付けていない場合。
            // ここでは致命的エラーとします。
            // この時は、メイン側で何か表示する必要があります。
            // エラーコードが WM_ERRCODE_NO_ENTRY だったかどうかは
            // DWCi_MOV_WH_GetLastError 関数でチェック出来ます。
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
            return;
        }
        else if (cb->errcode == WM_ERRCODE_FAILED)
        {
            // 自分（子機）が接続しようと試みた親機がいなくなってしまった等の
            // 理由で、接続要求がタイムアウトした場合。
            // ここでは致命的エラーとします。
            // この時は、メイン側でリセットした上で接続をリトライするか、
            // もしくは何か表示する必要があります。
            // エラーコードが WM_ERRCODE_FAILED だったかどうかは
            // DWCi_MOV_WH_GetLastError 関数でチェック出来ます。
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_CONNECT_FAIL);
            return;
        }
        else
        {
            // 親機のチャンネル設定が不正な場合にはWM_ERRCODE_INVALID_PARAMが
            // 返る可能性もある。
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        }
        return;
    }

    if (cb->state == WM_STATECODE_BEACON_LOST)
    {
        // 接続中の親機からのビーコンを 16 回連続で受信失敗しました。
        // ビーコンを見失うと、V ブランク同期が崩れてしまう可能性と、
        // 親機が次のセッションを開始している(TGID が変わった)ことに
        // 気づけない可能性があります。

        // このデモでは特に何も行いません。
        return;
    }

    if (cb->state == WM_STATECODE_CONNECTED)
    {
        // 認証終了時。
        // cb->aid に自分に割り振られた AID が入っています。
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "Connect to Parent\n");
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_CONNECTED);
        if (!DWCi_MOV_WH_StateInStartChildMP())
        {
            /* FIXME : ここは BUSY のまま置いておいて良いのか? */
            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInStartChildMP failed\n");
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
            return;
        }

        // 自分の aid を保存しておく。
        (wh->sMyAid) = cb->aid;
        return;

    }
    else if (cb->state == WM_STATECODE_CONNECT_START)
    {
        // 接続処理の開始時。
        // 親機がいなくなっていた場合などに WM_ERRCODE_FAILED が、
        // 親機がエントリーを受け付けていない場合は WM_ERRCODE_NO_ENTRY が、
        // 親機の接続数がいっぱいの場合は WM_ERRCODE_OVER_MAX_ENTRY が、
        // それぞれ cb->errcode に返っています。
        // ここでは何も行わず、認証の終了を待ちます。
        return;

    }
    else if (cb->state == WM_STATECODE_DISCONNECTED)
    {
        // GUIDELINE : ガイドライン準拠ポイント(6.3.1)
        // 親機から切断されてしまった場合。
        // 上(6.3.7)と同様の処理（何か表示する）が必要です。
        // この時のエラーコードは、 DWCi_MOV_WH_ERRCODE_DISCONNECTED です
        // （`WM_'ではない事に注意）。
        // こうなる場合（親から切断）は、普通のゲーム中にもありえる
        // でしょうが、ここではとりあえずエラーの一種としておいて
        // メイン側で対応します。

        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "Disconnected from Parent\n");
        DWCi_MOV_WH_SetError(DWCi_MOV_WH_ERRCODE_DISCONNECTED);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "unknown state %d, %s\n", cb->state, DWCi_MOV_WH_GetWMStateCodeName(cb->state));
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
}

/* ----------------------------------------------------------------------
   state : StartChildMP
   ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartChildMP(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    result = WM_StartMP(DWCi_MOV_WH_StateOutStartChildMP,
                        (u16 *)(wh->sRecvBuffer),
                        (u16)(wh->sRecvBufferSize), (u16 *)(wh->sSendBuffer), (u16)(wh->sSendBufferSize), 1);

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutStartChildMP(void *arg)
{
    WMstartMPCallback *cb = (WMstartMPCallback *)arg;
    // DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {

        if (cb->errcode == WM_ERRCODE_SEND_FAILED)
        {
            // WM_STATECODE_MPACK_IND において
            // MPACK フレームにより親機の受信エラーが通知された場合。
            // 再送処理などは別の場所で行われているため、
            // ここでは特に何もする必要はありません。デバッグ用です。
            return;

        }
        else if (cb->errcode == WM_ERRCODE_TIMEOUT)
        {
            // MP フレームの受信後、一定時間経っても MPACK フレームが
            // 受信できなかった場合。(cb->state == WM_STATECODE_MPACK_IND)
            // 再送処理などは別の場所で行われているため、
            // ここでは特に何もする必要はありません。デバッグ用です。
            return;

        }
        else if (cb->errcode == WM_ERRCODE_INVALID_POLLBITMAP)
        {
            // WM_STATECODE_MP_IND, WM_STATECODE_MPACK_IND において
            // 自分宛てでないフレームを受け取った場合。
            // 3 台以上の通信でしばしば発生するため、
            // 致命的エラーにしてはいけません。
            // ここでは特に何もする必要はありません。デバッグ用です。
            return;
        }

        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_Reset();
        return;
    }

    switch (cb->state)
    {
    case WM_STATECODE_MP_START:
        // StartMP が正常終了した通知。
        // これ以降、送受信可能となります。

        if ((wh->sConnectMode) == DWCi_MOV_WH_CONNECTMODE_KS_CHILD)
        {
            // キーシェアリング指定だった場合。
            if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_KEYSHARING)
            {
                // 既にキーシェアリング状態にあるので、何もしません。
                return;
            }

            if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_CONNECTED)
            {
                // 更に StartChildKeyShare へ移行します。
                if (!DWCi_MOV_WH_StateInStartChildKeyShare())
                {
                    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInStartChildKeyShare failed\n");
                    (void)DWCi_MOV_WH_Finalize();
                }
                return;
            }

        }
        else if ((wh->sConnectMode) == DWCi_MOV_WH_CONNECTMODE_DS_CHILD)
        {
            // データシェアリング指定だった場合は、 WM_StartDataSharing を
            // 呼びます。この関数は同期関数なので、WH状態の遷移はしていません。
            WMErrCode result;
            u16 aidBitmap;

            aidBitmap = (u16)((1 << (DWCi_MOV_WH_CHILD_MAX + 1)) - 1);   // 下位 DWCi_MOV_WH_CHILD_MAX+1 ビットが1の bitmap
            result = WM_StartDataSharing(&(wh->sDSInfo), DWCi_MOV_WH_DS_PORT, aidBitmap, DWCi_MOV_WH_DS_DATA_SIZE, TRUE);
            if (result != WM_ERRCODE_SUCCESS)
            {
                DWCi_MOV_WH_REPORT_FAILURE(result);
                (void)DWCi_MOV_WH_Finalize();
                return;
            }

            DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateOutStartChildMP : WM_StartDataSharing OK\n");
            DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_DATASHARING);
            return;
        }

        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_CONNECTED);
        break;

    case WM_STATECODE_MP_IND:
        // 子機の受信完了。

        // cb->recvBuf で親機から受信したデータフレームの内容を受け取れますが、
        // 通常のデータ受信は WM_SetPortCallback でコールバックを設定してください。
        // また、データシェアリング・キーシェアリングを使う場合は、
        // 受信処理は内部的に行われますので、WM_SetPortCallback を使う必要もありません。

        break;

    case WM_STATECODE_MPACK_IND:
        // MPACK フレームの受信通知。デバッグ用です。
        break;

    case WM_STATECODE_MPEND_IND:
        // 子機ならここへは来ないはずです。

    default:
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "unknown indicate, state = %d\n", cb->state);
        break;
    }
}

/* ----------------------------------------------------------------------
   state : StartChildKeyShare
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInStartChildKeyShare(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_KEYSHARING)
    {
        // 既にキーシェアリングしています。
        return TRUE;
    }

    if ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_CONNECTED)
    {
        // 接続していません。
        return FALSE;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_KEYSHARING);
//    result = WM_StartKeySharing(DWCi_MOV_WH_StateOutStartChildKeyShare, &(wh->sWMKeySetBuf));
    result = WM_StartKeySharing(&(wh->sWMKeySetBuf), DWCi_MOV_WH_DS_PORT);

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutStartChildKeyShare(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
    }
}

/* ----------------------------------------------------------------------
   state : EndChildKeyShare
   ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEndChildKeyShare(void)
{
    // キーシェアリングを終了します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    if ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_KEYSHARING)
    {
        return FALSE;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
//    result = WM_EndKeySharing(DWCi_MOV_WH_StateOutEndParentKeyShare);
    result = WM_EndKeySharing(&(wh->sWMKeySetBuf));
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndChildKeyShare(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }
    if (!DWCi_MOV_WH_StateInEndChildMP())
    {
        return;
    }
}

/* ----------------------------------------------------------------------
   state : EndChildMP
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEndChildMP(void)
{
    // MP 通信を終了します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
    result = WM_EndMP(DWCi_MOV_WH_StateOutEndChildMP);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndChildMP(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        (void)DWCi_MOV_WH_Finalize();
        return;
    }

    if (!DWCi_MOV_WH_StateInEndChild())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
    }
}

/* ----------------------------------------------------------------------
  state : EndChild
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEndChild(void)
{
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    // 親機との接続を切断します。
    result = WM_Disconnect(DWCi_MOV_WH_StateOutEndChild, 0);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_Reset();
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutEndChild(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }
    // ここで、子機としての切断処理は完了し アイドリング（待機中）状態に戻ります。
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);
}

/* ----------------------------------------------------------------------
  state : Reset
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInReset(void)
{
    // この状態は、親機子機共通です。
    // システムを初期状態に戻します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
    result = WM_Reset(DWCi_MOV_WH_StateOutReset);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutReset(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }
    // Reset は次の状態を開始せず、アイドリング（待機中）状態にします。
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);
}

/* ----------------------------------------------------------------------
   disconnect
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInDisconnectChildren(u16 bitmap)
{
    // この状態では、引数で指定した子機との接続を切断します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    result = WM_DisconnectChildren(DWCi_MOV_WH_StateOutDisconnectChildren, bitmap);

    if (result == WM_ERRCODE_NO_CHILD)
    {
        return FALSE;
    }

    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    {
        OSIntrMode enabled = OS_DisableInterrupts();
        (wh->sConnectBitmap) &= ~bitmap;
        (void)OS_RestoreInterrupts(enabled);
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutDisconnectChildren(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }
}

/* ----------------------------------------------------------------------
   power off
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInPowerOff(void)
{
    // 無線ハードウェアへの電力供給を終了します。
    // この状態は、親機子機共通です。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    result = WM_PowerOff(DWCi_MOV_WH_StateOutPowerOff);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutPowerOff(void *arg)
{
    // 電源切断後状態です。
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }

    if (!DWCi_MOV_WH_StateInDisable())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
    }
}

/* ----------------------------------------------------------------------
   disable
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInDisable(void)
{
    // 無線ハードウェアの使用終了を通知します。
    // この状態は、親機子機共通です。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    result = WM_Disable(DWCi_MOV_WH_StateOutDisable);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutDisable(void *arg)
{
    // 全て終了しました。
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
    }
}

/* ----------------------------------------------------------------------
  state : SetMPData
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInSetMPData(void *data, u16 datasize, DWCi_MOV_WHSendCallbackFunc callback)
{
    // この状態は、親機子機共通です。
    // データをセットし、送信します。
    WMErrCode result;
    // DWCi_MOV_WH_TRACE_STATE;

    DC_FlushRange((wh->sSendBuffer), (u32)(wh->sSendBufferSize));
    result = WM_SetMPDataToPortEx(DWCi_MOV_WH_StateOutSetMPData,
                                  (void *)callback,
                                  data, datasize, 0xffff, DWCi_MOV_WH_DATA_PORT, DWCi_MOV_WH_DATA_PRIO);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StateInSetMPData failed - %s\n", DWCi_MOV_WH_GetWMErrCodeName(result));
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutSetMPData(void *arg)
{
    WMPortSendCallback *cb = (WMPortSendCallback *)arg;
    // DWCi_MOV_WH_TRACE_STATE;

    // この callback が呼ばれるまでは、SetMPDataToPort で
    // 設定した送信データのメモリ領域を上書きしてはいけません。

    // 0～7番 port を使った場合は、送信に失敗した場合に
    // WM_ERRCODE_SEND_FAILED が返ります。
    // また、送信キューが一杯だった場合には
    // WM_ERRCODE_SEND_QUEUE_FULL が返ります。

    if (cb->errcode != WM_ERRCODE_SUCCESS && cb->errcode != WM_ERRCODE_SEND_FAILED)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        return;
    }

    if (cb->arg != NULL)
    {
        DWCi_MOV_WHSendCallbackFunc callback = (DWCi_MOV_WHSendCallbackFunc) cb->arg;
        // 必要に応じて、DWCi_MOV_WHSendCallbackFunc 型を変更し、
        // cb->aid や cb->data などを受け取るようにしてください。
        (*callback) ((cb->errcode == WM_ERRCODE_SUCCESS));
    }
}

static void DWCi_MOV_WH_PortReceiveCallback(void *arg)
{
    WMPortRecvCallback *cb = (WMPortRecvCallback *)arg;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
    }
    else if ((wh->sReceiverFunc) != NULL)
    {
        if (cb->state == WM_STATECODE_PORT_RECV)
        {
            // データを受信したので、コールバックを呼びます。
            (*(wh->sReceiverFunc)) (cb->aid, cb->data, cb->length);
        }
        else if (cb->state == WM_STATECODE_DISCONNECTED)
        {
            // 切断された旨を NULL 送信で通知します。
            (*(wh->sReceiverFunc)) (cb->aid, NULL, 0);
        }
        else if (cb->state == WM_STATECODE_CONNECTED)
        {
            // 接続された場合は何もしません。
            // cb->aid に接続してきた相手の aid が、
            // cb->macAddress に相手の MAC アドレスが、
            // 設定されています。
        }
    }
}


/* ----------------------------------------------------------------------
  state : End
  ---------------------------------------------------------------------- */

/* ----------------------------------------------------------------------
  state : WM_End
  ---------------------------------------------------------------------- */
static void DWCi_MOV_WH_StateOutEnd(void *arg)
{
    WMCallback *cb = (WMCallback *)arg;
    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_STOP);
}


/* ======================================================================
   Public Interfaces
   ====================================================================== */


/**************************************************************************
 * 以下は、WH の各種設定値を変更する関数です。
 **************************************************************************/

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetGgid

  Description:  ゲームグループIDを設定します。
                親機の接続前に呼び出します。

  Arguments:    ggid    設定するゲームグループID.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetGgid(u32 ggid)
{
    (wh->sParentParam).ggid = ggid;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetUserGameInfo

  Description:  ユーザ定義の親機情報を設定します。
                親機の接続前に呼び出します。

  Arguments:    userGameInfo  ユーザ定義の親機情報へのポインタ
                length        ユーザ定義の親機情報のサイズ

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetUserGameInfo( u16* userGameInfo, u16 length )
{
    SDK_ASSERT( length <= WM_SIZE_USER_GAMEINFO );
    SDK_ASSERT( (userGameInfo != NULL) || (length > 0) );
    SDK_ASSERT( (wh->sSysState) == DWCi_MOV_WH_SYSSTATE_IDLE );
    
    // beacon にユーザ定義のデータを載せる場合はここに指定します。
    // 子機の親機選択画面で親機の Nickname を表示させたい場合などは
    // ここに情報をセットして親機から子機に伝えることになります。
    (wh->sParentParam).userGameInfo = userGameInfo;
    (wh->sParentParam).userGameInfoLength = length;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetDebugOutput

  Description:  デバッグ文字列出力用の関数を設定します。

  Arguments:    func    設定するデバッグ文字列出力用の関数.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetDebugOutput(void (*func) (unsigned long x, const char *, ...))
{
    OSIntrMode enabled = OS_DisableInterrupts();
    wh_trace = func;
    (void)OS_RestoreInterrupts(enabled);
}


/**************************************************************************
 * 以下は、WM ライブラリの状態を取得するラッパー関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
  Name:        DWCi_MOV_WH_GetLinkLevel
  Description: 電波の受信強度を取得します。
  Arguments:   none.
  Returns:     WMLinkLevel の数値を返します。
  ---------------------------------------------------------------------- */
int DWCi_MOV_WH_GetLinkLevel(void)
{
    return (int)WM_GetLinkLevel();
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetAllowedChannel
   Description: 接続に使用出来るチャンネルのビットパターンを取得します。
   Arguments:   none.
   Returns:     channel pattern
   ---------------------------------------------------------------------- */
u16 DWCi_MOV_WH_GetAllowedChannel(void)
{
    return WM_GetAllowedChannel();
}


/**************************************************************************
 * 以下は、WH の状態を取得する関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetBitmap
   Description: 接続状態を示すビットパターンを取得します。
   Arguments:   none.
   Returns:     bitmap pattern
   ---------------------------------------------------------------------- */
u16 DWCi_MOV_WH_GetBitmap(void)
{
    return (wh->sConnectBitmap);
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetSystemState
   Description: WH の内部状態を取得します。
   Arguments:   none.
   Returns:     内部状態（DWCi_MOV_WH_SYSSTATE_XXXX）。
   ---------------------------------------------------------------------- */
int DWCi_MOV_WH_GetSystemState(void)
{
    return (wh->sSysState);
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetConnectMode
   Description: 接続情報を取得します。
   Arguments:   none.
   Returns:     接続情報（DWCi_MOV_WH_CONNECTMODE_XX_XXXX）。
   ---------------------------------------------------------------------- */
int DWCi_MOV_WH_GetConnectMode(void)
{
    return (wh->sConnectMode);
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetLastError
   Description: 最も最近に起きたエラーのコードを取得します。
   Arguments:   none.
   Returns:     エラーコード。
   ---------------------------------------------------------------------- */
int DWCi_MOV_WH_GetLastError(void)
{
    return (wh->sErrCode);
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_PrintBssDesc

  Description:  WMBssDesc 構造体のメンバをデバッグ出力する。

  Arguments:    info    デバッグ出力したいBssDescへのポインタ.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_PrintBssDesc(WMBssDesc *info)
{
#pragma unused( info )
    u16 i;

    DWC_Printf(DWC_REPORTFLAG_UTIL, "length = %04x\n", info->length);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "rssi   = %04x\n", info->rssi);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "bssid = %02x%02x%02x%02x%02x%02x\n", info->bssid[0], info->bssid[1], info->bssid[2],
               info->bssid[3], info->bssid[4], info->bssid[5]);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "ssidLength = %04x\n", info->ssidLength);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "ssid = ");
    for (i = 0; i < 32; i++)
    {
        DWC_Printf(DWC_REPORTFLAG_UTIL, "%02x", info->ssid[i]);
    }
    DWC_Printf(DWC_REPORTFLAG_UTIL, "\n");
    DWC_Printf(DWC_REPORTFLAG_UTIL, "capaInfo        = %04x\n", info->capaInfo);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "rateSet.basic   = %04x\n", info->rateSet.basic);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "rateSet.support = %04x\n", info->rateSet.support);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "beaconPeriod    = %04x\n", info->beaconPeriod);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "dtimPeriod      = %04x\n", info->dtimPeriod);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "channel         = %04x\n", info->channel);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "cfpPeriod       = %04x\n", info->cfpPeriod);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "cfpMaxDuration  = %04x\n", info->cfpMaxDuration);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfoLength  = %04x\n", info->gameInfoLength);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.version = %04x\n", info->gameInfo.version);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.ggid   = %08x\n", info->gameInfo.ggid);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.tgid   = %04x\n", info->gameInfo.tgid);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.userGameInfoLength = %02x\n", info->gameInfo.userGameInfoLength);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.gameNameCount_attribute = %02x\n", info->gameInfo.gameNameCount_attribute);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.parentMaxSize   = %04x\n", info->gameInfo.parentMaxSize);
    DWC_Printf(DWC_REPORTFLAG_UTIL, "gameInfo.childMaxSize    = %04x\n", info->gameInfo.childMaxSize);
}


/**************************************************************************
 * 以下は、チャンネルに関する処理を行う関数です。
 **************************************************************************/

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_StartMeasureChannel

  Description:  チャンネル電波使用率の調査を開始

  Arguments:    None.

  Returns:     シーケンス開始に成功すれば真。
 *---------------------------------------------------------------------------*/
BOOL DWCi_MOV_WH_StartMeasureChannel(void)
{
#define MAX_RATIO 100                  // チャンネル使用率は0～100の範囲
    u16 result;
    u8  macAddr[6];

    OS_GetMacAddress(macAddr);
    DWCi_MOV_RAND_INIT(OS_GetVBlankCount() + *(u16 *)&macAddr[0] + *(u16 *)&macAddr[2] + *(u16 *)&macAddr[4]);   // 乱数初期化
    DWCi_MOV_RAND();

    (wh->sChannel) = 0;
    (wh->sChannelBusyRatio) = MAX_RATIO + 1;

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    result = DWCi_MOV_WH_StateInMeasureChannel(1);

    if (result == DWCi_MOV_WH_ERRCODE_NOMORE_CHANNEL)
    {
        // 使用できるチャンネルが1つもない
        // そもそも電波が使えない特殊な状況に
        // あるということなので、ここではエラーで返しています
        // （本来はここで何か表示する必要があります）。
        DWCi_MOV_WH_REPORT_FAILURE(DWCi_MOV_WH_ERRCODE_NOMORE_CHANNEL);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }

    if (result != WM_ERRCODE_OPERATING)
    {
        // エラー終了
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return FALSE;
    }
    return TRUE;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_StateInMeasureChannel

  Arguments:    channel     検索を開始するチャンネル番号

  Returns:      WM_ERRCODE_SUCCESS        - 検索中
                WM_ERRCODE_NOMORE_CHANNEL - もう検索するチャンネルがない
                WM_ERRCODE_API_ERR        - WM_MeasureChannelのAPI呼び出し失敗
 *---------------------------------------------------------------------------*/
static u16 DWCi_MOV_WH_StateInMeasureChannel(u16 channel)
{
    u16 allowedChannel;
    u16 result;

    allowedChannel = WM_GetAllowedChannel();

    if (allowedChannel == 0x8000)
    {
        // 0x8000 が返ってきた場合は、無線が初期化されていないなど
        // 無線ライブラリの状態異常を表しているのでエラーにします。
        DWCi_MOV_WH_REPORT_FAILURE(WM_ERRCODE_ILLEGAL_STATE);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return WM_ERRCODE_ILLEGAL_STATE;
    }
    if (allowedChannel == 0)
    {
        // 0が返ってきた場合、そもそも電波が使えない特殊な状況に
        // あるということなので、使用できるチャンネルがない事を返します。
        DWCi_MOV_WH_REPORT_FAILURE(DWCi_MOV_WH_ERRCODE_NO_RADIO);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return DWCi_MOV_WH_ERRCODE_NOMORE_CHANNEL;
    }

    while (((1 << (channel - 1)) & allowedChannel) == 0)
    {
        channel++;
        if (channel > 16)
        {
            /* 許可されたチャンネルをすべて調べ終わった場合 */
            return DWCi_MOV_WH_ERRCODE_NOMORE_CHANNEL;
        }
    }

    result = WHi_MeasureChannel(DWCi_MOV_WH_StateOutMeasureChannel, channel);
    if (result != WM_ERRCODE_OPERATING)
    {
        return result;
    }
    return result;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_StateOutMeasureChannel

  Arguments:    arg     検索を結果を通知するWMMeasureChannelCallback構造体

  Returns:      None.
 *---------------------------------------------------------------------------*/
static void DWCi_MOV_WH_StateOutMeasureChannel(void *arg)
{
    u16 result;
    u16 channel;
    WMMeasureChannelCallback *cb = (WMMeasureChannelCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        // 何か不都合があった場合。
        // MeasureChannel で失敗するようならどのみち電波を使えない、と
        // 考えられるので、エラー状態にします。
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "channel %d bratio = %x\n", cb->channel, cb->ccaBusyRatio);

    channel = cb->channel;

    /* より使用率の低いチャンネルを取得 (初期値 101% なので先頭は必ず選択) */
    if ((wh->sChannelBusyRatio) > cb->ccaBusyRatio)
    {
        (wh->sChannelBusyRatio) = cb->ccaBusyRatio;
        (wh->sChannelBitmap) = (u16)(1 << (channel - 1));
    }
    else if ((wh->sChannelBusyRatio) == cb->ccaBusyRatio)
    {
        (wh->sChannelBitmap) |= 1 << (channel - 1);
    }

    result = DWCi_MOV_WH_StateInMeasureChannel(++channel);

    if (result == DWCi_MOV_WH_ERRCODE_NOMORE_CHANNEL)
    {
        // チャンネル検索終了
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_MEASURECHANNEL);
        return;
    }

    if (result != WM_ERRCODE_OPERATING)
    {
        // エラー終了
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        return;
    }
}

/* ----------------------------------------------------------------------
  電波使用率のチェック
  ---------------------------------------------------------------------- */
static WMErrCode WHi_MeasureChannel(WMCallbackFunc func, u16 channel)
{
#define DWCi_MOV_WH_MEASURE_TIME         30     // 1フレームに一回通信している電波を拾えるだけの間隔(ms)
#define DWCi_MOV_WH_MEASURE_CS_OR_ED     3      // キャリアセンスとED値の論理和
#define DWCi_MOV_WH_MEASURE_ED_THRESHOLD 17     // 実験データによる経験的に有効と思われるお勧めED閾値

    /*
     * 電波使用率取得パラメータとして、
     * 実験による経験的に有効と思われる値を入れています。
     */
    return WM_MeasureChannel(func,     /* コールバック設定 */
                             DWCi_MOV_WH_MEASURE_CS_OR_ED,       /* CS or ED */
                             DWCi_MOV_WH_MEASURE_ED_THRESHOLD,   /* 第2引数がキャリアセンスのみの場合は無効 */
                             channel,  /* 今回の検索チャンネル */
                             DWCi_MOV_WH_MEASURE_TIME);  /*１チャンネルあたりの調査時間[ms] */
}


/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_GetMeasureChannel

  Description:  利用可能な中から一番使用率の低いチャンネルを返します。
                DWCi_MOV_WH_MeasureChannelの動作が完了しDWCi_MOV_WH_SYSSTATE_MEASURECHANNEL状態
                になっている必要があります。
                この関数がコールされると一番使用率の低いチャンネルを返し
                DWCi_MOV_WH_SYSSTATE_IDLE状態に遷移します。
                
  Arguments:    None.

  Returns:      もっとも使用率の低い利用可能なチャンネル番号.
 *---------------------------------------------------------------------------*/
u16 DWCi_MOV_WH_GetMeasureChannel(void)
{
    DWCi_MOV_WH_ASSERT((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_MEASURECHANNEL);

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);
    (wh->sChannel) = (u16)SelectChannel((wh->sChannelBitmap));
    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "decided channel = %d\n", (wh->sChannel));
    return (wh->sChannel);
}


/*---------------------------------------------------------------------------*
  Name:         SelectChannel

  Description:  最も電波使用率の低かったチャンネルを取得します。
                最も電波使用率の低いチャンネルが複数あった場合には、
                乱数を使用する。
                
  Arguments:    チャンネルビットマップ.

  Returns:      もっとも使用率の低い利用可能なチャンネル番号.
 *---------------------------------------------------------------------------*/
static s16 SelectChannel(u16 bitmap)
{
    s16 i;
    s16 channel = 0;
    u16 num = 0;
    u16 select;

    for (i = 0; i < 16; i++)
    {
        if (bitmap & (1 << i))
        {
            channel = (s16)(i + 1);
            num++;
        }
    }

    if (num <= 1)
    {
        return channel;
    }

    // 同じ電波使用率のチャンネルが複数存在した場合
    select = (u16)(((DWCi_MOV_RAND() & 0xFF) * num) / 0x100);

    channel = 1;

    for (i = 0; i < 16; i++)
    {
        if (bitmap & 1)
        {
            if (select == 0)
            {
                return (s16)(i + 1);
            }
            select--;
        }
        bitmap >>= 1;
    }

    return 0;
}


/**************************************************************************
 * 以下は、無線を初期化して通信可能状態まで遷移する関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_Initialize
   Description: 初期化作業を行い、初期化シーケンスを開始します。
   Arguments:   None.
   Returns:     シーケンス開始に成功すれば真。
   ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_Initialize(void)
{
    (wh->sRecvBufferSize) = 0;
    (wh->sSendBufferSize) = 0;

    (wh->sReceiverFunc) = NULL;
    (wh->sMyAid) = 0;
    (wh->sConnectBitmap) = DWCi_MOV_WH_BITMAP_EMPTY;
    (wh->sErrCode) = WM_ERRCODE_SUCCESS;

    (wh->sParentParam).userGameInfo = NULL;
    (wh->sParentParam).userGameInfoLength = 0;

    // 接続子機のユーザ判定関数をNULL (multiboot)
    (wh->sJudgeAcceptFunc) = NULL;

    // 初期化シーケンス開始。
    if (!DWCi_MOV_WH_StateInInitialize())
    {
        return FALSE;
    }

    return TRUE;
}

/* ----------------------------------------------------------------------
   Indicate handler
   ---------------------------------------------------------------------- */
static void DWCi_MOV_WH_IndicateHandler(void *arg)
{
    WMindCallback *cb = (WMindCallback *)arg;

    if (cb->errcode == WM_ERRCODE_FIFO_ERROR)
    {
        // 復旧不能なエラーが発生した場合です。
        // プレイヤーにその旨を通知する画面などを表示し、
        // プログラムを停止させて下さい。
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        OS_Panic("Wireless FATAL error occured.\n");
    }
}

/* ----------------------------------------------------------------------
   state : Initialize
   ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInInitialize(void)
{
    // 初期化シーケンスを開始します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

#ifndef DWCi_MOV_WH_USE_DETAILED_INITIALIZE
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
    result = WM_Initialize(&(wh->sWmBuffer), DWCi_MOV_WH_StateOutInitialize, DWCi_MOV_WH_DMA_NO);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return FALSE;
    }

#else
    // WM_Init は同期関数です。
    result = WM_Init(&(wh->sWmBuffer), DWCi_MOV_WH_DMA_NO);
    if (result != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    if (!DWCi_MOV_WH_StateInEnable())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return FALSE;
    }
#endif

    return TRUE;
}


#ifndef DWCi_MOV_WH_USE_DETAILED_INITIALIZE

static void DWCi_MOV_WH_StateOutInitialize(void *arg)
{
    // 電源投入後状態です。
    WMErrCode result;
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }
    // 不定期に発生する通知を受け取るコールバック関数を設定します。
    result = WM_SetIndCallback(DWCi_MOV_WH_IndicateHandler);
    if (result != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }

    // システム状態をアイドリング（待機中）に変更。
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);

    // 次の状態をセットしないので、ここでシーケンスはいったん終了です。
    // この状態で DWCi_MOV_WH_Connect が呼ばれると接続作業に移行します。
}

#else

/* ----------------------------------------------------------------------
   enable
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInEnable(void)
{
    // ハードウェアを使用可能にします（使用許可を得ます）。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    result = WM_Enable(DWCi_MOV_WH_StateOutEnable);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return FALSE;
    }
    return TRUE;
}

static void DWCi_MOV_WH_StateOutEnable(void *arg)
{
    // ハードウェアの使用が許可されたら、電源投入状態へ移行します。
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }

    if (!DWCi_MOV_WH_StateInPowerOn())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }
}

/* ----------------------------------------------------------------------
   power on
  ---------------------------------------------------------------------- */
static BOOL DWCi_MOV_WH_StateInPowerOn(void)
{
    // 無線ハードウェアが使用可能になったので、電力供給を開始します。
    WMErrCode result;
    DWCi_MOV_WH_TRACE_STATE;

    result = WM_PowerOn(DWCi_MOV_WH_StateOutPowerOn);
    if (result != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return FALSE;
    }

    return TRUE;
}

static void DWCi_MOV_WH_StateOutPowerOn(void *arg)
{
    // 電源投入後状態です。
    WMErrCode result;
    WMCallback *cb = (WMCallback *)arg;
    DWCi_MOV_WH_TRACE_STATE;

    if (cb->errcode != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(cb->errcode);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }

    // 不定期に発生する通知を受け取るコールバック関数を設定します。
    result = WM_SetIndCallback(DWCi_MOV_WH_IndicateHandler);
    if (result != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
        return;
    }

    // システム状態をアイドリング（待機中）に変更。
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_IDLE);

    // 次の状態をセットしないので、ここでシーケンスはいったん終了です。
    // この状態で DWCi_MOV_WH_Connect が呼ばれると接続作業に移行します。
}

#endif // #ifdef DWCi_MOV_WH_USE_DETAILED_INITIALIZE


/* ----------------------------------------------------------------------
  Name:        DWCi_MOV_WH_ParentConnect
  Description: 接続シーケンスを開始します。
  Arguments:   mode    - DWCi_MOV_WH_CONNECTMODE_MP_PARENT ならば親機としてMP開始。
                         DWCi_MOV_WH_CONNECTMODE_DS_PARENT ならば親機としてDataSharing開始。
                         DWCi_MOV_WH_CONNECTMODE_KS_PARENT ならば親機としてKeySharing開始。
               tgid    - 親機通信tgid
               channel - 親機通信channel
  Returns:     接続シーケンス開始に成功すれば真。
  ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_ParentConnect(int mode, u16 tgid, u16 channel)
{
    // 待機状態になければ接続シーケンスを開始出来ません。
    DWCi_MOV_WH_ASSERT((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_IDLE);
    
    // WM_StartMP() 用の送受信バッファサイズ計算
    // 事前に静的にバッファを確保したい場合は WM_SIZE_MP_* 関数マクロを、
    // 動的に確保して構わない場合は、親子接続後で WM_StartMP() を呼び出す直前に
    // WM_GetReceiveBufferSize() API を用います。
    // 同様に事前に静的にバッファを確保したい場合は WM_SIZE_MP_* 関数マクロを、
    // 動的に確保して構わない場合は、親子接続後で WM_StartMP() を呼び出す直前に
    // WM_GetSendBufferSize() API を用います。
    (wh->sRecvBufferSize) = DWCi_MOV_WH_PARENT_RECV_BUFFER_SIZE;
    (wh->sSendBufferSize) = DWCi_MOV_WH_PARENT_SEND_BUFFER_SIZE;
    
    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "recv buffer size = %d\n", (wh->sRecvBufferSize));
    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "send buffer size = %d\n", (wh->sSendBufferSize));
    
    (wh->sConnectMode) = mode;
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
    
    (wh->sParentParam).tgid = tgid;
    (wh->sParentParam).channel = channel;
    (wh->sParentParam).beaconPeriod = WM_GetDispersionBeaconPeriod();
    (wh->sParentParam).parentMaxSize = DWCi_MOV_WH_PARENT_MAX_SIZE;
    (wh->sParentParam).childMaxSize = DWCi_MOV_WH_CHILD_MAX_SIZE;
    (wh->sParentParam).maxEntry = DWCi_MOV_WH_CHILD_MAX;
    (wh->sParentParam).CS_Flag = 0;
    (wh->sParentParam).multiBootFlag = 0;
    (wh->sParentParam).entryFlag = 1;
    (wh->sParentParam).KS_Flag = (u16)((mode == DWCi_MOV_WH_CONNECTMODE_KS_PARENT) ? 1 : 0);

    switch (mode)
    {
    case DWCi_MOV_WH_CONNECTMODE_MP_PARENT:
    case DWCi_MOV_WH_CONNECTMODE_KS_PARENT:
    case DWCi_MOV_WH_CONNECTMODE_DS_PARENT:
        // 親機モードで接続開始。
        return DWCi_MOV_WH_StateInSetParentParam();
    default:
        break;
    }

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "unknown connect mode %d\n", mode);
    return FALSE;
}


/* ----------------------------------------------------------------------
  Name:        DWCi_MOV_WH_ChildConnect
  Description: 接続シーケンスを開始します。
  Arguments:   mode -    DWCi_MOV_WH_CONNECTMODE_MP_CHILD ならば子機としてMP開始。
                         DWCi_MOV_WH_CONNECTMODE_DS_CHILD ならば子機としてDataSharing開始。
                         DWCi_MOV_WH_CONNECTMODE_KS_CHILD ならば子機としてKeySharing開始。
               bssDesc - 接続する親機のbssDesc
                
  Returns:     接続シーケンス開始に成功すれば真。
  ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_ChildConnect(int mode, WMBssDesc *bssDesc)
{
    // 待機状態になければ接続シーケンスを開始出来ません。
    DWCi_MOV_WH_ASSERT((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_IDLE);

    // WM_StartMP() 用の送受信バッファサイズ計算
    // 事前に静的にバッファを確保したい場合は WM_SIZE_MP_* 関数マクロを、
    // 動的に確保して構わない場合は、親子接続後で WM_StartMP() を呼び出す直前に
    // WM_GetReceiveBufferSize() API を用います。
    // 同様に事前に静的にバッファを確保したい場合は WM_SIZE_MP_* 関数マクロを、
    // 動的に確保して構わない場合は、親子接続後で WM_StartMP() を呼び出す直前に
    // WM_GetSendBufferSize() API を用います。
    (wh->sRecvBufferSize) = DWCi_MOV_WH_CHILD_RECV_BUFFER_SIZE;
    (wh->sSendBufferSize) = DWCi_MOV_WH_CHILD_SEND_BUFFER_SIZE;

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "recv buffer size = %d\n", (wh->sRecvBufferSize));
    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "send buffer size = %d\n", (wh->sSendBufferSize));

    (wh->sConnectMode) = mode;
    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    switch (mode)
    {
    case DWCi_MOV_WH_CONNECTMODE_MP_CHILD:
    case DWCi_MOV_WH_CONNECTMODE_KS_CHILD:
    case DWCi_MOV_WH_CONNECTMODE_DS_CHILD:
        // 子機モードで接続開始。
        // 保存されていた親機のBssDescを使用してスキャン無しで接続する。
        MI_CpuCopy8(bssDesc, &(wh->sBssDesc), sizeof((wh->sBssDesc)));
        DC_FlushRange(&(wh->sBssDesc), sizeof((wh->sBssDesc)));
        if ((wh->sChildWEPKeyGenerator) != NULL)
        {
            // WEP Key Generator が設定されていれば、WEP Key の設定へ
            return DWCi_MOV_WH_StateInSetChildWEPKey();
        }
        else
        {
            return DWCi_MOV_WH_StateInStartChild();
        }
    default:
        break;
    }

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "unknown connect mode %d\n", mode);
    return FALSE;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetJudgeAcceptFunc

  Description:  子機の接続受け入れを判定するための関数をセットします。

  Arguments:    子機の接続判定関数を設定.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetJudgeAcceptFunc(DWCi_MOV_WHJudgeAcceptFunc func)
{
    (wh->sJudgeAcceptFunc) = func;
}


/**************************************************************************
 * 以下は、DWCi_MOV_WH_DATA_PORT ポートを使用する直接的な MP 通信の関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_SetReceiver
   Description: DWCi_MOV_WH_DATA_PORT ポートにデータ受信コールバックを設定します。
   Arguments:   proc - データ受信コールバック
   Returns:     none.
   ---------------------------------------------------------------------- */
void DWCi_MOV_WH_SetReceiver(DWCi_MOV_WHReceiverFunc proc)
{
    (wh->sReceiverFunc) = proc;
    if (WM_SetPortCallback(DWCi_MOV_WH_DATA_PORT, DWCi_MOV_WH_PortReceiveCallback, NULL) != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "WM not Initialized\n");
    }
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_SendData
   Description: DWCi_MOV_WH_DATA_PORT ポートにデータ送信を開始します。
               （MP通信用。データシェアリング中などに呼ぶ必要はありません）
   Arguments:   size - データサイズ
   Returns:     送信開始に成功すれば真。
   ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_SendData(void *data, u16 size, DWCi_MOV_WHSendCallbackFunc callback)
{
    return DWCi_MOV_WH_StateInSetMPData(data, size, callback);
}


/**************************************************************************
 * 以下は、データシェアリング通信を制御する関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetKeySet
   Description: 共有キーデータを読み出します。
   Arguments:   keyset - データ格納先指定
   Returns:     成功すれば真。
   ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_GetKeySet(WMKeySet *keyset)
{
    WMErrCode result;

    if ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_KEYSHARING)
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_GetKeySet failed (invalid system state)\n");
        return FALSE;
    }

    if (((wh->sConnectMode) != DWCi_MOV_WH_CONNECTMODE_KS_CHILD) && ((wh->sConnectMode) != DWCi_MOV_WH_CONNECTMODE_KS_PARENT))
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_GetKeySet failed (invalid connect mode)\n");
        return FALSE;
    }

//    result = WM_GetKeySet(keyset);
    result = WM_GetKeySet(&(wh->sWMKeySetBuf), keyset);
    if (result != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_GetSharedDataAdr
  Description: 指定の aid を持つマシンから得たデータのアドレスを
                共有データのアドレスから計算し取得します。
   Arguments:   aid - マシンの指定
   Returns:     失敗時は NULL 。
   ---------------------------------------------------------------------- */
u16 *DWCi_MOV_WH_GetSharedDataAdr(u16 aid)
{
    return WM_GetSharedDataAddress(&(wh->sDSInfo), &(wh->sDataSet), aid);
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_StepDS
   Description: データシェアリングの同期を1つ進めます。
                毎フレーム通信するなら、この関数も毎フレーム呼ぶ必要が
                あります。
   Arguments:   data - 送信するデータ
   Returns:     成功すれば真。
   ---------------------------------------------------------------------- */
BOOL DWCi_MOV_WH_StepDS(void *data)
{
    WMErrCode result;

    result = WM_StepDataSharing(&(wh->sDSInfo), (u16 *)data, &(wh->sDataSet));

    if (result == WM_ERRCODE_NO_CHILD)
    {
        // 親機なのに子機がいない（これをエラーとするかは自由）
	DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StepDataSharing - Warning No Child\n");
//       return TRUE;
       return FALSE;
    }

    if (result == WM_ERRCODE_NO_DATASET)
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_StepDataSharing - Warning No DataSet\n");
        DWCi_MOV_WH_SetError(result);
        return FALSE;
    }

    if (result != WM_ERRCODE_SUCCESS)
    {
        DWCi_MOV_WH_REPORT_FAILURE(result);
        return FALSE;
    }

    return TRUE;
}


/**************************************************************************
 * 以下は、通信を終了して初期化状態まで遷移させる関数です。
 **************************************************************************/

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_Reset
   Description: リセットシーケンスを開始します。
                この関数を呼ぶと、今の状態に構わずリセットします。
        エラーからの強制復帰用です。
   Arguments:   none.
   Returns:     処理開始に成功すれば真。
   ---------------------------------------------------------------------- */
void DWCi_MOV_WH_Reset(void)
{
    if (!DWCi_MOV_WH_StateInReset())
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_FATAL);
    }
}

/* ----------------------------------------------------------------------
   Name:        DWCi_MOV_WH_Finalize
   Description: 後処理・終了シーケンスを開始します。
                この関数を呼ぶと、今の状態を見て適切な終了シーケンスを
                実行します。
                通常の終了処理には（DWCi_MOV_WH_Resetではなく）この関数を使用します。
   Arguments:   None.
   Returns:     None.
   ---------------------------------------------------------------------- */
void DWCi_MOV_WH_Finalize(void)
{
    if ((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_IDLE)
    {
        DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "already DWCi_MOV_WH_SYSSTATE_IDLE\n");
        return;
    }

    DWCi_MOV_WH_TRACE(DWC_REPORTFLAG_UTIL, "DWCi_MOV_WH_Finalize, state = %d\n", (wh->sSysState));


    if (((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_KEYSHARING)
        && ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_DATASHARING) && ((wh->sSysState) != DWCi_MOV_WH_SYSSTATE_CONNECTED))
    {
        // 接続していない・エラー状態などの場合はリセットしておく。
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
        DWCi_MOV_WH_Reset();
        return;
    }

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);

    switch ((wh->sConnectMode))
    {
    case DWCi_MOV_WH_CONNECTMODE_KS_CHILD:
        if (!DWCi_MOV_WH_StateInEndChildKeyShare())
        {
            DWCi_MOV_WH_Reset();
        }
        break;

    case DWCi_MOV_WH_CONNECTMODE_DS_CHILD:
    case DWCi_MOV_WH_CONNECTMODE_MP_CHILD:
        if (!DWCi_MOV_WH_StateInEndChildMP())
        {
            DWCi_MOV_WH_Reset();
        }
        break;

    case DWCi_MOV_WH_CONNECTMODE_KS_PARENT:
        if (!DWCi_MOV_WH_StateInEndParentKeyShare())
        {
            DWCi_MOV_WH_Reset();
        }
        break;

    case DWCi_MOV_WH_CONNECTMODE_DS_PARENT:
    case DWCi_MOV_WH_CONNECTMODE_MP_PARENT:
        if (!DWCi_MOV_WH_StateInEndParentMP())
        {
            DWCi_MOV_WH_Reset();
        }
    }
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_End

  Description:  無線通信を終了する。

  Arguments:    None.

  Returns:      成功すれば真。
 *---------------------------------------------------------------------------*/
BOOL DWCi_MOV_WH_End(void)
{
    DWCi_MOV_WH_ASSERT((wh->sSysState) == DWCi_MOV_WH_SYSSTATE_IDLE);

    DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_BUSY);
    if (WM_End(DWCi_MOV_WH_StateOutEnd) != WM_ERRCODE_OPERATING)
    {
        DWCi_MOV_WH_ChangeSysState(DWCi_MOV_WH_SYSSTATE_ERROR);

        return FALSE;
    }
    return TRUE;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_GetCurrentAid

  Description:  現在の自分のAIDを取得します。
                子機は接続・切断時に変化する可能性があります。

  Arguments:    None.

  Returns:      AIDの値
 *---------------------------------------------------------------------------*/
u16 DWCi_MOV_WH_GetCurrentAid(void)
{
    return (wh->sMyAid);
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetParentWEPKeyGenerator

  Description:  WEP Key を生成する関数を設定します。
                この関数を呼び出すと、接続時の認証に WEP が使われます。
                ゲームアプリケーションごとのアルゴリズムで
                接続前に親子で同一の値を設定します。
                この関数は親機用です。

  Arguments:    func    WEP Key を生成する関数へのポインタ
                        NULL を指定すると WEP Key を使用しない

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetParentWEPKeyGenerator(DWCi_MOV_WHParentWEPKeyGeneratorFunc func)
{
    (wh->sParentWEPKeyGenerator) = func;
}

/*---------------------------------------------------------------------------*
  Name:         DWCi_MOV_WH_SetChildWEPKeyGenerator

  Description:  WEP Key を生成する関数を設定します。
                この関数を呼び出すと、接続時の認証に WEP が使われます。
                ゲームアプリケーションごとのアルゴリズムで
                接続前に親子で同一の値を設定します。
                この関数は子機用です。

  Arguments:    func    WEP Key を生成する関数へのポインタ
                        NULL を指定すると WEP Key を使用しない

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWCi_MOV_WH_SetChildWEPKeyGenerator(DWCi_MOV_WHChildWEPKeyGeneratorFunc func)
{
    (wh->sChildWEPKeyGenerator) = func;
}
