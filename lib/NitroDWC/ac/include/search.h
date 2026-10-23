/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - search
  File:     search.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  Revision 1.3  2005/08/20 06:59:53  sasakit
  ヘッダインクルードガードの書式を統一した。
  bm/dwc_init.h -> bm/dwc_bm_init.hに変更
  ヘッダにCopyrightをつけた。
  構造体の名前空間をできるだけルールにちかづけた。
  util_wifiidtool.hとdwc_backup.hの関係を若干修正。


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_SEARCH_H_
#define DWC_SEARCH_H_
/*---------------------------------------------------------------------------*
 *	Project		: Wi-Fi Connection
 *	Description	: 接続先の検索関数群用ヘッダファイル
 *	File		: search.h
 *	Version		: 0.0
 *	Auther		: Uemura
 *---------------------------------------------------------------------------*/

/*---------------------------------------------------------------------------*
 *	関数定義
 *---------------------------------------------------------------------------*/
u8   DWCi_AC_SearchAP         ( void );
void DWCi_AC_SetStealthChannel( u16 channel );
s8   DWCi_AC_GetStealthChannel( u16 no );
void DWCi_AC_SearchReStart    ( u8 phase );


#endif // DWC_SEARCH_H_
