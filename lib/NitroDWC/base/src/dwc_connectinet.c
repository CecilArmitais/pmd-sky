/*---------------------------------------------------------------------------*
  Project:  NitroDWC - base - connectinet
  File:     dwc_connectinet.h

  Copyright 2005-2009 Nintendo. All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law. They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.
 *---------------------------------------------------------------------------*/
#include <nitro.h>
#include <nitroWiFi/socl.h>

#include <ac/dwc_ac.h>
#include <base/dwc_connectinet.h>
#include <base/dwc_memfunc.h>
#include <base/dwc_report.h>
#include <base/dwc_error.h>

#include <auth/dwc_auth.h>
#include <auth/dwc_netcheck.h>

/** --------------------------------------------------------------------
  defines
  ----------------------------------------------------------------------*/
#define DWC_CONNECTINET_DMA_DEFAULT      3
#define DWC_CONNECTINET_POWERMODE_SAVE   0
#define DWC_CONNECTINET_POWERMODE_ACTIVE 1

#define DWC_CONNECTINET_SSL_DEFAULT_PRIORITY 20

/** --------------------------------------------------------------------
  Statics
  ----------------------------------------------------------------------*/
static DWCInetControl* stpInetCntl;

/*---------------------------------------------------------------------------*
  Name:         DWC_InitInetEx

  Description:  Initializes the Internet connection management

  Arguments:    inetCntl: Pointer to the structure used to manage network connections.
                dmaNo: dma number to be used (used by wm)
                powerMode: WM power mode setting
                ssl_priority: Priority of ssl thread

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_InitInetEx( DWCInetControl* inetCntl, u16 dmaNo, u16 powerMode, u16 ssl_priority )
{
#ifdef SDK_FINALROM
#pragma unused(powerMode)
#endif
    SDK_ASSERT( powerMode == DWC_CONNECTINET_POWERMODE_ACTIVE );

    if ( stpInetCntl == NULL )
    {
        DWC_Printf( DWC_REPORTFLAG_CONNECTINET, "InitInet dma : %d, powerMode: %d\n", dmaNo, powerMode );

        SDK_ASSERT( inetCntl );

        MI_CpuClear8( inetCntl, sizeof( DWCInetControl ) );

        inetCntl->dmaNo = dmaNo;
        inetCntl->powerMode = DWC_CONNECTINET_POWERMODE_ACTIVE;

        inetCntl->state = DWC_CONNECTINET_STATE_IDLE;
        inetCntl->online = FALSE;

        inetCntl->wontExecuteWDS = FALSE;
        inetCntl->processWDSstate = DWC_WDS_STATE_IDLE;

#ifndef SDK_FINALROM
		inetCntl->connectType = 0;
#endif	// SDK_FINALROM

        stpInetCntl = inetCntl;

#if SDK_WIFI_VERSION_DATE >= 20051005
        CPS_SetSslLowThreadPriority( ssl_priority );
#else
        (void)ssl_priority;
#endif
    }
}

/*---------------------------------------------------------------------------*
  Name:         DWC_InitInet

  Description:  Initializes the Internet connection management

  Arguments:    inetCntl: Pointer to the structure used to manage network connections.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_InitInet( DWCInetControl* inetCntl )
{
    DWC_InitInetEx( inetCntl, DWC_CONNECTINET_DMA_DEFAULT, DWC_CONNECTINET_POWERMODE_ACTIVE, DWC_CONNECTINET_SSL_DEFAULT_PRIORITY );
}

/*---------------------------------------------------------------------------*
  Name:         DWC_SetAuthServer

  Description:  Changes server to be used for authentication

  Arguments:    type: Authentication server type

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_SetAuthServer( DWCInetAuthType type )
{
    switch ( type )
    {
    case DWC_CONNECTINET_AUTH_TEST:
        DWC_Auth_SetCustomNas("https://nas.test.nintendowifi.net/ac");
        break;

    case DWC_CONNECTINET_AUTH_DEVELOP:
        DWC_Printf(DWC_REPORTFLAG_AC,"******************************************************************************************\n");
        DWC_Printf(DWC_REPORTFLAG_AC," DWC_CONNECTINET_AUTH_DEVELOP: This setting is for authentication server developing ONLY. \n");
        DWC_Printf(DWC_REPORTFLAG_AC,"******************************************************************************************\n");
        DWC_Auth_SetCustomNas("https://nas.dev.nintendowifi.net/ac");
        break;

    case DWC_CONNECTINET_AUTH_RELEASE:
        DWC_Auth_SetCustomNas("https://nas.nintendowifi.net/ac");
        break;
    }
}

/*---------------------------------------------------------------------------*
  Name:         DWC_SetConnectApType

  Description:  Specifies the AP type for connecting to the Internet

  Arguments:    type: connection's AP type

  Returns:      None.
 *---------------------------------------------------------------------------*/
#ifndef SDK_FINALROM
void
DWC_SetConnectApType( DWCApInfoType type )
{
    // When uninitialized, use an assert without any error processing because there might be debug functions.
    SDK_ASSERTMSG( stpInetCntl, "DWC_InitInet[Ex] is not called." );
    
    // Nintendo Zone does not support type specifications
    SDK_ASSERTMSG( 0 <= type && type <= DWC_APINFO_TYPE_NINTENDOWFC, "Invalid argument 'type'" );
    
    DWC_Printf(DWC_REPORTFLAG_AC,"***************************************************************\n");
    DWC_Printf(DWC_REPORTFLAG_AC," DWC_CONNECTINET_SET_AP_TYPE: This setting is debug ONLY. \n");
    DWC_Printf(DWC_REPORTFLAG_AC,"***************************************************************\n");
    
    // Specify the AP type for the connection
    stpInetCntl->connectType = type + 1;
    
    // Do not connect to a Nintendo Zone
    stpInetCntl->wontExecuteWDS = TRUE;
}
#endif	// SDK_FINALROM

/*---------------------------------------------------------------------------*
  Name:         DWC_ConnectInetAsync

  Description:  Connects to the Internet.

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_ConnectInetAsync( void )
{
    DWCACConfig inp;

    if ( stpInetCntl != NULL )
    {
        if ( stpInetCntl->state != DWC_CONNECTINET_STATE_IDLE )
        {
            return;
            // Execution doesn't reach here
        }

        MI_CpuClear8( &inp, sizeof(DWCACConfig) );

        inp.dmaNo     = (u8)stpInetCntl->dmaNo;       //DMA number
        inp.powerMode = (u8)stpInetCntl->powerMode;   //0: SAVE, 1: ACTIVE
        inp.alloc     = (DWCACAlloc)DWC_Alloc;    //Pointer to alloc function used during automatic connection processing
        inp.free      = (DWCACFree) DWC_Free;     //Pointer to free function used during automatic connection processing

#ifndef SDK_FINALROM
		// Specifies the connection AP type
		inp.option.connectType = (u8)stpInetCntl->connectType;
#endif	// SDK_FINALROM

        DWC_Printf( DWC_REPORTFLAG_CONNECTINET, "ConnectInet Async\n" );

        stpInetCntl->state = DWC_CONNECTINET_STATE_OPERATING;

        if ( !DWC_AC_Create(&inp) )
        {
            // Process flow arrives here if WCM_ initialization fails.
            DWCi_SetError( DWC_ERROR_FATAL, -50199 );
        }
    }
    else
    {
        // Not initialized.
        DWCi_SetError( DWC_ERROR_FATAL, -50199 );
    }
}

/*---------------------------------------------------------------------------*
  Name:         DWC_DebugConnectInetAsync

  Description:  Specifies the AP and connects to the Internet.

  Arguments:    ssid: SSID of the connected AP
                wep: WEP key of the connected AP
                wepMode: the WEP key mode

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_DebugConnectInetAsync( const void *ssid, const void *wep, int wepMode )
{
    DWC_DebugConnectInetExAsync( ssid, wep, wepMode, NULL, DWC_AC_AP_TYPE_USER1 );
}

void
DWC_DebugConnectInetExAsync( const void *ssid, const void *wep, int wepMode, const char *apSpotInfo, int overrideType )
{
    DWC_ConnectInetAsync();
    
    // Do not connect to a Nintendo Zone
    if ( stpInetCntl != NULL )
    {
        stpInetCntl->wontExecuteWDS = TRUE;
    }
    
    if( DWC_GetInetStatus() == DWC_CONNECTINET_STATE_OPERATING )
    {
        // reset the connection target
        DWC_AC_SetSpecifyApEx( ssid, wep, wepMode, apSpotInfo, overrideType );
    }
}

/*---------------------------------------------------------------------------*
  Name:         DWC_CheckInet

  Description:  Checks the progress of the Internet connection operation.

  Arguments:    None.

  Returns:      TRUE: Processing complete
                FALSE: Processing
 *---------------------------------------------------------------------------*/
BOOL
DWC_CheckInet( void )
{
    if ( stpInetCntl == NULL )
    {
        DWC_Printf( DWC_REPORTFLAG_CONNECTINET, "ConnectInet library is not initialized.\n" );

        return FALSE;
    }

    if ( stpInetCntl->ac_state != 0 )
    {
        stpInetCntl->state = DWC_CONNECTINET_STATE_OPERATED;

        (void)DWC_GetInetStatus(); // Stores the result in DWC_GetLastError().

        if ( stpInetCntl->wontExecuteWDS )
            return TRUE; // Terminate if there will be no attempt to WDS [masuda]
        else
            return FALSE;
    }

    return FALSE;
}

/*---------------------------------------------------------------------------*
  Name:         DWC_ProcessInet

  Description:  Executes processing for connecting to the Internet.

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_ProcessInet( void )
{
  if( stpInetCntl == NULL){ return; } // stage where DWC_InitInet has not been called

    // Call the WDS process and return from it if the WDS is working.
    // If it has ended, begin a connection with the obtained AP information. [masuda]
    switch( stpInetCntl->processWDSstate )
    {
        case DWC_WDS_STATE_IDLE:
            break;
        case DWC_WDS_STATE_PROCESS:
            stpInetCntl->ac_state = 0; // Assume processing. Normally, get using the DWC_AC_Process function.
            stpInetCntl->processWDSstate = DWC_AC_ProcessGetWDSInfo();
            return;
        case DWC_WDS_STATE_COMPLETED:
            DWC_AC_CleanupGetWDSInfo();
            DWC_DebugConnectInetExAsync(
                stpInetCntl->nspotInfo.ssid,
                stpInetCntl->nspotInfo.wep,
                stpInetCntl->nspotInfo.wepMode,
                stpInetCntl->nspotInfo.apnum,
                DWC_AC_AP_TYPE_NINTENDOZONE
                );
            stpInetCntl->processWDSstate = DWC_WDS_STATE_IDLE;
            return;
        case DWC_WDS_STATE_FAILED:
            // When an attempt to get AP information has failed, use the DWC_GetInetStatus function to process the error set.
            // ac_state has to be changed to call DWC_GetInetStatus from DWC_CheckInet.
            DWC_AC_CleanupGetWDSInfo();
            stpInetCntl->ac_state = -1; //  Assume an error occurred. Normally, get using the DWC_AC_Process function.
            stpInetCntl->wontExecuteWDS = TRUE; // So that processes can be terminated and handled with DWC_CheckInet.
            return;
        case DWC_WDS_STATE_ERROR:
        case DWC_WDS_STATE_CANCEL:
            return;
        default:
            break;
    }// During WDS, the following processes will not proceed. [masuda]

    if ( stpInetCntl->state == DWC_CONNECTINET_STATE_OPERATING )
    {
        stpInetCntl->ac_state = DWC_AC_Process();
    }
    else if ( stpInetCntl->state == DWC_CONNECTINET_STATE_CONNECTED )
    {
        // DCF connection check
        if ( stpInetCntl->online )
        {
            if ( WCM_GetPhase() != WCM_PHASE_DCF )
            {
                // Disconnected.
                stpInetCntl->online = FALSE;
                stpInetCntl->state = DWC_CONNECTINET_STATE_DISCONNECTED;
            }
        }
    }
}

/*---------------------------------------------------------------------------*
  Name:         DWC_GetInetStatus

  Description:  Gets the status after the Internet connection process has completed.

  Arguments:    None.

  Returns:      Status
 *---------------------------------------------------------------------------*/
DWCInetResult
DWC_GetInetStatus( void )
{
  int state;
  static int stateOld; // Variable for saving the state such that the error code can be inherited in WDS. [masuda]
  DWCInetResult result = DWC_CONNECTINET_STATE_NOT_INITIALIZED;

  if ( stpInetCntl == NULL ){ return (result); } // Not initialized

    // When WDS is working, assume DWC_CONNECTINET_STATE_OPERATING. [masuda]
    switch( stpInetCntl->processWDSstate )
    {
        case DWC_WDS_STATE_IDLE:
            break;
        case DWC_WDS_STATE_PROCESS:
            return DWC_CONNECTINET_STATE_OPERATING;
        case DWC_WDS_STATE_COMPLETED:
            // When successful, begin connecting with DWC_ProcessInet.
            return DWC_CONNECTINET_STATE_OPERATING;
        case DWC_WDS_STATE_FAILED:
            // Set the error that occurred during the normal connection and end.
            DWC_ProcessInet(); // What to do when the DWC_GetInetStatus function was called before Process (deallocation, etc.).            
            DWCi_SetError( DWC_ERROR_AC_ANY, stateOld );
            result = DWC_CONNECTINET_STATE_ERROR;
            stpInetCntl->state = result;
            stpInetCntl->processWDSstate = DWC_WDS_STATE_ERROR;        
            return result;
        case DWC_WDS_STATE_ERROR: // WDS ends with an error, and an error has already been returned when deallocation is done.
            result = DWC_CONNECTINET_STATE_ERROR;
            return result;
        case DWC_WDS_STATE_CANCEL:
            result = DWC_CONNECTINET_STATE_DISCONNECTING;
            return result;        
        default:
            break;
    }// During WDS, the following processes will not proceed. [masuda]

  result =  (DWCInetResult)stpInetCntl->state;
  
  if(result == DWC_CONNECTINET_STATE_IDLE){ return (result); } // DWC_AC_GetStatus() cannot be called yet at this stage

  state = DWC_AC_GetStatus();

  if ( state ==  DWC_AC_STATE_COMPLETE )
	{
	  // Already connected.
	  result = DWC_CONNECTINET_STATE_CONNECTED;
	  stpInetCntl->state = result;
	  stpInetCntl->online = TRUE;
	  stpInetCntl->wontExecuteWDS = TRUE; // If successful, there will be no more WDS connections. [masuda]
	}
  else if ( state < 0 )
	{
	  // Error handling.
	  if ( state >= -10 )
		{
		  // FATAL error
		  stpInetCntl->wontExecuteWDS = TRUE; // Do not make a WDS connection for a fatal error.
		  DWCi_SetError( DWC_ERROR_FATAL, -50199 );
		  result = DWC_CONNECTINET_STATE_FATAL_ERROR;
		  stpInetCntl->state = result;
		}
      else if ( !stpInetCntl->wontExecuteWDS )
        {
          // When the AP was not found. Or if a connection could not be made because of a non-fatal error, try connecting to Nintendo Zone. 
          // Only one attempt is made. [masuda]
          // **** The ac base state has to be falsified so that processing won't be handled as terminated by the DWC_ProcessInet function during WDS processing.
          // 
          
          // Temporarily save the initialization-related information.
          DWCInetControl *stepInetCntlTemp = stpInetCntl;
          u16 dmaNoTemp = stpInetCntl->dmaNo;
          u32 ssl_priority_Temp = CPS_GetSslLowThreadPriority();
          
          // Temporarily save the error code.
          stateOld = state;
          
          // Cleanup processing.
          DWC_CleanupInet();
          
          // Reinitialize. (Without this, stpInetCntl cannot be used.)
          DWC_InitInetEx( stepInetCntlTemp, dmaNoTemp, DWC_CONNECTINET_POWERMODE_ACTIVE, (u16)ssl_priority_Temp);
          
          // Get Nintendo Zone information: ssid, wep, and wepmode.
          DWC_AC_StartupGetWDSInfo( &(stpInetCntl->nspotInfo), TRUE );
          stpInetCntl->processWDSstate = DWC_WDS_STATE_PROCESS;
          
          // Assume processes are running.
          result = DWC_CONNECTINET_STATE_OPERATING;
          stpInetCntl->ac_state = 0; // Assume processing.  Normally, get using the DWC_AC_Process function.
        }
	  else
		{
		  // Error generated by AC.
          
          // Set the error from the deeper sequence of the error occurred during a normal connection and the error occurred during a connection to the WDS thereafter. 
          // 
          if( stateOld < state)
          {
            state = stateOld;
          }
		  
		  DWCi_SetError( DWC_ERROR_AC_ANY, state );
		  
		  result = DWC_CONNECTINET_STATE_ERROR;
		  stpInetCntl->state = result;
		}
	}
  else
	{
	  // Processing.
	  result = DWC_CONNECTINET_STATE_OPERATING;
	}
  
  return result;
}

/*---------------------------------------------------------------------------*
  Name:         DWC_CleanupInet

  Description:  Closes the Internet connection and deallocates associated memory.

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void
DWC_CleanupInet( void )
{
    // [arakit] main 051013
    DWC_Printf( DWC_REPORTFLAG_DEBUG, "!!DWC_CleanupInet() was called!!\n" );
    
    if ( stpInetCntl == NULL )
    {
        DWC_Printf( DWC_REPORTFLAG_CONNECTINET, "ConnectInet library is not initialized.\n" );
        // Not initialized yet, so do nothing.
        return;
    }
    
    // Memory has still not been allocated (AC)
    // WDS processing may not have finished.
	if(stpInetCntl->state == DWC_CONNECTINET_STATE_IDLE)
	{
        // WDS shutdown processing
        if( stpInetCntl->processWDSstate == DWC_WDS_STATE_PROCESS )
        {
            DWC_AC_CancelGetWDSInfo();
            for(;;)
            {   
                DWCWDSState state;
                state = DWC_AC_ProcessGetWDSInfo();
                if( state == DWC_WDS_STATE_COMPLETED ||
                    state == DWC_WDS_STATE_FAILED    ||
                    state == DWC_WDS_STATE_ERROR        )
                {
                    DWC_AC_CleanupGetWDSInfo();
                    break;
                }
            }
            
        }
	  
	  stpInetCntl = NULL; // Only the use of the controls is stopped
	  return;
	}
    
    // AC release processing
    while ( !DWC_AC_Destroy() )
    {
        OS_Sleep( 10 );
    }
    
    stpInetCntl = NULL;
}

/*---------------------------------------------------------------------------*
  Name:         DWC_CleanupInetAsync

  Description:  Closes the Internet connection and deallocates associated memory. (Asynchronous version.)
                Call each game frame until TRUE is returned.

  Arguments:    None.

  Returns:      TRUE: Cleanup has ended.
                FALSE: Currently cleaning up.
 *---------------------------------------------------------------------------*/
BOOL
DWC_CleanupInetAsync( void )
{
    // [arakit] main 051013
    DWC_Printf( DWC_REPORTFLAG_DEBUG, "!!DWC_CleanupInetAsync() was called!!\n" );
    
    if ( stpInetCntl == NULL )
    {
        DWC_Printf( DWC_REPORTFLAG_CONNECTINET, "ConnectInet library is not initialized.\n" );
        // Not initialized yet, so do nothing.
        return TRUE;
    }
    
    
    // Only when in a stable state.
    if ( stpInetCntl->state == DWC_CONNECTINET_STATE_FATAL_ERROR )
    {
        // Does nothing if there is a fatal error.
        // [arakit] main 051013
        DWC_Printf( DWC_REPORTFLAG_DEBUG, "CleanupInet Status: FATAL ERROR.\n" );
        return FALSE;
    }
    else if ( stpInetCntl->state == DWC_CONNECTINET_STATE_IDLE )
    {
        // When IDLE, WDS processing may be in progress. Otherwise, clear and exit.
        
        // WDS shutdown processing
        if( stpInetCntl->processWDSstate == DWC_WDS_STATE_PROCESS )
        {
            DWC_AC_CancelGetWDSInfo();
            stpInetCntl->processWDSstate = DWC_WDS_STATE_CANCEL;
            return FALSE;
        }
        else if( stpInetCntl->processWDSstate == DWC_WDS_STATE_CANCEL )
        {
            DWCWDSState state;
            state = DWC_AC_ProcessGetWDSInfo();
            if( state == DWC_WDS_STATE_PROCESS )
            {
                return FALSE;
            }
            else if( state == DWC_WDS_STATE_COMPLETED ||
                     state == DWC_WDS_STATE_FAILED    ||
                     state == DWC_WDS_STATE_ERROR        )
            {
                DWC_AC_CleanupGetWDSInfo();
            }
        }
        
        DWC_Printf( DWC_REPORTFLAG_DEBUG, "CleanupInet Status: %d\n", stpInetCntl->state );

        stpInetCntl = NULL;

        return TRUE;
    }
    else
    {
        stpInetCntl->state = DWC_CONNECTINET_STATE_DISCONNECTING;
    }

#if 0
#if SDK_WIFI_VERSION_DATE >= 20050929
    // Wait for all TCPs to close.
    if ( SOCL_CalmDown() != SOCL_ESUCCESS )
    {
        // Closing.
        DWC_Printf( DWC_REPORTFLAG_DEBUG, "CleanupInet Status: %d %d\n", stpInetCntl->state, SOCL_CalmDown() );

        return FALSE;
    }
#endif
#endif

    // AC release processing.
    if ( DWC_AC_Destroy() )
    {
        // Complete connection processing
        stpInetCntl = NULL;

        return TRUE;
    }

    return FALSE;
}

BOOL
DWCi_CheckDisconnected( void )
{
    if ( stpInetCntl != NULL && stpInetCntl->state == DWC_CONNECTINET_STATE_DISCONNECTED )
    {
        return TRUE;
    }

    return FALSE;
}

WMLinkLevel
DWC_GetLinkLevel( void )
{
#if SDK_WIFI_VERSION_DATE >= 20050914
    return WCM_GetLinkLevel();
#else
    return WM_GetLinkLevel();
#endif
}

int
DWC_GetUdpPacketDropNum( void )
{
//#ifndef SDK_FINALROM
#if SDK_WIFI_VERSION_DATE >= 20050914
    return (int)SOCLi_CheckCount[ SOCL_CHECKCOUNT_UDPRCVCB_2 ];
#else
    return 0;
#endif
//#else
//    return 0;
//#endif
}

// [nakata] From here is the expanded AP data get function

// [nakata] External function definitions
extern u8* WCM_GetApMacAddress( void );
extern u8* WCM_GetApEssid     ( u16* length );

/*---------------------------------------------------------------------------*
  Name:         DWC_GetApInfo

  Description:  Gets information related to the currently connected AP.

  Arguments:    apinfo: Pointer to the memory region where the obtained information is written.

  Returns:      TRUE: Get was successful
	            FALSE: Get failed
 *---------------------------------------------------------------------------*/
BOOL DWC_GetApInfo(DWCApInfo *apinfo)
{
	OSIntrMode	preirq;
	unsigned char	*wcmapbssid;
	unsigned char	*wcmapessid;
	unsigned short	essidlen;
	u8	apSpotInfo[10];
	
	// [nakata] Clear target storage area to 0
	MI_CpuClear8(apinfo, sizeof(DWCApInfo));
	apinfo->area = DWC_APINFO_AREA_UNKNOWN;

	// [nakata] Returns FALSE if no Internet connection has been established
	if(DWC_GetInetStatus() != DWC_CONNECTINET_STATE_CONNECTED)
		return FALSE;
	
	// [nakata] Get the AP type
	apinfo->aptype = (DWCApInfoType)DWC_AC_GetApType();
	if(apinfo->aptype == DWC_AC_AP_TYPE_FALSE || apinfo->aptype > DWC_AC_AP_TYPE_UNKNOWN)
	{
		apinfo->aptype = (DWCApInfoType)DWC_AC_AP_TYPE_UNKNOWN;
		return FALSE;
	}
	
	// [nakata] Get BSSID and place in apinfo
	preirq = OS_DisableInterrupts();
	wcmapbssid = WCM_GetApMacAddress();
	DC_InvalidateRange(wcmapbssid, WM_SIZE_BSSID);
	if(wcmapbssid == NULL) {
		preirq = OS_RestoreInterrupts(preirq);
		return FALSE;
	}
	MI_CpuCopy8(wcmapbssid, apinfo->bssid, 6);
	
	// [nakata] Get ESSID and place in apinfo as necessary
	if(apinfo->aptype >= 0 && apinfo->aptype < 3) {
		wcmapessid = WCM_GetApEssid(&essidlen);
		DC_InvalidateRange(wcmapessid, WM_SIZE_SSID);
		if(wcmapessid == NULL) {
			preirq = OS_RestoreInterrupts(preirq);
			return FALSE;		
		}
		MI_CpuCopy8(wcmapessid, apinfo->essid, essidlen);
	}
	preirq = OS_RestoreInterrupts(preirq);
	
	// [nakata] Get AP location information from within apinfo
	if( DWC_AC_GetApSpotInfo( apSpotInfo ) )
	{
		apinfo->area = (apSpotInfo[0] >= '0' && apSpotInfo[0] <= '9') ? (DWCApInfoArea)(apSpotInfo[0] - '0') : DWC_APINFO_AREA_UNKNOWN;
		MI_CpuCopy8(&apSpotInfo[1], apinfo->spotinfo, DWC_SIZE_SPOTINFO);
	}
	else
	{
		apinfo->area = DWC_APINFO_AREA_UNKNOWN;
	}
	
	return TRUE;
}
// [nakata] Expanded AP data get function portion ends here

// [nakata] From here is the expanded browser support section

/*---------------------------------------------------------------------------*
  Name:         DWC_EnableHotspot

  Description:  Enables the use of hotspots that the Nintendo Wi-Fi Connection does not support

  Arguments:    None.

  Returns:      None.
 *---------------------------------------------------------------------------*/
void DWC_EnableHotspot(void)
{
	DWC_Netcheck_SetAllow302(TRUE);
}

// [nakata] Expanded browser support section ends here

// [uemura] 2006/05/24 Additions
/*---------------------------------------------------------------------------*
  Name:         DWC_CheckWiFiStation

  Description:  Checks to see if it is a Wi-Fi station.

  Arguments:    ssid: AP SSID to check
                len: SSID length

  Returns:      TRUE: Wi-Fi Station
                FALSE: Not a Wi-Fi Station
 *---------------------------------------------------------------------------*/
BOOL
DWC_CheckWiFiStation( const void *ssid, u16 len )
{
	return DWC_AC_CheckWiFiStation( ssid, len );
}

// [uemura] Ends here

// [nakada] 2006/06/27 Moved from dwc_main.c (to combine duplicate processes).
/*---------------------------------------------------------------------------*
  DCF communication processing update function
  Arguments: None
  Returns: Disconnected when TRUE
  Application: Called every game frame to monitor DCF communications.
 *---------------------------------------------------------------------------*/
BOOL DWC_UpdateConnection( void )
{
    DWC_ProcessInet();

    if ( DWCi_CheckDisconnected() )
    {
        u8 aptype = DWC_AC_GetApType();

        if( aptype == DWC_AC_AP_TYPE_FALSE || aptype > DWC_AC_AP_TYPE_UNKNOWN )
        {
            aptype = DWC_AC_AP_TYPE_UNKNOWN;
        }
        
        DWCi_SetError( DWC_ERROR_DISCONNECTED, -54000-aptype );
        DWC_Printf( DWC_REPORTFLAG_DEBUG, "Detected DCF shutdown.\n" );

        return TRUE;
    }

    return FALSE;
}

/*---------------------------------------------------------------------------*
  DCF communication termination function
  Arguments: None.
  Returns: None.
  Application: This is called when DCF is disconnected. Any required operations will be written here.
 *---------------------------------------------------------------------------*/
void DWC_ForceShutdown( void )
{
    // Functions that can be forcibly called will be called here.
}
// [nakata] Ends here

// [nakata] 2006/11/06 Added function for wrapping internet connection verification process

/*---------------------------------------------------------------------------*
  Internet connection verification function using HTTP (asynchronous)
  Arguments: Time-out time (in milliseconds, with 0 treated as 3000)
  Returns:TRUE  - Success
          FALSE - Failure
  Application: Verifies the Internet connection using HTTP communications.
 *---------------------------------------------------------------------------*/
BOOL DWC_TestInetAsync(int timeout)
{
    if ( stpInetCntl == NULL ) // DWC_InitInet has not been called
    {
        return FALSE;
    }
    else if ( stpInetCntl->state != DWC_CONNECTINET_STATE_CONNECTED ) // DWC_ConnectInetAsync has not succeeded
    {
        return FALSE;
    }

	return DWC_SimpleNetcheckAsync(timeout);
}

/*---------------------------------------------------------------------------*
  Internet connection verification processing function using HTTP
  Arguments: None.
  Returns: None.
  Application: This is called when DCF is disconnected. Any required operations will be written here.
 *---------------------------------------------------------------------------*/
DWCTestInetResult DWC_TestInetProcess(void)
{
	DWCSimpleNetcheckResult result;
	u8 aptype;
	result = DWC_SimpleNetcheckProcess();
	
	switch(result) {
	case DWC_SIMPLENETCHECK_PROCESSING:
		return DWC_TESTINET_OPERATING;
	case DWC_SIMPLENETCHECK_SUCCESS:
		return DWC_TESTINET_CONNECTED;
	case DWC_SIMPLENETCHECK_FAIL:
	case DWC_SIMPLENETCHECK_SYSFAIL:
		aptype = DWC_AC_GetApType();
		if( aptype == DWC_AC_AP_TYPE_FALSE || aptype > DWC_AC_AP_TYPE_UNKNOWN )
			aptype = DWC_AC_AP_TYPE_UNKNOWN;
        DWCi_SetError(DWC_ERROR_DISCONNECTED, -54100-aptype);
			
		return DWC_TESTINET_DISCONNECTED;
	case DWC_SIMPLENETCHECK_NOTINITIALIZED:
		return DWC_TESTINET_NOT_INITIALIZED;
	}
	
	// [nakata] Unexpected operation
	return DWC_TESTINET_DISCONNECTED;
}
// [nakata] Ends here
