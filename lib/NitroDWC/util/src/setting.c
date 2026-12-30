/*****************************************************************************/
/*                                                                           */
/*  設定                                                                     */
/*      setting.c                                                            */
/*          ver. 1.5                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[5] 2005.09.16 14:58
	セカンダリDNSだけ設定されている場合のバグを修正

	[4] 2005.09.15 20:12
	消去時のバイト数を変更

	[3] 2005.09.12 22:17
	デバッグ出力を変更

	[2] 2005.09.09 09:51
	一時保存領域をセットするときの不具合を修正

	[1] 2005.09.07 14:28
	strlen を変更

	[0] 2005.08.15 17:33
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  "project.h"
#include  "atermset.h"
#include  "aoss.h"

//=============================================================================
// 定数
//=============================================================================
// フラッシュへの書き込み再試行回数
#define  WRITE_RETRY_TIMES    4

//=============================================================================
// 定義
//=============================================================================
// 設定無し
static const u8  SETTING_NONE[4] = { 0x00, 0x00, 0x00, 0x00 };

//=============================================================================
// 構造体
//=============================================================================
// メモリ
typedef struct  tagMEMSET {
	DWCMemMap         map;     // メモリマップ
	SETTINGINFO       temp;    // 一時保存用接続情報
	MATHCRC16Table    tbl;     // CRC 計算テーブル
}  MEMSET;

//=============================================================================
// 変数
//=============================================================================
static MEMSET*  MemSet;     // メモリ

//=============================================================================
// 外部関数
//=============================================================================
extern BOOL DWCi_AUTH_GetNewWiFiInfo( DWCWiFiInfo* wifiinfo);

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// 内蔵バックアップメモリに書き込み
static void  write(int page);
// アスキーコードから16進数に変換
static int  ascii2hex(char ascii);

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : 設定初期化
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SETTIGNlInit()
{
	// メモリ確保
	MemSet = DWCi_HEAPlAllocEx(sizeof(MEMSET), 32);

	// CRC 初期化
	MATH_CRC16InitTable(&MemSet->tbl);

	// フラッシュメモリからデータ読み込み
	DWCi_BACKUPlRead(&MemSet->map);
}

//*****************************************************************************
// 機能 : 設定終了
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SETTIGNlEnd()
{
	// メモリ解放
	DWCi_HEAPlFree(MemSet);
}

//*****************************************************************************
// 機能 : 設定取得
// 引数 :
// 返値 :
//*****************************************************************************
const SETTINGINFO*  DWCi_SETTIGNlGet()
{
	return  &MemSet->temp;
}

//*****************************************************************************
// 機能 : IP アドレス自動取得設定
// 引数 : yes  - true : する / false : しない
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetIpAuto(bool yes)
{
	MemSet->temp.ipAuto = yes;
}

//*****************************************************************************
// 機能 : DNS 自動取得設定
// 引数 : yes  - true : する / false : しない
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetDnsAuto(bool yes)
{
	MemSet->temp.dnsAuto = yes;
}

//*****************************************************************************
// 機能 : SSID 設定
// 引数 : ssid  - SSID
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetSsid(const char* ssid)
{
	MI_CpuCopy8(ssid, MemSet->temp.ap.ssid[0], 0x20);
	MemSet->temp.ap.setType = DWC_SETTYPE_MANUAL;
}

//*****************************************************************************
// 機能 : WEP キー設定
// 引数 : wep  - WEP キー
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetWep(const char* wep)
{
	u8*  adr;
	int  i;
	int  len;

	MI_CpuClear8(MemSet->temp.ap.wep[0], 0x10);
	switch (len = DWCi_STRlNLen(wep, 32)) {
		// 16進数表記
		case   0 :
		case  10 :
		case  26 :
		case  32 :
			MemSet->temp.ap.wepNotation = WEP_NOTATION_HEX;
			adr = MemSet->temp.ap.wep[0];
			for (i = 0; i < len; i += 2, ++ adr) {
				*adr = (u8)(( ascii2hex(wep[i    ]) << 4)
							+ ascii2hex(wep[i + 1]));
			}
			break;
		// ASCII コード表記
		//case   5 :
		//case  13 :
		//case  16 :
		default  :
			MemSet->temp.ap.wepNotation = WEP_NOTATION_ASCII;
			MI_CpuCopy8(wep, MemSet->temp.ap.wep[0], 0x10);
	}

	switch (len) {
		case   0 :
			MemSet->temp.ap.wepMode = DWC_WEP_MODE_NONE;
			break;
		case   5 :
		case  10 :
			MemSet->temp.ap.wepMode = DWC_WEP_MODE_40;
			break;
		case  13 :
		case  26 :
			MemSet->temp.ap.wepMode = DWC_WEP_MODE_104;
			break;
		//case  16 :
		//case  32 :
		default  :
			MemSet->temp.ap.wepMode = DWC_WEP_MODE_128;
	}
}

//*****************************************************************************
// 機能 : IP アドレス設定
// 引数 : ip  - IP アドレス (アスキーコード)
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetIp(const char* ip)
{
	DWCi_SETTINGlConvAddress(ip, MemSet->temp.ap.ip);
}

//*****************************************************************************
// 機能 : サブネットマスク設定
// 引数 : netmask  - サブネットマスク (アスキーコード)
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetNetMask(const char* netmask)
{
	DWCi_SETTINGlConvAddress(netmask, MemSet->temp.netmask);
}

//*****************************************************************************
// 機能 : デフォルトゲートウェイ設定
// 引数 : gateway  - デフォルトゲートウェイ (アスキーコード)
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetGateway(const char* gateway)
{
	DWCi_SETTINGlConvAddress(gateway, MemSet->temp.ap.gateway);
}

//*****************************************************************************
// 機能 : プライマリ DNS 設定
// 引数 : dns  - プライマリ DNS (アスキーコード)
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetDnsP(const char* dns)
{
	DWCi_SETTINGlConvAddress(dns, MemSet->temp.ap.dns[0]);
}

//*****************************************************************************
// 機能 : セカンダリ DNS 設定
// 引数 : dns  - セカンダリ DNS (アスキーコード)
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetDnsS(const char* dns)
{
	DWCi_SETTINGlConvAddress(dns, MemSet->temp.ap.dns[1]);
}

//*****************************************************************************
// 機能 : SSID 取得
// 引数 : buf  - 格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlGetSsid(char* buf)
{
	MI_CpuCopy8(MemSet->temp.ap.ssid[0], buf, 0x20);
}

//*****************************************************************************
// 機能 : IP アドレス取得
// 引数 : buf  - 格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlGetIp(char* buf)
{
	u8*  p = MemSet->temp.ap.ip;

	OS_SPrintf(buf, "%3d%3d%3d%3d", p[0], p[1], p[2], p[3]);
}

//*****************************************************************************
// 機能 : サブネットマスク取得
// 引数 : buf  - 格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlGetNetMask(char* buf)
{
	u8*  p = MemSet->temp.netmask;

	OS_SPrintf(buf, "%3d%3d%3d%3d", p[0], p[1], p[2], p[3]);
}

//*****************************************************************************
// 機能 : デフォルトゲートウェイ取得
// 引数 : buf  - 格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlGetGateway(char* buf)
{
	u8*  p = MemSet->temp.ap.gateway;

	OS_SPrintf(buf, "%3d%3d%3d%3d", p[0], p[1], p[2], p[3]);
}

//*****************************************************************************
// 機能 : プライマリ DNS 取得
// 引数 : buf  - 格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlGetDnsP(char* buf)
{
	u8*  p = MemSet->temp.ap.dns[0];

	OS_SPrintf(buf, "%3d%3d%3d%3d", p[0], p[1], p[2], p[3]);
}

//*****************************************************************************
// 機能 : セカンダリ DNS 取得
// 引数 : buf  - 格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlGetDnsS(char* buf)
{
	u8*  p = MemSet->temp.ap.dns[1];

	OS_SPrintf(buf, "%3d%3d%3d%3d", p[0], p[1], p[2], p[3]);
}

//*****************************************************************************
// 機能 : 設定方法を取得
// 引数 : idx  - 設定先インデックス
// 返値 : int  - 設定方法
//*****************************************************************************
int  DWCi_SETTINGlGetSetType(int idx)
{
	return  MemSet->map.page[idx].ap.setType;
}

//*****************************************************************************
// 機能 : 一時保存用接続情報を設定
// 引数 : idx  - 設定先インデックス
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetSetting(int idx)
{
	DWCApInfo*  info = &MemSet->map.page[idx].ap;
	u32         mask = 0xFFFFFFFF;

	MemSet->temp.ap  = *info;
	MemSet->temp.idx = (u8)idx;
	if (memcmp(info->ip    , SETTING_NONE, 4))  MemSet->temp.ipAuto  = false;
	else                                        MemSet->temp.ipAuto  = true;
	if (   memcmp(info->dns[0], SETTING_NONE, 4)
		|| memcmp(info->dns[1], SETTING_NONE, 4))
	{
		MemSet->temp.dnsAuto = false;
	}
	else {
		MemSet->temp.dnsAuto = true;
	}
	DWCi_BACKUPlConvMaskAddr(info->netmask, MemSet->temp.netmask);
}

//*****************************************************************************
// 機能 : 設定
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSet()
{
	SETTINGINFO*  temp = &MemSet->temp;
	DWCApInfo*    info = &MemSet->map.page[temp->idx].ap;

	*info = temp->ap;
	if (temp->ipAuto) {
		MI_CpuClear8(info->ip     , 0x04);
		MI_CpuClear8(info->gateway, 0x04);
		info->netmask = 0;
	}
	else {
		MI_CpuCopy8(temp->ap.ip     , info->ip     , 0x04);
		MI_CpuCopy8(temp->ap.gateway, info->gateway, 0x04);
		info->netmask = DWCi_BACKUPlConvMaskCidr(temp->netmask);
	}
	if (temp->dnsAuto)  MI_CpuClear8(info->dns, 0x08);
	else                MI_CpuCopy8 (temp->ap.dns, info->dns, 0x08);

	// 内蔵バックアップメモリに書き込み
	write(temp->idx);
}

//*****************************************************************************
// 機能 : らくらく無線スタートから情報をセット
// 引数 : prm  - ATERMApConfigParam へのポインタ
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetRaku(const void* param)
{
	const ATERMApConfigParam*  prm  = param;
	SETTINGINFO*               info = &MemSet->temp;
	int                        i;
	u32                        n;

	MI_CpuClear8(&info->ap, (sizeof(DWCApInfo) - 1));

	MI_CpuCopy8(prm->ssid, info->ap.ssid[0], 0x20);
	switch (prm->auth_mode) {
		case  ATERM_AUTH_MODE_WEP_40BIT :
			info->ap.wepMode = DWC_WEP_MODE_40;
			n =  5;
			break;
		case  ATERM_AUTH_MODE_WEP_104BIT :
			info->ap.wepMode = DWC_WEP_MODE_104;
			n = 13;
			break;
		case  ATERM_AUTH_MODE_WEP_128BIT :
			info->ap.wepMode = DWC_WEP_MODE_128;
			n = 16;
			break;
		default :
			info->ap.wepMode = DWC_WEP_MODE_NONE;
			n = 0;
			break;
	}
	info->ap.wepNotation = WEP_NOTATION_HEX;

	for (i = 0; i < 4; ++ i) {
		MI_CpuCopy8(prm->wepkey[i], info->ap.wep[i], n);
	}

	info->ap.setType = DWC_SETTYPE_RAKURAKU;
	MI_CpuClear8(info->netmask, 4);
	info->ipAuto  = true;
	info->dnsAuto = true;

	DWCi_SETTINGlSet();
}

//*****************************************************************************
// 機能 : AOSS から情報をセット
// 引数 : param  - AOSS_SECURE_INFO へのポインタ
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlSetAoss(const void* param)
{
	const AOSS_SECURE_INFO*  prm  = (AOSS_SECURE_INFO*)param;
	SETTINGINFO*             info = &MemSet->temp;

	MI_CpuClear8(info, (sizeof(DWCApInfo) - 1));

	MI_CpuCopy8(prm->WEP40Key1  , info->ap.wep2[0], 0x05);
	MI_CpuCopy8(prm->WEP40Key2  , info->ap.wep2[1], 0x05);
	MI_CpuCopy8(prm->WEP40Key3  , info->ap.wep2[2], 0x05);
	MI_CpuCopy8(prm->WEP40Key4  , info->ap.wep2[3], 0x05);
	MI_CpuCopy8(prm->WEP40_SSID , info->ap.ssid[1], 0x20);
	MI_CpuCopy8(prm->WEP104Key1 , info->ap.wep [0], 0x0D);
	MI_CpuCopy8(prm->WEP104Key2 , info->ap.wep [1], 0x0D);
	MI_CpuCopy8(prm->WEP104Key3 , info->ap.wep [2], 0x0D);
	MI_CpuCopy8(prm->WEP104Key4 , info->ap.wep [3], 0x0D);
	MI_CpuCopy8(prm->WEP104_SSID, info->ap.ssid[0], 0x20);

	info->ap.wepMode     = DWC_WEP_MODE_104;
	info->ap.wepNotation = WEP_NOTATION_HEX;
	info->ap.setType     = DWC_SETTYPE_AOSS;
	MI_CpuClear8(info->netmask, 4);
	info->ipAuto  = true;
	info->dnsAuto = true;

	DWCi_SETTINGlSet();
}

//*****************************************************************************
// 機能 : 内蔵バックアップメモリを取得
// 引数 :
// 返値 : DWCMemMap*  - 内蔵バックアップメモリ情報
//*****************************************************************************
const DWCMemMap*  DWCi_SETTINGlGetMemMap()
{
	return  &MemSet->map;
}

//*****************************************************************************
// 機能 : 内蔵バックアップメモリページ消去
// 引数 : page  - 消去するページ
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlErasePage(int page)
{
	DWCApInfo*  ap = &MemSet->map.page[page].ap;

	MI_CpuClear8(ap, (sizeof(DWCApInfo) - 1));
	ap->setType = DWC_SETTYPE_NOT;

	// 内蔵バックアップメモリに書き込み
	write(page);
}

//*****************************************************************************
// 機能 : 内蔵バックアップメモリをすべて消去
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlEraseAll()
{
	const u8*    adr;
	DWCWiFiInfo  info;
	int          i;

	MI_CpuClear16(&MemSet->map, sizeof(DWCMemMap));
	for (i = 0; i < 3; ++ i) {
		MemSet->map.page[i].ap.setType = DWC_SETTYPE_NOT;
	}

	DWCi_AUTH_GetNewWiFiInfo(&info);
	adr = DWCi_BACKUPlConvWifiInfo(&info);
	for (i = 0; i < 2; ++ i) {
		MI_CpuCopy8(adr, MemSet->map.page[i].wifi
			      , sizeof(MemSet->map.page[i].wifi));
	}

	for (i = 0; i < 4; ++ i)  write(i);
}


//-----------------------------------------------------------------------------
// 機能 : 内蔵バックアップメモリに書き込み
// 引数 : page  - 書き込むページ
// 返値 :
//-----------------------------------------------------------------------------
static void  write(int page)
{
	void*  work;
	int    type = MemSet->map.page[page].ap.setType;
	int    i;
	u32    bit  = (u32)(1 << page);
	u16    crc;
	BOOL   w[4];
	bool   use  = false;

	MI_CpuClear8(w, sizeof(w));
	w[page] = true;

	// 使用状況の確認
	if (page <= 2) {
		if (MemSet->map.page[0].ap.state & bit)  use = true;
		if ((type == DWC_SETTYPE_NOT) && (use)) {
			MemSet->map.page[0].ap.state &= ~bit;
			MemSet->map.page[1].ap.state &= ~bit;
			w[0] = w[1] = TRUE;
		}
		else if ((type != DWC_SETTYPE_NOT) && (! use)) {
			MemSet->map.page[0].ap.state |= bit;
			MemSet->map.page[1].ap.state |= bit;
			w[0] = w[1] = TRUE;
		}
	}

	// CRC 計算
	for (i = 0; i < 4; ++ i) {
		if (! w[i])  continue;
		crc = MATH_CalcCRC16(&MemSet->tbl, &MemSet->map.page[i], 0xFE);
		MemSet->map.page[i].crc = crc;
	}

	// 内蔵バックアップメモリに書き込み
	work = DWCi_HEAPlAllocEx(0x100, 32);
	if (! DWCi_BACKUPlWritePage(&MemSet->map, w, work)) {
		DWC_Printf(DWC_REPORTFLAG_UTIL, "fail : DWCi_BACKUPlWritePage\n");
	}
	DWCi_HEAPlFree(work);
}

//*****************************************************************************
// 機能 : アドレス変換
// 引数 : adr  - アドレス (アスキーコード)
//        buf  - 変換後のアドレス格納バッファ  <<-- 返値
// 返値 :
//*****************************************************************************
void  DWCi_SETTINGlConvAddress(const char* adr, u8* buf)
{
	int   i, j;
	char  chr[4];

	MI_CpuClear8(chr, sizeof(chr));
	for (i = 0; i < 4; ++ i) {
		MI_CpuCopy8(&adr[i * 3], chr, 3);
		for (j = 0; j < 3; ++ j) {
			if (chr[j] != '\0')  break;
			chr[j] = ' ';
		}
		buf[i] = (u8)atoi(chr);
	}
}

//-----------------------------------------------------------------------------
// 機能 : アスキーコードから16進数に変換
// 引数 : ascii  - アスキーコード
// 返値 : int    - 16進数
//-----------------------------------------------------------------------------
static int  ascii2hex(char ascii)
{
	if (ascii <= '9')  return  (ascii - '0');
	if (ascii <= 'F')  return  (ascii - 'A' + 10);
	return  (ascii - 'a' + 10);
}
