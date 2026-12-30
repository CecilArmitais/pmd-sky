/*---------------------------------------------------------------------------*
  Project:  NitroCrypto - include
  File:     crypto/sign.h

  Copyright 2003-2006 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: sign.h,v $
  Revision 1.2  02/24/2006 01:21:27  okubata_ryoma
  Newly built NitroCrypto, Changed from Crypt to Crypto

  Revision 1.1  12/19/2005 22:08:53  seiki_masashi
  created the new CRYPT library for NitroWiFi, adding electronic signature verification functionality

  $NoKeywords: $
 *---------------------------------------------------------------------------*/

#ifndef NITRO_CRYPTO_SIGN_H_
#define NITRO_CRYPTO_SIGN_H_

#ifdef __cplusplus
extern "C" {
#endif

/*---------------------------------------------------------------------------*
  Name:         CRYPTO_VerifySignatureWithHash

  Description:  verifies the electronic signature from the hash value

  Arguments:    hash_ptr - pointer to the hash value
                sign_ptr - pointer to the electronic signature
                mod_ptr - pointer to the public key
  Returns:      TRUE if verified
                FALSE if unable to verify
 *---------------------------------------------------------------------------*/
int CRYPTO_VerifySignatureWithHash(
    const void* hash_ptr,
    const void* sign_ptr,
    const void* mod_ptr
);

/*---------------------------------------------------------------------------*
  Name:         CRYPTO_VerifySignature

  Description:  verifies the electronic signature from the data

  Arguments:    data_ptr - pointer to the data
                data_len - the size of the data
                sign_ptr - pointer to the electronic signature
                mod_ptr - pointer to the public key

  Returns:      TRUE if verified
                FALSE if unable to verify
 *---------------------------------------------------------------------------*/
int CRYPTO_VerifySignature(
    const void* data_ptr,
    int   data_len,
    const void* sign_ptr,
    const void* mod_ptr
);


#ifdef __cplusplus
}
#endif

#endif //_NITRO_CRYPTO_SIGN_H_
