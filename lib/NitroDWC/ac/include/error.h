/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - error
  File:     error.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  Revision 1.4  2005/08/20 06:59:53  sasakit
  ヘッダインクルードガードの書式を統一した。
  bm/dwc_init.h -> bm/dwc_bm_init.hに変更
  ヘッダにCopyrightをつけた。
  構造体の名前空間をできるだけルールにちかづけた。
  util_wifiidtool.hとdwc_backup.hの関係を若干修正。


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_ERROR_H_
#define DWC_ERROR_H_
/*---------------------------------------------------------------------------*
 *	Project		: Wi-Fi Connection
 *	Description	: エラー関連関数群用ヘッダファイル
 *	File		: error.h
 *	Version		: 0.0
 *	Auther		: Uemura
 *---------------------------------------------------------------------------*/

/*---------------------------------------------------------------------------*
 *	関数定義
 *---------------------------------------------------------------------------*/
u8  DWCi_AC_Error    ( void );
int DWCi_AC_GetResult( void );


#endif // DWC_ERROR_H_
