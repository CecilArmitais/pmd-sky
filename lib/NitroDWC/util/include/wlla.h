/*                                                      */
/********************************************************/
/*                                                      */
/*                A.O.S.S                               */
/*                wlla.h                                */
/*                Copyright 2004 Buffalo Inc            */
/*                Ver1.03 1.0.7.2                       */
/*                                                      */
/*                2005/05/18　tomimura                  */
/*                関数名変更                            */
/*                                                      */
/********************************************************/
/*                                                      */

#ifndef _WLLA_H
#define _WLLA_H

#ifdef __cplusplus
extern "C"
{

#endif    /* __cplusplus */

/* Return Code */
#define WLLA_OK            0
#define WLLA_ERROR        (-1)

/* リンクステータス */
#define WLLA_LINKSTAT_NOLINK    0
#define WLLA_LINKSTAT_LINKED    1

/* 802.11認証アルゴリズム */
#define WLLA_AUTH_OPEN_SYSTEM    0
#define WLLA_AUTH_SHARED_KEY    1

/* Rates (1=500kbps) */
#define WLLA_RATE_1M            0x02    /*   2 */
#define WLLA_RATE_2M            0x04    /*   4 */
#define WLLA_RATE_5M5           0x0B    /*  11 */
#define WLLA_RATE_6M            0x0C    /*  12 */
#define WLLA_RATE_9M            0x12    /*  18 */
#define WLLA_RATE_11M           0x16    /*  22 */
#define WLLA_RATE_12M           0x18    /*  24 */
#define WLLA_RATE_18M           0x24    /*  36 */
#define WLLA_RATE_22M           0x2C    /*  44 */
#define WLLA_RATE_24M           0x30    /*  48 */
#define WLLA_RATE_33M           0x42    /*  66 */
#define WLLA_RATE_36M           0x48    /*  72 */
#define WLLA_RATE_48M           0x60    /*  96 */
#define WLLA_RATE_54M           0x6C    /* 108 */
#define WLLA_RATE_FLAG          0x80    /* Rate Flag */

/* Capability Information */
#define WLLA_DOT11_CAP_ESS        ( 1 << 0 )
#define WLLA_DOT11_CAP_IBSS       ( 1 << 1 )

/* Data Size */
#define WLLA_MAX_SSID_LEN        32
#define WLLA_MAX_WEPKEY_LEN      13
#define WLLA_MAX_RATES_NUM       14
#define WLLA_MAX_BSSID_LEN        6
#define WLLA_MAX_BSS_NUM         64

/*----- SSID -----*/
typedef struct wlla_ssid {
    UINT32 Len;                       /* SSID Length */
    UCHAR Ssid[WLLA_MAX_SSID_LEN];    /* SSID */
} WLLA_SSID;

/*----- WEP Key -----*/
typedef struct wlla_key {
    UINT32 Len;                        /* Key Length */
    UCHAR Key[WLLA_MAX_WEPKEY_LEN];    /* Key Data */
} WLLA_KEY;

/*----- Rateset -----*/
typedef struct wlla_rateset {
    UINT32 Num;                         /* Rate Number */
    UINT8 Rates[WLLA_MAX_RATES_NUM];    /* Rate(MSB=Basic bit, 1=500kbps) */
} WLLA_RATESET;

/*----- BSS information -----*/
typedef struct wlla_bss_info {
    WLLA_SSID Ssid;                     /* SSID */
    UINT32 Channel;                     /* Channel ( Not Required ) */
    UINT32 Noise;                       /* Noise Level ( Not Required ) */
    UINT32 Signal;                      /* Signal Level ( Not Required ) */
    UINT8 Bssid[WLLA_MAX_BSSID_LEN];    /* BSSID */
    WLLA_RATESET SupportRates;          /* サポートレート   */
    UINT32 BeaconPeriod;                /* Beacon Period ( Not Required )  */
    UINT32 Capability;                  /* Capability information ( Required ) */
										/* インフラモード、Ad-hocモードの区別に使用 */
} WLLA_BSS_INFO;

/*----- BSS List -----*/
typedef struct wlla_bss_list {
    UINT32 Num;                                 /* BSS Number */
#ifdef AOSS_DYNAMICBSSLIST
    WLLA_BSS_INFO BssInfo[1];                   /* BSS Information */
#else
    WLLA_BSS_INFO BssInfo[WLLA_MAX_BSS_NUM];    /* BSS Information */
#endif
} WLLA_BSS_LIST;

/*----- Connect Parameter -----*/
typedef struct wlla_connect_param {
    WLLA_SSID Ssid;                      /* SSID */
    UINT32 AuthAlgo;                     /* 802.11 認証 (0:Open 1:Shared) */
    WLLA_KEY Key;                        /* WEP Key */
} WLLA_CONNECT_PARAM;

/*----- Link Status -----*/
typedef struct wlla_link_stat {
    UINT32 LinkStat;					/* リンクステータス (0:未接続 1:接続)   */
    WLLA_BSS_INFO BssInfo;				/* BSS Information */
} WLLA_LINK_STAT;

/*----- Aoss Status -----*/
#ifdef AOSS_STATUS
typedef enum {
    AOSS_STAT_SEARCH = 0,				/* AP検索中 */
    AOSS_STAT_CONNECT,					/* AP接続中 */
    AOSS_STAT_APINFO,					/* AP情報交換中 */
    AOSS_STAT_SECINFO,					/* セキュリティ情報交換中 */
    AOSS_STAT_SEARCH2,					/* AP検索中 */
    AOSS_STAT_RESTART					/* AP再起動中 */
} AOSS_STAT;
#endif

/*----- User Define Functions -----*/
#ifdef AOSS_DYNAMICBSSLIST
INT AOSSi_WLANGetBSSList (WLLA_BSS_LIST ** bssList);
#else
INT AOSSi_WLANGetBSSList (WLLA_BSS_LIST * bssList);
#endif
INT AOSSi_WLANConnect (WLLA_CONNECT_PARAM * conParam, WLLA_LINK_STAT * linkStat);
VOID AOSSi_Sleep(UINT32 time);
INT AOSSi_SetIPAddr (UINT32 ip, UINT32 sm, UINT32 gw);
#ifdef AOSS_STATUS
INT AOSSi_Status(AOSS_STAT stat);
#endif

#ifdef __cplusplus
}

#endif    /* __cplusplus */

#endif    /* !_WLLA_H */

