/*---------------------------------------------------------------------------*
  Project:  NitroCrypto - include
  File:     crypto/util.h

  Copyright 2003-2006 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: util.h,v $
  Revision 1.3  02/24/2006 01:21:27  okubata_ryoma
  Newly built NitroCrypto, Changed from Crypt to Crypto

  Revision 1.2  12/21/2005 14:44:05  seiki_masashi
  small fix

  Revision 1.1  12/21/2005 13:55:54  seiki_masashi
  added CRYPT_SetAllocator function

  $NoKeywords: $
 *---------------------------------------------------------------------------*/

#ifndef NITRO_CRYPTO_UTIL_H_
#define NITRO_CRYPTO_UTIL_H_

#ifdef __cplusplus
extern "C" {
#endif

/*---------------------------------------------------------------------------*
  Name:         CRYPTO_SetAllocator

  Description:  This function registers the memory management function to be used in the CRYPTO library

  Arguments:    alloc - pointer to the memory allocation function
                free  - pointer to the memory release function

  Returns:      None.
 *---------------------------------------------------------------------------*/
void CRYPTO_SetAllocator(
    void* (*alloc) (u32),
    void  (*free) (void*)
);

#ifdef __cplusplus
}
#endif

#endif //_NITRO_CRYPTO_UTIL_H_
