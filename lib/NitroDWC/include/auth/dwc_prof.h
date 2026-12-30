/*---------------------------------------------------------------------------*
  Project:  NitroDWC - auth - dwc_prof
  File:     dwc_prof.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_prof.h,v $
  Revision 1.11  2007/06/29 09:13:06  takayama
  Added a version of the illegal string check start function with the region specified.

  Revision 1.10  2007/04/20 04:20:53  takayama
  Corrected typos in comments.

  Revision 1.9  2007/04/09 02:45:59  takayama
  Changes following the badnum argument of the DWC_CheckProfanityAsync function being changed to badwordsnum.
  

  Revision 1.8  2007/04/04 07:38:05  takayama
  Deleted unused definitions.

  Revision 1.7  2007/03/28 09:41:26  nakata
  Corrections following specification changes to the DWC_CheckProfanityAsync function.

  Revision 1.6  2007/03/19 11:24:36  nakata
  DWCProfResult was changed to DWCProfState.

  Revision 1.5  2007/03/16 05:35:47  nakata
  Changed the DWC_PROF_RESULT constant and the related areas

  Revision 1.4  2007/03/14 08:44:07  nakata
  Added the DWC_PROF_RESULT_STRING_LENGTH constant

  Revision 1.3  2006/11/22 12:55:27  nakata
  Added network error to DWCProfResult

  Revision 1.2  2006/11/17 08:29:47  nakata
  Fixed comments.

  Revision 1.1  2006/11/17 08:29:06  nakata
  Added headers for checking illegal strings


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_PROF_H
#define DWC_PROF_H

#include "dwc_http.h"

#ifdef __cplusplus
extern "C" {
#endif // [nakata] __cplusplus

//=============================================================================
// [nakata] definitions
//=============================================================================

#define DWC_PROF_RESULT_STRING_LENGTH 51

// [nakata] Enum type used to indicate invalid name check state
typedef enum {
	DWC_PROF_STATE_NOT_INITIALIZED	= 0,// Not initialized
	DWC_PROF_STATE_OPERATING,				// HTTP networking active
	DWC_PROF_STATE_SUCCESS,				// Name check succeeded
	DWC_PROF_STATE_FAIL					// Name check failed
} DWCProfState;

// Enumerated type that shows the regions for illegal character string checks
typedef enum {
    DWC_PROF_REGION_SELF  = 0x00,   // Follows the product code
    DWC_PROF_REGION_JP    = 0x01,   // Japan
    DWC_PROF_REGION_US    = 0x02,   // North America
    DWC_PROF_REGION_EU    = 0x04,   // Europe
    DWC_PROF_REGION_KR    = 0x08,   // Korea
    DWC_PROF_REGION_CN    = 0x10,   // China
    DWC_PROF_REGION_ALL   = 0x80    // All regions
} DWCProfRegion;


//=============================================================================
// [nakata] Functions
//=============================================================================

//-----------------------------------------------------------------------------
// Feature: Illegal string check start function
// Arguments: words - pointer array of strings (UTF16-LE) to check
//      : wordsnum - length of words
//      : reserved - 4-character ASCII strings for switching the in-game bad name dictionary (normally NULL)
//      : timeout - Specify the timeout in seconds
//      : result - Check result
//      : badwordsnum - Number of illegal strings
// Return values: TRUE: Start get process
//        FALSE: Cannot start get process
//-----------------------------------------------------------------------------
BOOL DWC_CheckProfanityAsync(const u16 **words, int wordsnum, const char *reserved, int timeout, char *result, int *badwordsnum);

//-----------------------------------------------------------------------------
// Feature: Illegal string check start function (version with region specifications)
// Arguments: words - pointer array of strings (UTF16-LE) to check
//      : wordsnum - length of words
//      : reserved - 4-character ASCII strings for switching the in-game bad name dictionary (normally NULL)
//      : timeout - Specify the timeout in seconds
//      : result - Check result
//      : badwordsnum - Number of illegal strings
//      : region - Target region
// Return values: TRUE: Start get process
//        FALSE: Cannot start get process
//-----------------------------------------------------------------------------
BOOL DWC_CheckProfanityExAsync(const u16 **words, int wordsnum, const char *reserved, int timeout, char *result, int *badwordsnum, DWCProfRegion region);

//-----------------------------------------------------------------------------
// Feature: Illegal string check acquisition process progress function
// Arguments: None.
// Return values: DWCProfState
//-----------------------------------------------------------------------------
DWCProfState DWC_CheckProfanityProcess(void);

#ifdef __cplusplus
}
#endif

#endif
