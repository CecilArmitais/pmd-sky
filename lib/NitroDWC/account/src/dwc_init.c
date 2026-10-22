/*---------------------------------------------------------------------------*
  Project:  NitroDWC - base - init
  File:     dwc_init.c

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_init.c,v $
  Revision 1.11  2007/02/16 08:24:00  takayama
  Added DWC_GetAuthenticatedUserId().

  Revision 1.10  2007/02/13 07:42:45  nakata
  Deleted the DWCisconsoleidreadable flag.

  Revision 1.9  2007/02/13 02:52:32  nakata
  Added a console ID readable flag for the DWC_GetConsoleId function.

  Revision 1.8  2005/12/15 05:35:16  arakit
  Deleted the debugging function that clears NVRAM, DWC_Debug_ClearConsoleWiFiInfo(), and added a debugging function that corrupts NVRAM, DWC_Debug_DWCInitError(), in order to test all of the return values from DWC_Init().
  
  

  Revision 1.7  2005/11/01 10:38:48  arakit
  Corrected spelling of enum.

  Revision 1.6  2005/10/06 09:42:37  sasakit
  Changed so that version is filled in.

  Revision 1.5  2005/09/21 06:56:02  sasakit
  Added function for deleting Wi-Fi user data of the DS system for debugging

  Revision 1.4  2005/09/02 10:14:23  sasakit
  Ceased calling NitroSDK initialization functions such as OS_Init() and clarified this change in the reference.

  Revision 1.3  2005/08/31 09:47:01  sasakit
  The return value of dwc_init has been set.

  Revision 1.2  2005/08/31 04:12:30  sasakit
  Supported move of util_wifiidtool.h

  Revision 1.1  2005/08/31 02:29:44  sasakit
  The module was split so that code used for initialization could be separated by overlay.

  Revision 1.4  2005/08/23 05:40:05  nakata
  Fixed the problem that is related to BM initialize.
  Before : Pass 32-bit aligned memory space to BM as work memory.
  After  : Pass 32-byte aligned memory space to BM as work memory.

  Revision 1.3  2005/08/22 12:06:57  sasakit
  Restored the code so that WiFiID is created if there is none.

  Revision 1.2  2005/08/20 06:59:56  sasakit
  Format of header include guards has been made uniform.
  Changed to bm/dwc_init.h -> bm/dwc_bm_init.h
  Added a copyright to the header.
  Name spacing for structures has been made as close to the rule as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files

  Revision 1.1  2005/08/19 12:12:10  sasakit
  Revised for release

  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#include <nitro.h>

#include <bm/dwc_bm_init.h>
#include <bm/util_wifiidtool.h>
#include <base/dwc_report.h>
#include <base/dwc_init.h>

#include <dwc_version.h>

#include <nitro/version_begin.h>
static char id_string [] = SDK_MIDDLEWARE_STRING("NINTENDO", DWC_VERSION_STRING);
#include <nitro/version_end.h>

#ifndef NITRODWC_NOGS
#include <common/gsMemory.h>
#include <base/dwc_memfunc.h>
#endif

extern BOOL DWCi_AUTH_MakeWiFiID( void* work );
int
DWC_Init( void* work )
{
    int ret;
    int result;
    BOOL created = FALSE;

    SDK_USING_MIDDLEWARE(id_string);

    SDK_ASSERTMSG( ( (u32)work & 0x1f ) == 0, "work must be 32bytes alignment - %p\n", work );

    ret = DWC_BM_Init( work );
    
    if ( DWC_Auth_CheckWiFiIDNeedCreate() )
    {
        DWC_Printf( DWC_REPORTFLAG_INFO, "Create UserID\n" );
        DWCi_AUTH_MakeWiFiID( work );

        created = TRUE;
    }
    else
    {
        DWC_Printf( DWC_REPORTFLAG_INFO, "Read UserID from DS\n" );
    }

    if ( ret < 0 )
    {
        // NVRAM contents are destroyed.
        if ( created )
        {
            result = DWC_INIT_RESULT_DESTROY_USERID;
        }
        else
        {
            result = DWC_INIT_RESULT_DESTROY_OTHER_SETTING;
        }
    }
    else if ( created )
    {
        // Created for some reason even though there is no problem with NVRAM
        result = DWC_INIT_RESULT_CREATE_USERID;
    }
    else
    {
        result = DWC_INIT_RESULT_NOERROR;
    }
    
#ifndef NITRODWC_NOGS
    // set a Gamespy memory allocator
    //
    gsiMemoryCallbacksSet(  DWCi_GsMalloc,
                            DWCi_GsFree,
                            DWCi_GsRealloc,
                            DWCi_GsMemalign );
#endif

    return result;
}

/*---------------------------------------------------------------------------*
  Name:         DWC_GetAuthenticatedUserId

  Description:  Obtains the authenticated user ID of the DS

  Arguments:    None.

  Returns:      Authenticated user ID (returns 0 if not authenticated)
 *---------------------------------------------------------------------------*/
u64 DWC_GetAuthenticatedUserId( void )
{
    DWCAuthWiFiId wifiid;
    
    DWC_Auth_GetId( &wifiid );
    return wifiid.uId;
}

extern BOOL  DWCi_BACKUPlInit(void* work);
extern BOOL  DWCi_BACKUPlRead(void* mem);
extern BOOL  DWCi_BACKUPlWritePage(const void* data, const BOOL* page, void* work);
static    char s_work[0x400] ATTRIBUTE_ALIGN(32);

// A debug function to destroy the special point in NVRAM and check the error return value of DWC_Init().
void DWC_Debug_DWCInitError( void* work, int dwc_init_error )
{
    BOOL needCrc = FALSE;
    int  crcPage;

    if ( dwc_init_error == DWC_INIT_RESULT_NOERROR ) return;

    DWCi_BACKUPlInit(work);  // Initializes NVRAM access.

    if ( dwc_init_error == DWC_INIT_RESULT_CREATE_USERID )
    {
        DWCi_BACKUPlRead( s_work );  // NVRAM read

        // Clears only the members notAttestedId and attestedUserId from the WiFi Information on page 0.
        MI_CpuClear8( &s_work[0xf0], 10 );
        s_work[0xf0+0x0a] &= ~0x3f;

        needCrc = TRUE;
        crcPage = 0;     // Rewrites the data on page 0.
    }
    else if ( dwc_init_error == DWC_INIT_RESULT_DESTROY_USERID )
    {
        DWCi_BACKUPlRead( s_work );  // NVRAM read

        // Clears only the members notAttestedId and attestedUserId from the WiFi Information on page 1.
        MI_CpuClear8( &s_work[0x100+0xf0], 10 );
        s_work[0x100+0xf0+0x0a] &= ~0x3f;

        // After this, the data on page 0 is destroyed, so these are copied to page 0.
        // The correct value for page 0 is set to ap.state on page 1.
        s_work[0x100+0xef] = 1;

        needCrc = TRUE;
        crcPage = 1;     // Rewrites the data on page 1.
    }

    // When WiFi information is rewritten, CRC is recalculated and NVRAM is rewritten.
    if ( needCrc )
    {
        u16 hash;
        BOOL page[4] = { FALSE, FALSE, FALSE, FALSE };
        MATHCRC16Table crc16_tbl;
        
        // Initializes CRC
    	MATH_CRC16InitTable( &crc16_tbl );

        // Recalculates CRC
  		hash = MATH_CalcCRC16( &crc16_tbl, (u16 *)&s_work[crcPage*0x100], 0xFE );
        *(u16 *)(&s_work[crcPage*0x100+0xFE]) = hash;

        // Only NVRAM on the specified page is rewritten.
        page[crcPage] = TRUE;
        DWCi_BACKUPlWritePage( s_work, page, work );
    }

    // In order to end DWC_BM_Init() with something other than DWC_INIT_OK, only page 0 is cleared.
    if ( dwc_init_error == DWC_INIT_RESULT_DESTROY_USERID ||
         dwc_init_error == DWC_INIT_RESULT_DESTROY_OTHER_SETTING )
    {
        BOOL page[4] = { TRUE, FALSE, FALSE, FALSE };
        
        MI_CpuClear8( s_work, sizeof(s_work) );
        DWCi_BACKUPlWritePage( s_work, page, work );
    }
}
