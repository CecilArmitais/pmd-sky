/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - makelist
  File:     makelist.h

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
#ifndef DWC_MAKELIST_H_
#define DWC_MAKELIST_H_
/*---------------------------------------------------------------------------*
 *	Project		: Wi-Fi Connection
 *	Description	:検索リスト作成関数群用ヘッダファイル
 *	File		: makelist.h
 *	Version		: 0.0
 *	Auther		: Uemura
 *---------------------------------------------------------------------------*/

/*---------------------------------------------------------------------------*
 *	関数定義
 *---------------------------------------------------------------------------*/
u8   DWCi_AC_MakeSearchList( int type );
u8   DWCi_AC_CheckFreespot ( WMBssDesc *bssdesc );


#endif // DWC_MAKELIST_H_
