/*---------------------------------------------------------------------------*
  Project:  NitroWiFi - aosslink
  File:     aosslink.h

  Copyright 2003-2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: aosslink.h,v $
  Revision 1.5  2005/09/14 14:14:02  tsukada
  更新

  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef AOSSLINK_H_
#define AOSSLINK_H_

#ifdef  __cplusplus
extern "C" {
#endif

#include        <nitro/types.h>
#include        "aosstype.h"

#define AOSS_STATUS 1
#define AOSS_DYNAMICBSSLIST 1

#include        "wlla.h"





/*---------------------------------------------------------------------------*
	型定義
 *---------------------------------------------------------------------------*/
typedef void (*AOSSCallback) (AOSS_STAT);
typedef void *(*AOSSAlloc)( u32 size );
typedef void (*AOSSFree)( void* ptr );


/*---------------------------------------------------------------------------*
	関数定義
 *---------------------------------------------------------------------------*/
int AOSSi_InitLocal(AOSSAlloc alloc,AOSSFree free);
int AOSSi_EndLocal(void);

#ifdef AOSS_STATUS
void AOSS_SetCallback(AOSSCallback callback);
#endif

extern AOSSAlloc AOSSi_Alloc;
extern AOSSFree AOSSi_Free;

#ifdef  __cplusplus
}       /* extern "C" */
#endif

#endif  /* AOSSLINK_H_ */

/*---------------------------------------------------------------------------*
  End of file
 *---------------------------------------------------------------------------*/
