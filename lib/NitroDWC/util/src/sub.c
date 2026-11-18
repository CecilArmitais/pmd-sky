/*****************************************************************************/
/*                                                                           */
/*  サブルーチン                                                             */
/*      sub.c                                                                */
/*          ver. 1.2                                                         */
/*                                                                           */
/*****************************************************************************/
/*----------------------------------------------------------------------------/
	[2] 2005.09.15 19:44
	LED 点滅操作関数を追加

	[1] 2005.09.13 18:22
	終了時にディスプレイオンするよう変更

	[0] 2005.08.30 10:54
	初版
/*---------------------------------------------------------------------------*/

//=============================================================================
// インクルード
//=============================================================================
#include  <nitro.h>
#include  <stdbool.h>
#include  "sub.h"

//=============================================================================
// 構造体
//=============================================================================
// VRAM バンク
typedef struct  tagVRAMBANK {
	GXVRamBG             mBg;          // メイン 2D エンジン BG
	GXVRamOBJ            mObj;         // メイン 2D エンジン OBJ
	GXVRamBGExtPltt      mBgPltt;      // メイン 2D エンジン BG 拡張パレット
	GXVRamOBJExtPltt     mObjPltt;     // メイン 2D エンジン OBJ 拡張パレット
	GXVRamTex            tex;          // テクスチャイメージスロット
	GXVRamTexPltt        texPltt;      // テクスチャパレットスロット
	GXVRamClearImage     clear;        // クリアイメージ
	GXVRamSubBG          sBg;          // サブ 2D エンジン BG
	GXVRamSubOBJ         sObj;         // サブ 2D エンジン OBJ
	GXVRamSubBGExtPltt   sBgPltt;      // サブ 2D エンジン BG 拡張パレット
	GXVRamSubOBJExtPltt  sObjPltt;     // サブ 2D エンジン OBJ 拡張パレット
	GXVRamARM7           arm7;         // ARM7 メモリ空間
	GXVRamLCDC           lcdc;         // LCDC メモリ空間
}  VRAMBANK;

//=============================================================================
// メモリ
//=============================================================================
static VRAMBANK  Bank;

//=============================================================================
// プロトタイプ宣言
//=============================================================================
// VRAM クリア
static void  clearVram();

//=============================================================================
// 関数
//=============================================================================
//*****************************************************************************
// 機能 : VRAM クリア
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_ClearVram()
{
	Bank.mBg      = GX_DisableBankForBG();
	Bank.mObj     = GX_DisableBankForOBJ();
	Bank.mBgPltt  = GX_DisableBankForBGExtPltt();
	Bank.mObjPltt = GX_DisableBankForOBJExtPltt();
	Bank.tex      = GX_DisableBankForTex();
	Bank.texPltt  = GX_DisableBankForTexPltt();
	Bank.clear    = GX_DisableBankForClearImage();
	Bank.sBg      = GX_DisableBankForSubBG();
	Bank.sObj     = GX_DisableBankForSubOBJ();
	Bank.sBgPltt  = GX_DisableBankForSubBGExtPltt();
	Bank.sObjPltt = GX_DisableBankForSubOBJExtPltt();
	Bank.arm7     = GX_DisableBankForARM7();
	Bank.lcdc     = GX_DisableBankForLCDC();
	GX_SetBankForARM7(Bank.arm7);
	clearVram();
}

//*****************************************************************************
// 機能 : VRAM バンク修復
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_RepairVram()
{
	GX_DisableBankForBG();
	GX_DisableBankForOBJ();
	GX_DisableBankForSubBG();
	GX_DisableBankForSubOBJ();

	clearVram();
	GX_SetBankForBG(Bank.mBg);
	GX_SetBankForOBJ(Bank.mObj);
	GX_SetBankForBGExtPltt(Bank.mBgPltt);
	GX_SetBankForOBJExtPltt(Bank.mObjPltt);
	GX_SetBankForTex(Bank.tex);
	GX_SetBankForTexPltt(Bank.texPltt);
	GX_SetBankForClearImage(Bank.clear);
	GX_SetBankForSubBG(Bank.sBg);
	GX_SetBankForSubOBJ(Bank.sObj);
	GX_SetBankForSubBGExtPltt(Bank.sBgPltt);
	GX_SetBankForSubOBJExtPltt(Bank.sObjPltt);
	GX_SetBankForLCDC(Bank.lcdc);

	G2_BlendNone ();
	G2S_BlendNone();
	G2_SetBG0Offset (0, 0);
	G2_SetBG1Offset (0, 0);
	G2_SetBG2Offset (0, 0);
	G2_SetBG3Offset (0, 0);
	G2S_SetBG0Offset(0, 0);
	G2S_SetBG1Offset(0, 0);
	G2S_SetBG2Offset(0, 0);
	G2S_SetBG3Offset(0, 0);
	{
		OSIntrMode  old = OS_DisableInterrupts();
		PM_SetLCDPower(PM_LCD_POWER_ON);
		OS_RestoreInterrupts(old);
	}
}

//-----------------------------------------------------------------------------
// 機能 : VRAM 修復
// 引数 :
// 返値 :
//-----------------------------------------------------------------------------
static void  clearVram()
{
	GX_SetBankForLCDC(GX_VRAM_LCDC_A | GX_VRAM_LCDC_B | GX_VRAM_LCDC_E
		            | GX_VRAM_LCDC_F | GX_VRAM_LCDC_G | GX_VRAM_LCDC_H
					| GX_VRAM_LCDC_I);
	MI_CpuClearFast((void*)0x06800000, 0x040000);
	MI_CpuClearFast((void*)0x06880000, 0x024000);
	GX_DisableBankForLCDC();

	MI_CpuFillFast ((void*)HW_OAM, 0x200, HW_OAM_SIZE);
	MI_CpuClearFast((void*)HW_PLTT, HW_PLTT_SIZE);
	MI_CpuFillFast ((void*)HW_DB_OAM, 0x200, HW_DB_OAM_SIZE);
	MI_CpuClearFast((void*)HW_DB_PLTT, HW_DB_PLTT_SIZE);
}

//*****************************************************************************
// 機能 : ワイヤレス通信用 LED 点滅設定
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SetLedWireless()
{
	PMLEDPattern  pat;

	if (PM_GetLEDPattern(&pat) != PM_RESULT_SUCCESS)  return;
	if (pat == PM_LED_PATTERN_WIRELESS)  return;
	PM_SetLEDPattern(PM_LED_PATTERN_WIRELESS);
}

//*****************************************************************************
// 機能 : 通常時 LED 点滅設定
// 引数 :
// 返値 :
//*****************************************************************************
void  DWCi_SetLedNormal()
{
	PM_SetLEDPattern(PM_LED_PATTERN_ON);
}
