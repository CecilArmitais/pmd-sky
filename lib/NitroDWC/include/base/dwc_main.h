/*---------------------------------------------------------------------------*
  Project:  NitroDWC -  - 
  File:     dwc_main.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_main.h,v $
  Revision 1.31  2006/04/27 07:06:09  takayama
  Expanded ingamesn from 10 to 25 characters.

  Revision 1.30  2006/01/23 04:50:43  arakit
  Revised comments to match standardized terminology.

  Revision 1.29  2006/01/17 07:29:17  arakit
  - Changed the return value for DWC_SetConnectionClosedCallback() from void to BOOL, and made the function do nothing and return FALSE before control variables are allocated.


  Revision 1.28  2005/12/21 03:08:54  arakit
  Allowed in-game screen names to be given to the server at login.

  Revision 1.27  2005/11/04 05:57:17  arakit
  Added function description comments.

  Revision 1.26  2005/11/02 02:49:33  arakit
  Adjusted the file's include relationships.

  Revision 1.25  2005/10/28 09:10:20  arakit
  Corrected comments.

  Revision 1.24  2005/10/26 09:06:35  arakit
  Added return values to DWC_LoginAsync(), DWC_ConnectToAnybodyAsync(), DWC_ConnectToFriendsAsync(), DWC_SetupGameServerAsync(), and DWC_ConnectToGameServerAsync().


  Revision 1.23  2005/10/05 05:19:27  arakit
  - Corrected the issue in DWC_UpdateServersAsync() callback where the state was always overwritten by LOGIN.


  Revision 1.22  2005/09/26 05:06:08  arakit
  - Revised so the addFilter string for the SB update is copied into the library.
  - Revised so the key name string for DWC_AddMatchKey*() is also copied into the library.

  Revision 1.21  2005/09/24 12:56:30  arakit
  Fixed the access functions for AID and the number of connections so that only hosts that have completed matchmaking are handled as valid AIDs during server-client matchmaking.


  Revision 1.20  2005/09/21 05:21:26  arakit
  - Made major changes to the close process system, which includes canceling.
  - Created retry and timeout processing for sending commands.
  - Added a matchmaking retry operation for when NAT negotiation fails.
  - Switched all gt2 soft closes to hard closes.
    According to the above change, stopped using DWCi_CloseConnectionsAsync().
  (Note) Sever-client matching will not operate properly.

  Revision 1.19  2005/09/15 00:22:06  arakit
  - Added a return value to DWC_CloseConnectionsAsync().
  - Added a forced connection termination function DWC_CloseConnectionHard(u8 aid) and int DWC_CloseConnectionHardBitmap(u8 aid).


  Revision 1.18  2005/09/13 11:10:56  arakit
  - Corrected an issue where attempting to send data to closed aid will result in data access exception and stop the process.
  - AID bitmap acquisition function   u32 DWC_GetAIDBitmap(void),
    AID specified reliable transfer function   u32 DWC_SendReliableBitmap( u32 bitmap, const void* buffer, int size ),
    AID specified unreliable transfer function   u32 DWC_SendUnreliableBitmap( u32 bitmap, const void* buffer, int size )
    have been prepared.


  Revision 1.17  2005/09/09 10:43:59  arakit
  Made changes so that a DNS error in SB or Persistent will result in a retry.

  Revision 1.16  2005/09/09 09:54:30  arakit
  Made changes so that matching is not performed between different version libraries.

  Revision 1.15  2005/09/08 08:50:24  arakit
  - Changed so that gt2Socket and QR2 start during login.
  - Fixed the bug that issued duplicate aids.

  Revision 1.14  2005/09/05 11:44:16  arakit
  - Originally the isServer argument for DWCConnectionClosedCallback returned TRUE only when the DS itself is the client and the server is closed during the server-client matching. However, this specification was ambiguous. Now, it is changed to return TRUE also when the DS is the server and it is closed. 



  - Fixed the problem with server processing when the client disappeared with server-client matching.

  - Fixed the problem that prevented qr2_shutdown() from being called after closing and cancelling in the server-client type.


  Revision 1.13  2005/09/03 13:03:53  arakit
  Changed the callback functions that took the GameSpy Profile ID as an argument, i.e., DWCMatchedSCCallback, DWCNewClientCallback, and DWCConnectionClosedCallback, so that they return the friend roster index.



  Revision 1.12  2005/08/31 10:29:46  arakit
  Changed the type name of the DWC control structure to DWC_FriendsMatchControl.

  Revision 1.11  2005/08/31 06:04:52  arakit
  Added the DWC_GetLastSocketError() function for getting the last socket error.

  Revision 1.10  2005/08/31 02:10:35  arakit
  Added selection for whether "friend of a friend" will be allowed in friend specified matchmaking.

  Revision 1.9  2005/08/26 08:15:23  arakit
  - Reorganized the checks on ASSERT and module control variables.
  - Changed code so that arguments of the external function DWC_ShutdownFriendsMatch() are not taken.
  Also, made it so this function clears the control variables for each module to NULL.
  - Changed the error processing function and inserted error setting and error checking where necessary.

  Revision 1.8  2005/08/23 13:53:46  arakit
  Made to use MATH_Rand* for random functions.

  Revision 1.7  2005/08/20 07:01:20  sasakit
  Standardized the header include guard format.
  Changed bm/dwc_init.h to bm/dwc_bm_init.h.
  Attached Copyright to the header.
  Name spacing for structures has been made as close to the rule as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_MAIN_H_
#define DWC_MAIN_H_

#ifdef __cplusplus
extern "C" {
#endif

//----------------------------------------------------------------------------
// define
//----------------------------------------------------------------------------
// A switch to ignore a friend registration request error for an already registered friend.
#define DWC_IGNORE_GP_ERROR_ALREADY_BUDDY
    
// Command constants for GP friend messages
//#define DWC_GP_COMMAND_STRING       "DWC_GPCM"  // GP message command identification string
#define DWC_GP_COMMAND_STRING       "GPCM"  // GP message command identification string
#define DWC_GP_COMMAND_MATCH_STRING "MAT"   // Message identification string for matchmaking

#define DWC_DNS_ERROR_RETRY_MAX 5  // Maximum number of retries for DNS errors

// Switch for remote authentication of dummies
//#define DWC_USE_DUMMY_REMOTE_AUTH

// Maximum length (wide char 25 char + "\0\0") of the player name (screen name within the game).
#define DWC_MAX_PLAYER_NAME 26


//----------------------------------------------------------------------------
// enum
//----------------------------------------------------------------------------
// DWC network status enumerator
typedef enum {
    DWC_STATE_INIT = 0,         // Initial state
    DWC_STATE_AVAILABLE_CHECK,  // Checking game availability status
    DWC_STATE_LOGIN,            // Processing login
    DWC_STATE_ONLINE,           // Online status after completion of login
    DWC_STATE_UPDATE_SERVERS,   // Friend roster synchronization in progress
    DWC_STATE_MATCHING,         // matchmaking in progress
    DWC_STATE_CONNECTED,        // Mesh-type network has been configured after matchmaking has been completed
    DWC_STATE_NUM
} DWCState;


//----------------------------------------------------------------------------
// typedef - function
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  Connection close callback type
  Arguments: error: DWC error type
          isLocal : TRUE : Closed by local host, FALSE : Closed by someone else
                   This is set to TRUE even when an unresponsive host is disconnected during matchmaking.
          isServer TRUE: the server-client matchmaking server closed
                         also TRUE when the self is the server and isLocal is TRUE
                   FALSE: Other. Always FALSE if not in server-client matchmaking.

          aid      aid for the player that closed
          index   Friend roster index for player that closed.
                   Set to -1 if the closed player is not a friend.
          param: Parameters for the callback
  Return value: None
 *---------------------------------------------------------------------------*/
typedef void (*DWCConnectionClosedCallback)(DWCError error, BOOL isLocal, BOOL isServer, u8 aid, int index, void* param);


//----------------------------------------------------------------------------
// struct
//----------------------------------------------------------------------------
// FriendsMatch control structure
typedef struct DWCstControl
{
    GT2Socket gt2Socket;   // Pointer to the GT2 socket structure of own host
    GT2ConnectionCallbacks gt2Callbacks;  // gt2 connection callback collection
    int  gt2SendBufSize;   // GT2 socket send buffer size
    int  gt2RecvBufSize;   // GT2 socket receive buffer size

    GPConnection gpObj;    // Pointer to gp connection structure
    DWCUserData* userdata; // Pointer to DWCUserData structure

    DWCState state;        // Network status
    DWCState lastState;    // Previous network state
    u8   aid;              // AID of self (fixed ID within a mesh network)
    u8   ownCloseFlag;     // TRUE: Closed by the game itself, FALSE: Closed by other means
    u16  playerName[DWC_MAX_PLAYER_NAME];  // User's player name that is referenced by other players
    int  profileID;        // User profile ID
    const char* gameName;  // Pointer to the game name received from GameSpy
    const char* secretKey; // Pointer to the secret key received from GameSpy

    DWCLoginCallback         loginCallback;          // Login complete callback
    void *loginParam;          // Parameters for the above callback
    DWCUpdateServersCallback updateServersCallback;  // friend list synchronization complete callback
    void* updateServersParam;  // Parameters for the above callback
    DWCMatchedCallback       matchedCallback;        // peer matchmaking complete callback
    void* matchedParam;        // Parameters for the above callback
    DWCMatchedSCCallback     matchedSCCallback;      // server-client matchmaking complete callback
    void* matchedSCParam;      // Parameters for the above callback
    DWCConnectionClosedCallback closedCallback;      // Close connection callback
    void* closedParam;         // Parameters for the above callback

    DWCLoginControl logcnt;       // login control object
    DWCFriendControl friendcnt;   // friend management object
    DWCMatchControl matchcnt;     // matchmaking control object
    DWCTransportInfo transinfo;   // transport control object
} DWCFriendsMatchControl;

// GT2 connection data structure
typedef struct DWCstConnectionInfo
{
    u8  index;    // Stored connection list index
    u8  aid;      // Unique ID for host
    u16 reserve;  // Reserved
    void* param;  // user data
} DWCConnectionInfo;


//----------------------------------------------------------------------------
// function - external
//----------------------------------------------------------------------------

/*---------------------------------------------------------------------------*
  FriendsMatch Library initialization function
  Argument: dwccnt: Pointer to the FriendsMatch control object
          userdata: Pointer to the user data object
          productID: Product ID received from GameSpy
          gameName      Game name received from GameSpy (NULL termination required)
          secretKey      Secret key received from GameSpy (NULL termination required)
          sendBufSize: Size of send buffer used by DWC_Transport A default of 8 KB is used if zero is specified.
          recvBufSize: Size of receive buffer used by DWC_Transport A default of 8 KB is used if zero is specified.
          friendList    Friend roster (NULL is OK if not used by the game)
          friendListLen: The maximum size of the friend roster (number of entries)
  Return value: None
  Use   : Initializes the FriendsMatch library
 *---------------------------------------------------------------------------*/
extern void DWC_InitFriendsMatch(DWCFriendsMatchControl* dwccnt,
                                 DWCUserData* userdata,
                                 int productID,
                                 const char* gameName,
                                 const char* secretKey,
                                 int sendBufSize,
                                 int recvBufSize,
                                 DWCFriendData friendList[],
                                 int friendListLen);

/*---------------------------------------------------------------------------*
  FriendsMatch Library closing function
  Arguments: None
  Return value: None
  Use   : Exits the FriendsMatch library and frees GameSpySDK heap region
 *---------------------------------------------------------------------------*/
extern void DWC_ShutdownFriendsMatch(void);


/*---------------------------------------------------------------------------*
  FriendsMatch Library communications update function
  Arguments: None
  Return value: None
  Use : Called every game frame, this function updates FriendsMatch Library communication
 *---------------------------------------------------------------------------*/
extern void DWC_ProcessFriendsMatch(void);


/*---------------------------------------------------------------------------*
  Wi-Fi connection login function
  Arguments: ingamesn: Screen name used in the game
          reserved: Past specification returns NULL.
          callback:   callback function for notification of login completion
          param: Parameters for the callback
  Return value: TRUE: Function call completed. Returns callback based on success or failure.
          FALSE: Function should not be called. Callback is not returned.
  Use  : Checks whether the game is available, performs remote authentication, and connects to the GP server
 *---------------------------------------------------------------------------*/
// [arakit] main 051025
extern BOOL DWC_LoginAsync(const u16*  ingamesn,
                           const char* reserved,
                           DWCLoginCallback callback,
                           void* param);


/*---------------------------------------------------------------------------*
  Friend roster synchronization function
  Function: playerName: User's player name that is referenced by other players
                        -> The past specification. The set value will be ignored in the current version.
          updateCallback: Friend roster synchronization completion callback
          updateParam: Parameters for the above callback
          statusCallback     Callback for notification of changes in friend status
          statusParam: Parameters for the above callback
          deleteCallback     Friend roster delete callback
          deleteParam: Parameters for the above callback
  Return value: TRUE: Function call completed. Returns callback based on success or failure.
          FALSE: Function should not be called. Callback is not returned.
  Use: Performs synchronization between the friend roster in GP server (Buddy List) and the local friend roster after login completion.

 *---------------------------------------------------------------------------*/
extern BOOL DWC_UpdateServersAsync(const char* playerName,
                                   DWCUpdateServersCallback updateCallback,
                                   void* updateParam,
                                   DWCFriendStatusCallback statusCallback,
                                   void* statusParam,
                                   DWCDeleteFriendListCallback deleteCallback,
                                   void* deleteParam);


/*---------------------------------------------------------------------------*
  Friend unspecified peer-matchmaking start function
  Arguments: numEntry:  Requested number of entries for the network (including self)
          addFilter       Matchmaking condition string to be added by the game
                          Pass NULL if not adding any conditions.
                          Conditions can be written in standard SQL format.
                          Currently, the maximum specifiable character string length is 127 characters, and the debug build will check for character overruns.

                          This character string is copied and stored within the library.
          matchedCallback: Callback when matchmaking is complete
          matchedParam: Parameters for the above callback
          evalCallback: Player evaluation callback
          evalParam: Parameters for the above callback
  Return value: TRUE: Function call completed. Matchmaking result comes back in callback.
          FALSE: Function should not be called. Callback is not returned.
  Use: Creates a mesh-type network based on the number of players without specifying friends
 *---------------------------------------------------------------------------*/
// [arakit] main 051025
extern BOOL DWC_ConnectToAnybodyAsync(u8  numEntry,
                                      const char* addFilter,
                                      DWCMatchedCallback matchedCallback,
                                      void* matchedParam,
                                      DWCEvalPlayerCallback evalCallback,
                                      void* evalParam);


/*---------------------------------------------------------------------------*
  Friend specified peer-matchmaking start function
  Arguments: friendIdxList: Connection requested friend index list.
                           If NULL, the entire friend roster will be the target of connection request.
          friendIdxListLen: Connection request friend index list length
          numEntry:  Requested number of entries for the network (including self)
          distantFriend: TRUE: Allows connection by friends of a friend, FALSE: Such connections are not allowed
          matchedCallback: Callback when matchmaking is complete
          matchedParam: Parameters for the above callback
          evalCallback: Player evaluation callback
          evalParam: Parameters for the above callback
  Return value: TRUE: Function call completed. Matchmaking result comes back in callback.
          FALSE: Function should not be called. Callback is not returned.
  Use: Specify friends for connection to create a mesh-type network.
 *---------------------------------------------------------------------------*/
// [arakit] main 051025
extern BOOL DWC_ConnectToFriendsAsync(const u8 friendIdxList[],
                                      int friendIdxListLen,
                                      u8  numEntry,
                                      BOOL distantFriend,
                                      DWCMatchedCallback matchedCallback,
                                      void* matchedParam,
                                      DWCEvalPlayerCallback evalCallback,
                                      void* evalParam);


/*---------------------------------------------------------------------------*
  Server-client matchmaking server startup function
  Arguments: maxEntry:  Maximum number of entries (including self)
          matchedCallback   Connection completion callback Called every time a client is connected.
          matchedParam: Parameters for the above callback
          newClientCallback: New client connection notification callback
          newClientParam: Parameters for the above callback
  Return value: TRUE: Function call completed. Matchmaking result comes back in callback.
          FALSE: Function should not be called. Callback is not returned.
  Use: Sets up a server, and performs connection/disconnection operation when there is a request from the client.

 *---------------------------------------------------------------------------*/
// [arakit] main 051025 051027
extern BOOL DWC_SetupGameServer(u8  maxEntry,
                                DWCMatchedSCCallback matchedCallback,
                                void* matchedParam,
                                DWCNewClientCallback newClientCallback,
                                void* newClientParam);

// The function name was changed to reflect its action more accurately. The old name  (DWC_SetupGameServersAsync()) can still be used.
#define DWC_SetupGameServerAsync DWC_SetupGameServer
// [arakit] main 051027


/*---------------------------------------------------------------------------*
  Server-client matchmaking client startup function
  Arguments: serverIndex: Friend roster index for the connection target server
          matchedCallback   Connection completion callback Called every time a client is connected.
          matchedParam: Parameters for the above callback
          newClientCallback: New client connection notification callback
          newClientParam: Parameters for the above callback
  Return value: TRUE: Function call completed. Matchmaking result comes back in callback.
          FALSE: Function should not be called. Callback is not returned.
  Use: Connects to a target server specified by a friend roster index.
          Also, if a new client attempt to connect to the server, it performs a connection with that client.

 *---------------------------------------------------------------------------*/
// [arakit] main 051025
extern BOOL DWC_ConnectToGameServerAsync(int serverIndex,
                                         DWCMatchedSCCallback matchedCallback,
                                         void* matchedParam,
                                         DWCNewClientCallback newClientCallback,
                                         void* newClientParam);


/*---------------------------------------------------------------------------*
  Connection close callback setup function
  Arguments: callback: The callback that is called each time a connection is closed.
          param: Parameters for the above callback
  Return values: TRUE: registration succeeded
          FALSE: FriendsMatch library was not running, and the registration failed
  Use  : Sets the callback for closing connections
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SetConnectionClosedCallback(DWCConnectionClosedCallback callback, void* param);


/*---------------------------------------------------------------------------*
  Function for force-closing all connections
  Arguments: None
  Return values: Succeeded if zero or greater, failed if negative
          0: Execute close.
          1 : Although close processing was performed, the callback is not called because the number of connected hosts is 0.
             Only for servers performing server-client matchmaking.
          -1: Connection is not complete, or did not perform close because error was generated.
  Use: Closes all current connections.
          The close process completes within this function. Before leaving this function, a callback function specified by DWC_SetConnectionClosedCallback() is called each time a connection is closed. Nintendo Wi-Fi Connection will be left in login state.



          Other hosts are also notified of this close.
          If there are no connected hosts in the server-client matchmaking server, only the close operation is performed, and a callback will not be called.

 *---------------------------------------------------------------------------*/
extern int  DWC_CloseAllConnectionsHard(void);


/*---------------------------------------------------------------------------*
  Connection force close function
  Argument : aid  The AID of the host to be closed.
  Return values: 0: Started close.
          -1: Connection is not complete, or did not perform close because error was generated.
          -2 : Did nothing because the specified AID is already closed.
  Use : Forcibly closes the connection with the specified AID.
          The close process completes within this function. Before leaving this function, a callback function specified by DWC_SetConnectionClosedCallback() is called. Nintendo Wi-Fi Connection will be left in login state.


          Other hosts are also notified of this close.

          Use only to handle abnormal situations such as connection closing on hosts unable to communicate, such as due to powering down.
 *---------------------------------------------------------------------------*/
extern int  DWC_CloseConnectionHard(u8 aid);


/*---------------------------------------------------------------------------*
  Bitmap specified forced connection close function
  Argument : bitmap  Pointer to the AID bitmap for hosts to be closed.
                 Sets the successfully closed AID bits and returns the result.
                 Always lower the bit for self, even if it is set.
  Return values: 0: Start close. A callback is called every time a close operation is completed.
          -1: Connection is not complete, or did not perform close because error was generated.
          -2 : Did nothing since all AIDs are already closed.
  Use : Forcibly closes the connection with the specified AID.
          The close process completes within this function. Before leaving this function, a callback function specified by DWC_SetConnectionClosedCallback() is called. Nintendo Wi-Fi Connection will be left in login state.


          Other hosts are also notified of this close.

          Use only to handle abnormal situations such as connection closing on hosts unable to communicate, such as due to powering down.
 *---------------------------------------------------------------------------*/
extern int  DWC_CloseConnectionHardBitmap(u32* bitmap);


/*---------------------------------------------------------------------------*
  Connection host count acquisition function
  Arguments: None
  Return values: Number of hosts making up the network (including this one).
          Returns 0 when offline.
  Use : This function returns the number of hosts on a mesh-type network.
 *---------------------------------------------------------------------------*/
extern int DWC_GetNumConnectionHost(void);


/*---------------------------------------------------------------------------*
  User AID acquisition function
  Arguments: None
  Return value: AID of self
  Use: Returns the AID of self (unique host ID used in the mesh network).
 *---------------------------------------------------------------------------*/
extern u8  DWC_GetMyAID(void);


/*---------------------------------------------------------------------------*
  Connected host AID list acquisition function
  Argument: aidList: Pointer to the AID list
  Return value: The AID list length (including self)
  Application: Gets a pointer to the AID list (does not copy)
          The AID list is filled, in order, with currently enabled AIDs. The number of instances represents the number of hosts currently connected, including this host.

 *---------------------------------------------------------------------------*/
extern int DWC_GetAIDList(u8** aidList);


/*---------------------------------------------------------------------------*
  Connected host AID bitmap acquisition function
  Arguments: None
  Return value: AID bitmap. Returns 0 when offline.
  Use : Gets the AID bitmap for currently connected hosts.
 *---------------------------------------------------------------------------*/
extern u32 DWC_GetAIDBitmap(void);


/*---------------------------------------------------------------------------*
  AID validity determination function
  Argument: aid: AID
  Return values: TRUE: The AID is valid, FALSE: AID invalid
  Use : This function checks whether or not the specified AID is valid (whether or not it is connected to this host).
          Returns FALSE if your own AID was specified.
          AID of a newly connected client (when matchmaking) will be judged invalid.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_IsValidAID(u8 aid);


/*---------------------------------------------------------------------------*
  FriendsMatch library status acquisition function
  Arguments: None
  Return value : DWCState type enumerator
  Use: Obtains the processing state of the FriendsMatch library.
 *---------------------------------------------------------------------------*/
extern DWCState DWC_GetState(void);


/*---------------------------------------------------------------------------*
  Socket error acquisition function
  Arguments: None
  Return value: GT2 socket error type
  Use : Gets the socket error type in the GameSpy gt2 SDK
 *---------------------------------------------------------------------------*/
extern int DWC_GetLastSocketError(void);


/*---------------------------------------------------------------------------*
  Function for closing all connections (obsolete function)
  Arguments: None
  Return values: Succeeded if zero or greater, failed if negative
          0: Execute close. Callback is called when the close process completes.
          1 : Although close processing was performed, the callback is not called because the number of connected hosts is 0.
             Only for servers performing server-client matchmaking.
          -1: Connection is not complete, or did not perform close because error was generated.
  Use: Closes all current connections.
          A callback function specified by DWC_SetConnectionClosedCallback() is called each time a connection is closed. Nintendo Wi-Fi Connection will be left in login state.


          Other hosts are also notified of this close.

          If there are no connected hosts in the server-client matchmaking server, only the close operation is performed, and a callback will not be called.
          -> Use DWC_CloseAllConnectionsHard().
 *---------------------------------------------------------------------------*/
extern int DWC_CloseConnectionsAsync(void);


//----------------------------------------------------------------------------
// function - internal
//----------------------------------------------------------------------------
extern GT2Result DWCi_GT2Startup(void);


extern GT2Connection DWCi_GetGT2Connection(u8 aid);


extern u8  DWCi_GetConnectionAID(GT2Connection connection);


extern u8  DWCi_GetConnectionIndex(GT2Connection connection);


extern void* DWCi_GetConnectionUserData(GT2Connection connection);


extern int  DWCi_GT2GetConnectionListIdx(void);


extern void DWCi_ClearGT2ConnectionList(void);


extern GT2Connection* DWCi_GetGT2ConnectionByIdx(int index);


extern GT2Connection* DWCi_GetGT2ConnectionByProfileID(int profileID, int numHost);


extern DWCConnectionInfo* DWCi_GetConnectionInfoByIdx(int index);


extern BOOL DWCi_IsValidAID(u8 aid);


extern void DWCi_ResetMyAID(void);


#ifdef __cplusplus
}
#endif


#endif // DWC_MAIN_H_
