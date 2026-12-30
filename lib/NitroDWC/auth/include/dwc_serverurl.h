/*---------------------------------------------------------------------------*
  Project:  NitroDWC - auth - dwc_serverurl
  File:     dwc_serverurl.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_serverurl.h,v $
  Revision 1.9  2005/09/14 13:30:07  nakata
  Changed default NAS url from https://nas.test.nintendowifi.net/ac to
  https://nas.nintendowifi.net/ac
  Changed default connection check site url from http://www.nintendo.co.jp/
  to http://conntest.nintendowifi.net/
  Replaced OS_DisableIrq function in DWC_Auth with OS_DisableInterrupt.
  Replaced OS_RestoreIrq function in DWC_Auth with OS_RestoreInterrupt.

  Revision 1.8  2005/09/07 10:35:23  nakata
  Changed default NAS url from "nas.dev.nintendowifi.net" to "nas.test.nintendowifi.net".

  Revision 1.7  2005/08/25 07:26:55  nakata
  Restored NAS URL from nas.test.nintendowifi.net to nas.dev.nintendowifi.net.
  Modified AuthClient_NitroWifi to test Auth procedure infinitely.

  Revision 1.6  2005/08/25 00:01:31  nakata
  Now this library use nas.test.nintendowifi.net as NAS's URL.

  Revision 1.5  2005/08/22 11:48:01  nakata
  Add runtime custom nas setting function to DWC_Auth.

  Revision 1.4  2005/08/20 06:59:54  sasakit
  ヘッダインクルードガードの書式を統一した。
  bm/dwc_init.h -> bm/dwc_bm_init.hに変更
  ヘッダにCopyrightをつけた。
  構造体の名前空間をできるだけルールにちかづけた。
  util_wifiidtool.hとdwc_backup.hの関係を若干修正。


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_SERVERURL_H_
#define DWC_SERVERURL_H_

#define DWC_NETCHECK_BL_URL		"http://conntest.nintendowifi.net/"
#define DWC_AUTH_NAS_URL		"https://nas.nintendowifi.net/ac"


#endif // DWC_DWC_SERVERURL_H_
