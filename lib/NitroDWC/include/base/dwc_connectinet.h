/*---------------------------------------------------------------------------*
  Project:  NitroDWC - base - dwc_connectinet
  File:     dwc_connectinet.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_connectinet.h,v $
  Revision 1.24  2007/03/02 06:26:59  nakata
  Added DWC_APINFO_AREA_KOR.

  Revision 1.23  2006/11/17 06:30:07  nakata
  Changed names of constants related to TestInet.

  Revision 1.22  2006/11/07 04:59:30  nakata
  Added DWC_TestInet system.

  Revision 1.21  2006/06/27 06:43:56  nakata
  Added a DCF monitor function for where there is no FriendsMatch library.

  Revision 1.20  2006/05/25 23:54:11  uemura
  Added the DWC_CheckWiFiStation function.

  Revision 1.19  2006/04/17 07:33:34  nakata
  Added the DWC_EnableHotSpot function, which configures hotspots for browsers.

  Revision 1.18  2006/03/09 08:05:52  uemura
  Changed argument type for DWC_SetConnectApType from int to DWCApInfoType.

  Revision 1.17  2006/03/09 07:35:13  nakata
  Deleted spotinfo from DWCApInfo; changed related portions.

  Revision 1.16  2006/03/09 06:07:41  uemura
  Fixed the bug where value could not be accurately determined when a hexadecimal 0 was used in the WEP argument for DWC_DebugConnectInetAsync.
  Changed so that WEPMODE is passed to the arguments.

  Revision 1.15  2006/03/09 02:50:37  uemura
  Fixed comments.

  Revision 1.14  2006/03/09 02:27:17  uemura
  Added DWC_SetConnectApType and DWC_DebugConnectInetAsync.
  Added these two functions so they can be used with the dwc_connect_inet_sample compile switch.

  Revision 1.13  2006/02/23 08:21:47  nakata
  Changed the names of the constants associated with DWCApInfo.

  Revision 1.12  2006/02/23 06:58:04  nakata
  Changed the type of DWCApinfo.bssid from char to unsigned char.

  Revision 1.11  2006/02/23 02:55:40  nakata
  Added documentation related to DWC_GetApInfo function.

  Revision 1.10  2006/02/23 00:53:54  nakata
  Added the function getting AP data, DWC_GetApInfo, to dwc_connectinet.c.
  Suppressed unneeded debug messages in dwc_sample.

  Revision 1.9  2005/10/06 07:39:38  sasakit
  Made specifications so that feature for lowering the priority level of thread can be adjusted externally when calculating powers for SSL.

  Revision 1.8  2005/10/01 10:57:00  sasakit
  Made changes so that DISCONNECTED does not result even when DWC_ProcessInet() is called from within DWC_CleanupInetAsync().

  Revision 1.7  2005/09/17 00:31:18  sasakit
  Added function for getting the number of dropped UDP packets.

  Revision 1.6  2005/09/14 01:55:31  sasakit
  Organized processing for disconnecting from the AP.
  Added DWC_GetLinkLevel().

  Revision 1.5  2005/09/07 07:13:55  sasakit
  Incorporated state machine for strictly calling DWC_AC functions.

  Revision 1.4  2005/09/06 09:12:38  sasakit
  Added error processing for ConnectInet.

  Revision 1.3  2005/08/31 04:13:43  sasakit
  Added function for switching servers.

  Revision 1.2  2005/08/20 07:01:19  sasakit
  Format of header include guards has been unified.
  Changed to bm/dwc_init.h -> bm/dwc_bm_init.h
  Added a copyright to the header.
  Namespacing for structures has been made as close to the rules as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files.


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_CONNECTINET_H_
#define DWC_CONNECTINET_H_

#include <ac/dwc_ac.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct DWCstInetControl
{
    volatile int ac_state;
    u16  state;
    u16  online;
    u16  dmaNo;
    u16  powerMode;
    
    u8            wontExecuteWDS;  // Flag that indicates whether to cancel the phase that attempts to connect to Nintendo Zone [masuda]
    DWCWDSState   processWDSstate; // WDS processing state
    DWCWDSData    nspotInfo;       // Variable for holding the ssid, wep, wepmode, and apnum obtained using WDS

#ifndef SDK_FINALROM
    int  connectType;
#endif  // SDK_FINALROM
} DWCInetControl;

typedef enum
{
    DWC_CONNECTINET_STATE_NOT_INITIALIZED = 0,
    DWC_CONNECTINET_STATE_IDLE,
    DWC_CONNECTINET_STATE_OPERATING,
    DWC_CONNECTINET_STATE_OPERATED,
    DWC_CONNECTINET_STATE_CONNECTED,
    DWC_CONNECTINET_STATE_DISCONNECTING,
    DWC_CONNECTINET_STATE_DISCONNECTED,
    DWC_CONNECTINET_STATE_ERROR,
    DWC_CONNECTINET_STATE_FATAL_ERROR,

    DWC_CONNECTINET_STATE_LAST
} DWCInetResult;

typedef enum
{
    DWC_CONNECTINET_AUTH_TEST,
    DWC_CONNECTINET_AUTH_DEVELOP,
    DWC_CONNECTINET_AUTH_RELEASE,
    DWC_CONNECTINET_AUTH_LAST
} DWCInetAuthType;

// [nakata] from here is the expanded AP data get function

// area code
typedef enum {
	DWC_APINFO_AREA_JPN = 0,
	DWC_APINFO_AREA_USA,
	DWC_APINFO_AREA_EUR,
	DWC_APINFO_AREA_AUS,
    DWC_APINFO_AREA_KOR,
	DWC_APINFO_AREA_UNKNOWN = 0xff
} DWCApInfoArea;

// Access point types
typedef enum {
    DWC_APINFO_TYPE_USER0,                                          // Connection target 1
    DWC_APINFO_TYPE_USER1,                                          // Connection target 2
    DWC_APINFO_TYPE_USER2,                                          // Connection target 3
    DWC_APINFO_TYPE_USB,                                            // Nintendo Wi-Fi USB Connector
    DWC_APINFO_TYPE_SHOP,                                           // Nintendo Wi-Fi Station
    DWC_APINFO_TYPE_FREESPOT,                                       // FREESPOT
    DWC_APINFO_TYPE_WAYPORT,                                        // Wayport (North American HotSpot)
    DWC_APINFO_TYPE_OTHER,                                          // (Old Nintendo WFC)
    DWC_APINFO_TYPE_NINTENDOWFC = DWC_APINFO_TYPE_OTHER,            // (Reserved)
    DWC_APINFO_TYPE_NINTENDOSPOT,                                   // Nintendo Spot (the old Nintendo Zone)
    DWC_APINFO_TYPE_NINTENDOZONE = DWC_APINFO_TYPE_NINTENDOSPOT,    // Nintendo Zone
    DWC_APINFO_TYPE_UNKNOWN = 99                                    // (Unknown)
} DWCApInfoType;

// Length of the location data for a Nintendo Wi-Fi Station or Nintendo Zone
#define DWC_SIZE_SPOTINFO   9

// Structure that stores information on the connected AP using the DWC_GetApInfo function
typedef struct DWCstApInfo
{
	DWCApInfoType		aptype;
	DWCApInfoArea		area;
	char				spotinfo[DWC_SIZE_SPOTINFO+1];
	char				essid[WM_SIZE_SSID+1];
	u8 					bssid[WM_SIZE_BSSID];
} DWCApInfo;

BOOL DWC_GetApInfo(DWCApInfo *apinfo);
// [nakata] expanded AP data get function portion ends here

// [nakata] from here is the expanded browser support section
void DWC_EnableHotspot(void);
// [nakata] expanded browser support section ends here

// [uemura] 2006/05/24 Additions
BOOL DWC_CheckWiFiStation( const void *ssid, u16 len );
// [uemura] ends here

typedef void* (* DWCACAlloc )( u32 name, s32 size );				// Pointer to alloc function
typedef void  (* DWCACFree  )( u32 name, void *ptr, s32 size );		// Pointer to free function

extern void  DWC_InitInetEx( DWCInetControl* inetCntl, u16 dmaNo, u16 powerMode, u16 ssl_priority );
extern void  DWC_InitInet( DWCInetControl* inetCntl );
extern void  DWC_SetAuthServer( DWCInetAuthType type );

extern void  DWC_ConnectInetAsync( void );
extern void  DWC_DebugConnectInetAsync( const void *ssid, const void *wep, int wepMode );
extern void  DWC_DebugConnectInetExAsync( const void *ssid, const void *wep, int wepMode, const char *apSpotInfo, int overrideType );

extern BOOL  DWC_CheckInet( void );

extern void  DWC_ProcessInet( void );

extern DWCInetResult DWC_GetInetStatus( void );

extern void  DWC_CleanupInet( void );
extern BOOL  DWC_CleanupInetAsync( void );

extern BOOL  DWCi_CheckDisconnected( void );
extern WMLinkLevel DWC_GetLinkLevel( void );
extern int   DWC_GetUdpPacketDropNum( void );

// [nakata] 06/06/27 moved from dwc_main.c
extern void DWC_ForceShutdown( void );
extern BOOL DWC_UpdateConnection( void );
// [nakata] ends here

// [nakata] 2006/11/06 Added function for wrapping internet connection verification process
typedef enum
{
    DWC_TESTINET_NOT_INITIALIZED = 0,
    DWC_TESTINET_OPERATING,
    DWC_TESTINET_CONNECTED,
    DWC_TESTINET_DISCONNECTED
} DWCTestInetResult;

BOOL DWC_TestInetAsync(int timeout);
DWCTestInetResult DWC_TestInetProcess(void);
// [nakata] ends here

#ifndef SDK_FINALROM
void         DWC_SetConnectApType( DWCApInfoType type );
#else
#define      DWC_SetConnectApType( type )       ((void)0)
#endif


#ifdef __cplusplus
}
#endif


#endif // DWC_CONNECTINET_H_
