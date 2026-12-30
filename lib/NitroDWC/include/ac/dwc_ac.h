/*---------------------------------------------------------------------------*
  Project:  NitroDWC - ac - dwc_ac
  File:     dwc_ac.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  Revision 1.5  2005/08/20 07:01:18  sasakit
  Format of header include guards has been unified.
  Changed to bm/dwc_init.h -> bm/dwc_bm_init.h
  Added a copyright to the header.
  Namespacing for structures has been made as close to the rules as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files.


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_AC_H_
#define DWC_AC_H_

#ifdef __cplusplus
extern "C" {
#endif

/*---------------------------------------------------------------------------*
 *	Project		: Wi-Fi Connection
 *	Description	: Header for library for automatically connecting to network
 *	File		: dwc_ac.h
 *	Version		: 0.0
 *	Author		: Uemura
 *---------------------------------------------------------------------------*/

/*---------------------------------------------------------------------------*
 *	Definitions
 *---------------------------------------------------------------------------*/
// Status during automatic connection (the value returned by DWC_AC_GetStatus)
enum{
	// Comment must be displayed for errors of -10000 or more
	// -2xxxx   Error code during NetCheck, usually authentication-type error
	// -5xxxx  Error code during AC and NetCheck; error indicates connection failed (for details, see description below)
	// The xxxx part of -5xxxx represents the type of connection destination that was closest to connecting to the internet and an error number.
	// The first two digits represent the error number while the last two digits represent the type of connection destination.
	// First Two Digits    Last Two Digits    Error
	// 00      XX     Communications have been cut.
	// 00      99     Cannot find AP beacon.
	// 10      99     AP beacon found, but SSID does not match.
	// 11      XX     WEP key incorrect, mode different.
	// 12      XX     Limit on number of AP connections exceeded.
	// 13      XX     Cannot connect to AP.
	// 20      XX     DHCP error.
	// 21      XX     Name cannot be resolved. DNS Error.
	// 22      XX     Cannot connect to Internet 1 (due to HTTP response other than 200 or 302 or Timeout during Test Blacklist Site).
	// 23      XX     Cannot connect to Internet 2 (due to HTTP response other than 200 or Timeout or CAinvalid during call Account Creates).
	// 30      XX     Cannot connect to Internet 3 (due to hot spot error: HTTPExcluding200, Timeout, or CAinvalid during Post203HTML and SSID to NAS).
	// 31      XX     Cannot connect to Internet 4 (due to hot spot error: Timeout, CAinvalid during Postto Hotspot Auth Server (HTTPS)).
	// 32      XX     Cannot connect to Internet 5 (due to hot spot error: HTTP302 during second Test Blacklist site).

	// The following are program errors:
	DWC_AC_STATE_ERROR_FATAL            = -10,				// Error: A fatal error occurred during wireless communication.
	DWC_AC_STATE_ERROR_START_UP,							// Error: Start connection (WCM_StartupAsyc) failed.
	DWC_AC_STATE_ERROR_SOCKET_START,						// Error: Socket start (SOC_Startup) failed.
	DWC_AC_STATE_ERROR_NETCHECK_CREATE,						// Error: Connection test (DWC_Netcheck_Create) failed to start.
	DWC_AC_STATE_ERROR_IRREGULAR,							// Error: Occurs when the return value of WCM_GetPhase was "WCM_PHASE_IRREGULAR".

	// The following are statuses in DWC_AC_Process:
	DWC_AC_STATE_NULL                   = 0,				// Initial state
	DWC_AC_STATE_SEARCH,									// Searching
	DWC_AC_STATE_CONNECT,									// Connecting to AP
	DWC_AC_STATE_TEST,										// Checking connection to the Internet
	DWC_AC_STATE_RETRY,										// Reconnected to another AP
	DWC_AC_STATE_COMPLETE									// Connection complete
};

// Type of access point (the value returned by DWC_AC_GetApType)
enum{
    DWC_AC_AP_TYPE_USER1,                                       // Connection target 1
    DWC_AC_AP_TYPE_USER2,                                       // Connection target 2
    DWC_AC_AP_TYPE_USER3,                                       // Connection target 3
    DWC_AC_AP_TYPE_USB,                                         // Nintendo Wi-Fi USB Connector
    DWC_AC_AP_TYPE_SHOP,                                        // Nintendo Wi-Fi Station
    DWC_AC_AP_TYPE_FREESPOT,                                    // FREESPOT
    DWC_AC_AP_TYPE_WAYPORT,                                     // Wayport (North American HotSpot)
    DWC_AC_AP_TYPE_NINTENDOWFC,                                 // (Reserved)
    DWC_AC_AP_TYPE_NINTENDOSPOT,                                // Nintendo Spot (the old Nintendo Zone)
    DWC_AC_AP_TYPE_NINTENDOZONE = DWC_AC_AP_TYPE_NINTENDOSPOT,  // Nintendo Zone
    DWC_AC_AP_TYPE_UNKNOWN = 99,                                // Unknown (not used as a return value)
    DWC_AC_AP_TYPE_FALSE = 0xff                                 // Get failed
};

// Buffer size for WDS
#define	DWC_WDS_SSID_BUF_SIZE				32
#define AP_ID_LENGTH 10
#define DWC_WDS_WEPKEY_BUF_SIZE             32

// State for WDS
typedef enum
{
    DWC_WDS_STATE_IDLE      = 0,
    DWC_WDS_STATE_PROCESS   = 1,
    DWC_WDS_STATE_COMPLETED = 2, // AP data was available.
    DWC_WDS_STATE_FAILED    = 3, // Not available.
    DWC_WDS_STATE_ERROR     = 4,
    DWC_WDS_STATE_CANCEL    = 5  // DWC_CleanupInetAsync() was called during WDS processing, so shutdown is in progress
} DWCWDSState;


/*---------------------------------------------------------------------------*
 *	Structure definitions
 *---------------------------------------------------------------------------*/
typedef struct tagDWCACOption{								// Option settings for AC
	u8          connectType;								// Specifies the type of the connection target (0: Unspecified, 1 through 8: Connection target specified).
	u8          skipNetCheck;								// Skip NetCheck (1: No check, 0: Check)
} DWCACOption;

typedef struct tagDWCACConfig{								// Config for DWC_AC function group 
	void*       (* alloc )( u32 name, s32 size );			// Pointer to alloc function
	void        (* free  )( u32 name, void *ptr, s32 size );// Pointer to free function
	u8          dmaNo;										// ÇOÅ`ÇR
	u8          powerMode;									// 1: ACTIVE, 0: SAVE
	DWCACOption option;										// Option Settings
} DWCACConfig;

typedef struct tagDWCWDSData{
    u8          ssid[ DWC_WDS_SSID_BUF_SIZE ];
    u8          wep[ DWC_WDS_WEPKEY_BUF_SIZE ];
    int         wepMode;
    char        apnum[10];
} DWCWDSData;

/*---------------------------------------------------------------------------*
 *	Function Definitions
 *---------------------------------------------------------------------------*/
/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_Create
 * Description	: Initialization function. Allocates memory and initializes DWC_AC and WCM.
 * Arguments	: *config - Config data for DWC_AC
 * Returns		: BOOL   - TRUE  : Succeeded
 *				:          FALSE : Failed
 *---------------------------------------------------------------------------*/
BOOL DWC_AC_Create( DWCACConfig *config );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_Process
 * Description	: Main function for automatic connections
 *				: Call each frame until non-zero value is returned.
 * Arguments	: None.
 * Returns		: int -  0 : Processing
 *				:        1 : Connection complete
 *				:        2 : Connection complete, however multiple SSIDs for the same name have been discovered (limited to user-specified APs)
 *				:       -1 : Error occurred
 *---------------------------------------------------------------------------*/
int  DWC_AC_Process( void );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_GetStatus
 * Description	: Gets the DWC_AC library status during automatic connection
 * Arguments	: None.
 * Returns		: int - Positive value: Current processing information
 *				:       Negative value: Error details
 *---------------------------------------------------------------------------*/
int  DWC_AC_GetStatus( void );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_GetApType
 * Description	: Gets type of AP that has been connected to.
 *				: Get unsuccessful until after DWC_AC_Process has succeeded.
 * Arguments	: None.
 * Returns		: u8 - 0 to 7: Type of AP that has been connected to
 *				:        0xff : Get failed
 *---------------------------------------------------------------------------*/
u8   DWC_AC_GetApType( void );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_GetApSpotInfo
 * Description	: Gets location information for AP that has been connected to.
 *				: Get unsuccessful until after DWC_AC_Process has succeeded.
 * Arguments	: *apSpotInfo - buffer that stores the information (10 bytes needed)
 * Returns		: BOOL   - TRUE  : Succeeded
 *				:               FALSE: Failed
 *---------------------------------------------------------------------------*/
BOOL DWC_AC_GetApSpotInfo( u8 *apSpotInfo );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_Destroy
 * Description	: Exit function. Closes the connection and deallocates the buffers.
 *				: Be sure to call every frame until TRUE results.
 * Arguments	: None.
 * Returns		: BOOL   - TRUE  : Succeeded
 *				:        FALSE: Failed
 *---------------------------------------------------------------------------*/
BOOL DWC_AC_Destroy( void );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_SetSpecifyAp
 * Description	: Carries out connection settings for specified AP.
 * Arguments	: * ssid - SSID for connection AP
 *              : * wep - WEP key for connection AP
 *              : wepMode - WEP key mode
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWC_AC_SetSpecifyAp( const void *ssid, const void *wep, int wepMode );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_SetSpecifyApEx
 * Description	: Performs connection settings (with location information) for specified AP.
 * Arguments	: * ssid - SSID for connection AP
 *              : * wep - WEP key for connection AP
 *              : wepMode - WEP key mode
 *              : apSpotInfo   - the ten-character AP location information (specify NULL if not needed)
 *              :                Read out as a fixed 10 bytes.
 *              : overrideType - type of connection target to be overwritten
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWC_AC_SetSpecifyApEx( const void *ssid, const void *wep, int wepMode, const char *apSpotInfo, int overrideType );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_CheckWiFiStation
 * Description	: Uses an AP SSID to confirm whether it is a Wi-Fi station.
 * Arguments	: * ssid - SSID for AP being scanned
 *              : len   - SSID length
 * Returns		: BOOL   - TRUE  : Succeeded
 *				:         FALSE: Failed
 *---------------------------------------------------------------------------*/
BOOL DWC_AC_CheckWiFiStation( const void *ssid, u16 len );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_StartupGetWDSInfo
 * Description	: Initialization (related to getting information needed for a Nintendo Zone connection)
 * Arguments	: DWCWDSData
 *              : BOOL
 * Returns		: BOOL   - TRUE  : Succeeded
 *				:         FALSE: Failed
 *---------------------------------------------------------------------------*/
BOOL DWC_AC_StartupGetWDSInfo( DWCWDSData* nspotInfo, BOOL blink );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_ProcessGetWDSInfo
 * Description	: Advances processing (related to getting information needed for a Nintendo Zone connection)
 * Arguments	: 
 *              : 
 * Returns		: DWCWDSResult
 *---------------------------------------------------------------------------*/
DWCWDSState DWC_AC_ProcessGetWDSInfo( void );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_CleanupGetWDSInfo
 * Description	: Deallocation (related to getting information needed for a Nintendo Zone connection)
 * Arguments	: 
 *              : 
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWC_AC_CleanupGetWDSInfo( void );

/*---------------------------------------------------------------------------*
 * Name			: DWC_AC_CancelGetWDSInfo
 * Description	: Stop scanning using WDS.
 * Arguments	: 
 *              : 
 * Returns		: None.
 *---------------------------------------------------------------------------*/
void DWC_AC_CancelGetWDSInfo( void );



#ifdef __cplusplus
}
#endif


#endif // DWC_AC_H_
