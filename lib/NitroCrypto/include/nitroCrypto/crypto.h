/*---------------------------------------------------------------------------*
  Project:  NitroCrypto - include
  File:     crypto.h

  Copyright 2005.2006 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: crypto.h,v $
  Revision 1.3  02/24/2006 01:21:20  okubata_ryoma
  Newly built NitroCrypto, Changed from Crypt to Crypto

  Revision 1.2  12/27/2005 12:44:04  seiki_masashi
  added RC4 function

  Revision 1.1  12/21/2005 13:55:44  seiki_masashi
  added crypt.h

  $NoKeywords: $
 *---------------------------------------------------------------------------*/

#ifndef NITRO_CRYPTO_H_
#define NITRO_CRYPTO_H_

#ifdef __cplusplus
extern "C" {
#endif

#include <nitroCrypto/crypto/util.h>
#include <nitroCrypto/crypto/sign.h>
#include <nitroCrypto/crypto/rc4.h>

#ifdef __cplusplus
}
#endif

#endif //_NITRO_CRYPTO_H_
