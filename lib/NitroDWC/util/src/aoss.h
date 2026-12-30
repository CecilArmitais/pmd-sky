/*                                                      */
/********************************************************/
/*                                                      */
/*                A.O.S.S                               */
/*                aoss.h                                */
/*                Copyright 2004 Buffalo Inc            */
/*                Version 1.03                          */
/*                                                      */
/********************************************************/
/*                                                      */

#ifndef _AOSS_H
#define _AOSS_H

#include "aosstype.h"

#ifdef __cplusplus
extern "C"
{

#endif    /* __cplusplus */


#define BIT_WEP_40        (1<<0)                    /* WEP40  : 0000000000000001b */
#define BIT_WEP_104       (1<<1)                    /* WEP104 : 0000000000000010b */
#define BIT_TKIP          (1<<2)                    /* TKIP   : 0000000000000100b */
#define BIT_AES           (1<<3)                    /* AES    : 0000000000001000b */
#ifdef AOSS_IEEE80211A
#define BIT_A_WEP_40      (1<<(0+8))                /* WEP40  : 0000000100000000b */
#define BIT_A_WEP_104     (1<<(1+8))                /* WEP104 : 0000001000000000b */
#define BIT_A_TKIP        (1<<(2+8))                /* TKIP   : 0000010000000000b */
#define BIT_A_AES         (1<<(3+8))                /* AES    : 0000100000000000b */
#endif

#define ST_ASCII        0x50                        /* 製品名　英数字 */
#define ST_EUC          0x51                        /* 製品名　EUC　*/

#define PRODUCT_NAME_MAX    256                     /* 製品情報は最大256文字 */


/* return error code AOSS_Init()でAOSS_INFO.aossResultに設定されるコード */
typedef enum {
    AOSS_SUCCESS = 0,			/* No error                     */
    AOSS_NO_AP,					/* fail to found any AOSS AP    */
    AOSS_MULTI_AP,				/* found many AOSS AP           */
    AOSS_NO_PACKET_INIT,		/* fail to initalize packet     */
    AOSS_NO_PACKET_SEQ,			/* fail to get sequrity packet  */
    AOSS_NOT_RESTART,			/* fail to final RESTART packet */
    AOSS_INVALID_CHAR,			/* found invalid character in SSID/Enc key */
    AOSS_MULTI_STA,				/* found multiple STA */
    AOSS_PROHIBIT_KEY,			/* AP prohibits key provide */
    AOSS_OTHER_ERROR = 0x0f		/* other error                  */
} AOSS_RET_ERROR_TYPE;


/*                                                    */
/*-------<<<        製 品 情 報        >>>------------*/
/*                                                    */
typedef struct product_info {
    UCHAR dataType;                         /* 文字データ種別 */
    UINT16 dataLen;                         /* 文字データ長 */
    UCHAR productName[PRODUCT_NAME_MAX];    /* 文字列　（NULL終端) */
} PRODUCT_INFO;

/*                                                        */
/*-----<<<        セキュリティ出力情報    >>>-------------*/
/*                                                        */
typedef struct aoss_secure_info {
    UCHAR WEP40Key1[6];					/* WEP40(64bit) Key1 16進数+NULL  */
    UCHAR WEP40Key2[6];					/* WEP40(64bit) Key2 16進数+NULL  */
    UCHAR WEP40Key3[6];					/* WEP40(64bit) Key3 16進数+NULL  */
    UCHAR WEP40Key4[6];					/* WEP40(64bit) Key4 16進数+NULL  */
    UCHAR WEP40_SSID[33];				/* WEP40(64bit)時のSSID 半角英数+NULL */
    UCHAR WEP104Key1[14];				/* WEP104(128bit) Key1 16進数+NULL */
    UCHAR WEP104Key2[14];				/* WEP104(128bit) Key2 16進数+NULL */
    UCHAR WEP104Key3[14];				/* WEP104(128bit) Key3 16進数+NULL */
    UCHAR WEP104Key4[14];				/* WEP104(128bit) Key4 16進数+NULL */
    UCHAR WEP104_SSID[33];				/* WEP104(128bit)時のSSID 半角英数+NULL */
    UCHAR WPA_PSK_TKIP[64];				/* TKIP SPK 半角英数+NULL */
    UCHAR WPA_PSK_TKIP_SSID[33];		/* TKIP時のSSID 半角英数+NULL */
    UCHAR WPA_PSK_AES[64];				/* AES SPK 半角英数+NULL */
    UCHAR WPA_PSK_AES_SSID[33];			/* AES時のSSID 半角英数+NULL */
#ifdef AOSS_IEEE80211A
    UCHAR A_WEP40Key1[6];				/* WEP40(64bit) Key1 16進数+NULL  */
    UCHAR A_WEP40Key2[6];				/* WEP40(64bit) Key2 16進数+NULL  */
    UCHAR A_WEP40Key3[6];				/* WEP40(64bit) Key3 16進数+NULL  */
    UCHAR A_WEP40Key4[6];				/* WEP40(64bit) Key4 16進数+NULL  */
    UCHAR A_WEP40_SSID[33];				/* WEP40(64bit)時のSSID 半角英数+NULL */
    UCHAR A_WEP104Key1[14];				/* WEP104(128bit) Key1 16進数+NULL */
    UCHAR A_WEP104Key2[14];				/* WEP104(128bit) Key2 16進数+NULL */
    UCHAR A_WEP104Key3[14];				/* WEP104(128bit) Key3 16進数+NULL */
    UCHAR A_WEP104Key4[14];				/* WEP104(128bit) Key4 16進数+NULL */
    UCHAR A_WEP104_SSID[33];			/* WEP104(128bit)時のSSID 半角英数+NULL */
    UCHAR A_WPA_PSK_TKIP[64];			/* TKIP SPK 半角英数+NULL */
    UCHAR A_WPA_PSK_TKIP_SSID[33];		/* TKIP時のSSID 半角英数+NULL */	
    UCHAR A_WPA_PSK_AES[64];			/* AES SPK 半角英数+NULL */
    UCHAR A_WPA_PSK_AES_SSID[33];		/* AES時のSSID 半角英数+NULL */
#endif
} AOSS_SECURE_INFO;

/*                                                          */
/*-----<<<        A O S S 構造体            >>>-------------*/
/*                                                          */
/* デフォルト値                                             */
/* -1: retryCount_Scan --- 10回                             */
/* -1: retryCount_Comu --- 10回                             */
/* -1: retryInterval_Scan --- 100mS                         */
/* -1: retryInterval_Comu --- 100mS                         */
/* -1: selectInterval ------- 2000mS                        */
/*                                                          */
typedef struct aoss_info {
    UINT16 supportSecurity;              /* Support security */
    PRODUCT_INFO productInfo;            /* productName */
    INT16 retryCount_Scan;               /* スキャンリトライ数 */
    INT16 retryInterval_Scan;            /* スキャンリトライ間隔時間 mS */
    INT16 retryCount_Comu;               /* 通信リトライ数 */
    INT16 retryInterval_Comu;            /* 通信リトライ間隔時間 mS */
    INT16 selectInterval;                /* パケット送信後　受信待機時間 mS */
    INT8 macAddress[6];                  /* STA側　MACアドレス */
    UCHAR aossResult;                    /* AOSS結果  正常: 0x00 */
										 /*　　　　　 異常：0x01から0x08、0x0F　*/
    AOSS_SECURE_INFO secureInfo;         /* セキュリティ情報 */
} AOSS_INFO;

/* forwading prototype */
INT AOSSi_Init (AOSS_INFO *);
UINT32 AOSSi_version (VOID);

#ifdef __cplusplus
}

#endif    /* __cplusplus */

#endif    /* !_AOSS_H */
