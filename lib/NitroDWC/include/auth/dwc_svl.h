/*---------------------------------------------------------------------------*
  Project:  NitroDWC - auth - dwc_svl
  File:     dwc_svl.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_svl.h,v $
  Revision 1.4  2006/05/29 11:21:50  nakata
  Changed the SVL error code from 24000-27000 to 24000-25000

  Revision 1.3  2006/05/25 05:17:16  nakata
  Made changes in accordance with the addition to DWC_SVL of the feature for returning a DWC error

  Revision 1.2  2006/04/27 12:46:24  takayama
  svc(SVC) -> svl(SVL)

  Revision 1.1  2006/04/27 12:31:19  takayama
  dwc_svc.h -> dwc_svl.h

  Revision 1.5  2006/03/23 00:27:01  nakata
  Added the state DWC_SVL_STATE_DIRTY

  Revision 1.4  2006/03/20 05:00:24  nakata
  *** empty log message ***

  Revision 1.1  2006/03/09 08:54:14  nakata
  Made changes so that SVC-related items would not go into the package

  Revision 1.2  2006/03/07 01:16:22  nakata
  Revised line feed code.

  Revision 1.1  2006/03/02 05:21:58  nakata
  Added the DWC_Svc module.
  Changed the names of the DWC_Util_Alloc/DWC_Util_Free functions to DWC_Auth_Alloc/DWC_Auth_Free.



  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_SVL_H
#define DWC_SVL_H

#include "util_alloc.h"

#ifdef __cplusplus
extern "C" {
#endif // [nakata] __cplusplus

//=============================================================================
// [nakata] definitions
//=============================================================================

#define DWC_SVL_ERROR_BASENUM		(-24000)
#define DWC_SVL_ERROR_HTTPBASENUM	(-25000)

#define DWC_SVL_ERROR_FATAL			(-100)
#define DWC_SVL_ERROR_BADDATA		(-101)

#define DWC_SVL_HOST_LENGTH		64
#define DWC_SVL_TOKEN_LENGTH	300
#define DWC_SVL_STATUSDATA_LENGTH	1

// [nakata] Enum type used to show the state when the SVC is being obtained
typedef enum {
	DWC_SVL_STATE_DIRTY	= 0,// Not initialized
	DWC_SVL_STATE_IDLE,		// Process not running
	DWC_SVL_STATE_HTTP,		// HTTP networking active
	DWC_SVL_STATE_SUCCESS,	// Token successfully obtained
	DWC_SVL_STATE_ERROR,	// Failed to obtain token
	DWC_SVL_STATE_CANCELED,	// Canceled token acquisition
	DWC_SVL_STATE_MAX
} DWCSvlState;

// [nakata] Structure which stores the SVC acquisition results
typedef struct {
	BOOL	status;
	char svlhost[DWC_SVL_HOST_LENGTH+1];
	char svltoken[DWC_SVL_TOKEN_LENGTH+1];
} DWCSvlResult;

//=============================================================================
// [nakata] Functions
//=============================================================================

//-----------------------------------------------------------------------------
// Feature : Allocation and initialization of the region used by DWC_Scv
// Arguments: alloc             - Pointer to the memory allocation function used internally
//      : free             - Pointer to the memory release function used internally
// Return values: TRUE: Succeeded
//        FALSE : Failed
//-----------------------------------------------------------------------------
BOOL		DWC_Svl_Init(DWCAuthAlloc alloc, DWCAuthFree free);

//-----------------------------------------------------------------------------
// Feature : Deallocation of the region used by DWC_Svc
// Arguments: None
// Return values: None
//-----------------------------------------------------------------------------
void		DWC_Svl_Cleanup(void);

//-----------------------------------------------------------------------------
// Feature : Function for getting tokens.
// Arguments: svc    - A 4-character ASCII character string that designates service type.
//      : result - Pointer to the region where the obtained results are stored.
// Return values: TRUE: Start get process
//        FALSE : Cannot start get process
//-----------------------------------------------------------------------------
BOOL		DWC_Svl_GetTokenAsync(char *svc, DWCSvlResult *result);

//-----------------------------------------------------------------------------
// Feature : Function which advances the token acquisition process
// Arguments: None
// Return values: DWCSvcState
//-----------------------------------------------------------------------------
DWCSvlState	DWC_Svl_Process(void);

//-----------------------------------------------------------------------------
// Feature : Function which interrupts the token acquisition process
// Arguments: None
// Return values: None
//-----------------------------------------------------------------------------
void		DWC_Svl_Abort(void);

#ifdef __cplusplus
}
#endif

#endif
