/*---------------------------------------------------------------------------*
  Project:  NitroDWC -  - 
  File:     dwc_friend.h

  Copyright 2005-2009 Nintendo. All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law. They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.
 *---------------------------------------------------------------------------*/
#ifndef DWC_FRIEND_H_
#define DWC_FRIEND_H_


#ifdef __cplusplus
extern "C" {
#endif

//----------------------------------------------------------------------------
// Defines
//----------------------------------------------------------------------------
// Maximum string length for GameSpy Status (including NULL termination). 256 characters.
#define DWC_FRIEND_STATUS_STRING_LEN DWC_GS_STATUS_STRING_LEN
#define DWC_GS_STATUS_STRING_LEN GP_LOCATION_STRING_LEN

// This flag indicates save/load of Persistent data under DWC control
#define DWC_PERS_KEY_ID_MASK         0x80000000
#define DWC_PERS_KEY_ID_PLAYER_NAME  (DWC_PERS_KEY_ID_MASK | 0x01)

// Calling interval for gpProcess() in msec
#define DWC_GP_PROCESS_INTERVAL      300

// Number of calls to make to gpProcess() until friend roster synchronization starts
#define DWC_FRIEND_UPDATE_WAIT_COUNT 7    // 300x7 = 2.1 seconds

// Number of GP keep-alive transfer gpProcess() calls.
#define DWC_GP_KEEP_ALIVE_COUNT      256  // 300x256 = 76.8 seconds

// Key string to be set for the statusString of gpStatus (must be three characters)
#define DWC_GP_SSTR_KEY_MATCH_VERSION    "VER"  // Matchmaking protocol version
#define DWC_GP_SSTR_KEY_MATCH_FRIEND_NUM "FME"  // Desired number of connections when performing friend specified peer matchmaking
#define DWC_GP_SSTR_KEY_DISTANT_FRIEND   "MDF"  // Whether friends of friends should be allowed during friend specified peer matchmaking
#define DWC_GP_SSTR_KEY_MATCH_SC_MAX     "SCM"  // the maximum number of connections for server-client matchmaking
#define DWC_GP_SSTR_KEY_MATCH_SC_NUM     "SCN"  // the current number of connections for server-client matchmaking

// A status value that indicates that the status for gpStatus will not be changed.
#define DWC_GP_STATUS_NO_CHANGE -1

    
//----------------------------------------------------------------------------
// enum
//----------------------------------------------------------------------------
// Friend's communication status (GPEnum Status + α redefined for use)
enum {
    DWC_STATUS_OFFLINE = 0,    // Offline
    DWC_STATUS_ONLINE,         // Online (already logged onto GP server)
    DWC_STATUS_PLAYING,        // During game play
    DWC_STATUS_MATCH_ANYBODY,  // Friend unspecified peer-matchmaking in progress
    DWC_STATUS_MATCH_FRIEND,   // friend specified peer matchmaking in progress
    DWC_STATUS_MATCH_SC_CL,    // client during server-client matchmaking
    DWC_STATUS_MATCH_SC_SV,    // server during server-client matchmaking
    DWC_STATUS_NUM
};
    
// Friend management processing status
typedef enum {
    DWC_FRIEND_STATE_INIT = 0,      // Initial state
    DWC_FRIEND_STATE_PERS_LOGIN,    // Performing persistent server login and friend list synchronization
    DWC_FRIEND_STATE_LOGON,         // After Persistent server login
    DWC_FRIEND_STATE_NUM
} DWCFriendState;

// Synchronization state of local friend roster and GP friend roster
enum {
    DWC_BUDDY_UPDATE_STATE_WAIT = 0,  // Waiting for completion of friend roster download
    DWC_BUDDY_UPDATE_STATE_CHECK,     // Checking the friend roster
    DWC_BUDDY_UPDATE_STATE_PSEARCH,   // Performing profile search
    DWC_BUDDY_UPDATE_STATE_COMPLETE,  // Friend roster synchronization complete
    DWC_BUDDY_UPDATE_STATE_NUM
};

// Persistent server login state
enum {
    DWC_PERS_STATE_INIT = 0,   // Initial state
    DWC_PERS_STATE_LOGIN,      // Logging in
    DWC_PERS_STATE_CONNECTED,  // Connection state
    DWC_PERS_STATE_NUM
};


//----------------------------------------------------------------------------
// typedef - function
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  Friend roster synchronization callback type
  Arguments  :error: DWC error type
          isChanged : TRUE : The friend roster has been re-written during synchronization,
                    FALSE : The friend roster has not been re-written
          param: Parameters for the callback
  Returns:None.
 *---------------------------------------------------------------------------*/
typedef void (*DWCUpdateServersCallback)(DWCError error, BOOL isChanged, void* param);

/*---------------------------------------------------------------------------*
  Callback type for notification of changes in friend status
  Arguments  :index:          Friend roster index for the friend whose status has changed
          status : Friend status. Enumerator for DWC_STATUS_*.
          statusString : GameSpy status string defined by the game.
                       Maximum string length is 255 character + NULL terminator.
          param: Parameters for the callback
  Returns:None.
 *---------------------------------------------------------------------------*/
typedef void (*DWCFriendStatusCallback)(int index, u8 status, const char* statusString, void* param);

/*---------------------------------------------------------------------------*
  Friend roster delete callback type
  Arguments  :deletedIndex: Friend roster index of the friend that was deleted
          srcIndex : Friend roster index determined to have the same friend data
          param: Parameters for the callback
  Returns:None.
  Called when the same friend data was found in the friend roster during DWC_UpdateServersAsync processing, and that data was deleted by the library.
  
 *---------------------------------------------------------------------------*/
typedef void (*DWCDeleteFriendListCallback)(int deletedIndex, int srcIndex, void* param);

/*---------------------------------------------------------------------------*
  Callback for establishing friends
  Arguments  :index: Friend roster index for a friend with whom a friendship has been established on the GP server
          param: Parameters for the callback
  Returns:None.
 *---------------------------------------------------------------------------*/
typedef void (*DWCBuddyFriendCallback)(int index, void* param);

/*---------------------------------------------------------------------------*
  data storage server/login callback type
  Arguments  :error: DWC error type
          param: Parameters for the callback
  Returns:None.
 *---------------------------------------------------------------------------*/
typedef void (*DWCStorageLoginCallback)(DWCError error, void* param);

/*---------------------------------------------------------------------------*
  Save completion callback type for a data storage server
  Arguments  :success: TRUE: Save succeeded, FALSE: Save failed
          isPublic : TRUE : Saved data is public data, FALSE : Saved data is private data
          param: Parameters for the callback
  Returns:None.
 *---------------------------------------------------------------------------*/
typedef void (*DWCSaveToServerCallback)(BOOL success, BOOL isPublic, void* param);

/*---------------------------------------------------------------------------*
  Data storage server load complete callback type
  Arguments  :success: TRUE : Load succeeded, FALSE : Load failed
          index: Friend roster index of the holder of load source data.
                    If self, or if friend was no longer friend by the time the load was finished, -1.
          data : Data that was loaded (string representing the key/value pair)
          len : Length of load data
          param: Parameters for the callback
  Returns:None.
  success is FALSE if the key specified in the load function does not exist, or if another person tries to read a key that was saved using the DWC_SavePrivateDataAsync function.
  
 *---------------------------------------------------------------------------*/
typedef void (*DWCLoadFromServerCallback)(BOOL success, int index, char* data, int len, void* param);


//----------------------------------------------------------------------------
// struct
//----------------------------------------------------------------------------
// Union for friend roster
#define DWC_FRIEND_DATA_SIZE 16  // Friend roster size (in bytes) (no longer used)
typedef union DWCunFriendDataOld
{
    u8  mpFriendKey[DWC_FRIEND_DATA_SIZE];  // MP friend exchange key
    struct {
        int id;                             // Profile ID (unencoded state)
        u8  pad[DWC_FRIEND_DATA_SIZE-sizeof(int)];  // Padding
    } profile;
    u8  flags[DWC_FRIEND_DATA_SIZE];  // For accessing flags (the upper 2 bits of [15] are flags)
} DWCFriendDataOld;

typedef struct DWCstFriendControl
{
    DWCFriendState state;    // Friend management processing status
        
    GPConnection* pGpObj;    // Pointer to the gp connection structure pointer
    u32 gpProcessCount;      // gpProcess() call count
    OSTick lastGpProcess;    // The time at which the last gpProcess was called
        
    int friendListLen;       // Maximum length of friend roster
    DWCFriendData* friendList;  // Friend roster

    u8  buddyUpdateIdx;      // Index during synchronous processing of the friend roster
    u8  friendListChanged;   // 1: There has been a change to the friend roster, 0: No change
    u8  buddyUpdateState;    // Friend roster synchronization state Defined using DWC_BUDDY_UPDATE_STATE_* enumerator.
    vu8 svUpdateComplete;    // Friend roster synchronization completion flag Synchronization complete at 2
    u32 persCallbackLevel;   // Number of callback waits for Persistent data save/load
    int profileID;           // Own Profile ID
    const u16* playerName;   // Pointer to this user's player name that will be seen by other users

    DWCUpdateServersCallback updateCallback;     // Friend roster synchronization completion callback
    void* updateParam;       // Parameter for the above callback
    DWCFriendStatusCallback statusCallback;      // Callback for notification of changes to friend status
    void* statusParam;       // Parameter for the above callback
    DWCDeleteFriendListCallback deleteCallback;  // Friend roster delete callback
    void* deleteParam;       // Parameter for the above callback
    DWCBuddyFriendCallback buddyCallback;        // Friendship establishment callback
    void* buddyParam;        // Parameter for the above callback
    DWCStorageLoginCallback persLoginCallback;   // Persistent server login completion notification callback
    void* persLoginParam;    // Parameter for the above callback
    DWCSaveToServerCallback saveCallback;        // Persistent server save callback
    DWCLoadFromServerCallback loadCallback;      // Persistent server load callback
    
    GPProfile *reverseBuddies; // Pointer for gpGetReverseBuddiesList
    
} DWCFriendControl;


//----------------------------------------------------------------------------
// Function - external
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  Function for getting friend communication status
  Arguments  :friendData: pointer to friend information
          statusString   Pointer to the start address of memory used to store the GameSpy status string defined by the game.
                       Strings are not copied if NULL has been passed.
                       Maximum string length is 255 character + NULL terminator.
  Returns:Communication status enum value (dwc_friend.h DWC_STATUS_*).
          If called when this user is offline, only DWC_STATUS_OFFLINE will be returned.
          Even if the other party is not yet registered in the GP friend roster, DWC_STATUS_OFFLINE is returned.
          
  Application  :Get the communication status of the specified friend from the local cache.
    　　　 Communications are not performed.
          The GP server will make notification each time the communication state of the friend is changed.
          However, if power is cut unexpectedly during communication, the previous state persists for several minutes.
 *---------------------------------------------------------------------------*/
extern u8   DWC_GetFriendStatus(const DWCFriendData* friendData, char* statusString);


/*---------------------------------------------------------------------------*
  Friend communication state acquisition function (for server-client matchmaking games)
  Arguments  :friendData: pointer to friend information
          maxEntry     The maximum number of connections when the friend is on the server-client matchmaking server.
                       
                       Pointer to start address of storage. Gets nothing if NULL is passed.
          numEntry     The current number of connections when the friend is on the server-client matchmaking server.
                       
                       Pointer to start address of storage. Gets nothing if NULL is passed.
          statusString   Pointer to the start address of memory used to store the GameSpy status string defined by the game.
                       Strings are not copied if NULL has been passed.
                       Maximum string length is 255 character + NULL terminator.
  Returns:Communication status enum value (dwc_friend.h DWC_STATUS_*).
          If called when this user is offline, only DWC_STATUS_OFFLINE will be returned.
          Even if the other party is not yet registered in the GP friend roster, DWC_STATUS_OFFLINE is returned.
          
  Application  :Get the communication status of the specified friend from the local cache.
    　　　 Communications are not performed.
          The GP server will make notification each time the communication state of the friend is changed.
          However, if power is cut unexpectedly during communication, the previous state persists for several minutes.
 *---------------------------------------------------------------------------*/
extern u8   DWC_GetFriendStatusSC(const DWCFriendData* friendData, u8* maxEntry, u8* numEntry, char* statusString);


/*---------------------------------------------------------------------------*
  Function for getting the friend communication status (statusData version)
  Arguments  :friendData: pointer to friend information
          statusData Pointer to the start address used to store GameSpy status data defined by the game.
                     String not copied if NULL has been passed.
          size: Pointer to the address used to store GameSpy status data length defined by the game.
                     -1 is stored here in the case of invalid data.
  Returns:Communication status enum value (dwc_friend.h DWC_STATUS_*).
          If called when this user is offline, only DWC_STATUS_OFFLINE will be returned.
          Even if the other party is not yet registered in the GP friend roster, DWC_STATUS_OFFLINE is returned.
          
  Application  :Get the communication status of the specified friend from the local cache.
    　　　 Communications are not performed.
          The GP server will make notification each time the communication state of the friend is changed.
          However, if power is cut unexpectedly during communication, the previous state persists for several minutes.
          If returns is DWC_STATUS_OFFLINE, the function returns without setting any values, other than setting *size = -1.
          
 *---------------------------------------------------------------------------*/
extern u8 DWC_GetFriendStatusData(const DWCFriendData* friendData, char* statusData, int* size);


/*---------------------------------------------------------------------------*
  Function for getting the friend communication status (server-client matchmaking game statusData version)
  Arguments  :friendData: pointer to friend information
          maxEntry     The maximum number of connections when the friend is on the server-client matchmaking server.
                     
                     Pointer to start address of storage. Gets nothing if NULL is passed.
          numEntry     The current number of connections when the friend is on the server-client matchmaking server.
                     
                     Pointer to start address of storage. Gets nothing if NULL is passed.
          statusData: Pointer to the start address of memory used to store the GameSpy status string defined by the game.
                     Strings are not copied if NULL has been passed.
          size: Pointer to the address used to store GameSpy status data length defined by the game.
                     -1 is stored here in the case of invalid data.
  Returns:Communication status enum value (dwc_friend.h DWC_STATUS_*).
          If called when this user is offline, only DWC_STATUS_OFFLINE will be returned.
          Even if the other party is not yet registered in the GP friend roster, DWC_STATUS_OFFLINE is returned.
          
  Application  :Get the communication status of the specified friend from the local cache.
    　　　 Communications are not performed.
          The GP server will make notification each time the communication state of the friend is changed.
          However, if power is cut unexpectedly during communication, the previous state persists for several minutes.
          If the return value is DWC_STATUS_OFFLINE, the function returns without setting any values, other than setting *size = -1.
          
 *---------------------------------------------------------------------------*/
extern u8 DWC_GetFriendStatusDataSC(const DWCFriendData* friendData, u8* maxEntry, u8* numEntry, char* statusData, int* size);


/*---------------------------------------------------------------------------*
  Function for getting number of friends
  Arguments  :friendList: friend roster
          friendListLen: The maximum size of the friend roster (number of entries)
  Returns:the number of friends registered to the friend roster
  Application  :Accesses the local friend roster and returns the number of registered friends. Communications are not performed.
 *---------------------------------------------------------------------------*/
extern int  DWC_GetNumFriend(const DWCFriendData friendList[], int friendListLen);


/*---------------------------------------------------------------------------*
  Function for setting the GameSpy Status string
  Arguments  :statusString String to be set as GameSpy's Status. 255 characters + NULL terminator.
  Returns:TRUE: Setting was successful.
          FALSE: Setting failed such as happens prior to login
  Application  :Sets the string to use as GameSpy Status for this player.
          The set string can be gotten from other hosts using the DWC_GetFriendStatus function.
          
          '/' and '\\' are used by the library as special identifier strings and must not be used inside text strings.
          
          The set string is cleared when the DWC_ShutdownFriendsMatch is called.
          
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SetOwnStatusString(const char* statusString);


/*---------------------------------------------------------------------------*
  Function for getting the GameSpy Status string
  Arguments  :statusString Pointer to the start address of memory used to store the GameSpy Status string. 255 characters + NULL terminator.
  Returns:TRUE: Retrieval succeeded, FALSE: Retrieval failed such as happens prior to login
  Application  :Gets the current GameSpy Status string for this user.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_GetOwnStatusString(char* statusString);


/*---------------------------------------------------------------------------*
  Function for setting GameSpy Status data
  Arguments  :statusData  Pointer to the binary data set as GameSpy Status.
          size: Size of binary data Up to 189 bytes.
  Returns:TRUE: Setting was successful.
          FALSE: Set failed such as happens prior to login and when capacity is exceeded
  Application  :Converts binary data to text representing base-64 and sets to the local GameSpy Status. 
          
          The set data can be obtained by other hosts using the DWC_GetFriendStatusData function.
          
          The set data is cleared if the DWC_ShutdownFriendsMatch function is called.
          
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SetOwnStatusData(const char* statusData, u32 size);


/*---------------------------------------------------------------------------*
  Function for getting GameSpy Status data
  Arguments  :statusData Pointer to start address of memory used to store GameSpy Status data
  Returns:-1: Failed due to login incomplete or other reasons 
          Non-negative integer: Size of binary data retrieved
  Application  :Gets the current GameSpy Status data for this user.
          Only the binary data size is retrieved if NULL is passed for the argument statusData.
 *---------------------------------------------------------------------------*/
extern int DWC_GetOwnStatusData(char* statusData);


/*---------------------------------------------------------------------------*
  [obsolete functions]
  To maintain compatibility, the old function was kept as an in-line function.
 *---------------------------------------------------------------------------*/
inline BOOL DWC_SetGsStatusString(const char* statusString)
{
    return DWC_SetOwnStatusString( statusString );
}
inline BOOL DWC_GetGsStatusString(char* statusString)
{
    return DWC_GetOwnStatusString( statusString );
}
inline BOOL DWC_SetGsStatusData(const char* statusData, u32 size)
{
    return DWC_SetOwnStatusData( statusData, size );
}
inline int DWC_GetGsStatusData(char* statusData)
{
    return DWC_GetOwnStatusData( statusData );
}

/*---------------------------------------------------------------------------*
  Function for getting friend roster editable status
  Arguments  :None.
  Returns:TRUE: Friend roster may be edited, FALSE: Friend roster may not be edited.
  Application  :Check whether or not the time is good to edit the friend roster.
          The return values used here are enabled until DWC_ProcessFriendsMatch() is called again.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_CanChangeFriendList(void);


/*---------------------------------------------------------------------------*
  Friend data complete deletion function
  Arguments  :friendData: pointer to friend information
  Returns:None.
  Application  :Friend data is cleared to zero and all friend relationships are removed from the GP server.
 *---------------------------------------------------------------------------*/
extern void DWC_DeleteBuddyFriendData(DWCFriendData* friendData);


/*---------------------------------------------------------------------------*
  Friend establishment callback registration function
  Arguments  :callback Callback for establishing friends
          param: Parameters for the callback
  Returns:TRUE: Registration succeeded
          FALSE: FriendsMatch library was not running, and the registration failed
  Application  :This function registers the callback function to be used when friends registered on the local friend roster are also recognized on the GP server as friends at times other than when DWC_UpdateServersAsync() is being called.
          
          
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SetBuddyFriendCallback(DWCBuddyFriendCallback callback, void* param);


/*---------------------------------------------------------------------------*
  Friend status change notification callback registration function
  Arguments  :callback  the friend status change notification callback
          param    callback parameters. If NULL is passed, nothing is set.
                   The default value for callback parameters is NULL.
  Returns:TRUE: Registration succeeded
          FALSE: FriendsMatch library was not running, and the registration failed
  Application  :Registers the callback that sends a notification when friend communication status changes.
          Although registration normally occurs in the DWC_UpdateServersAsync function, this function can be used to get friend status without using the DWC_UpdateServersAsync function.
          
          
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SetFriendStatusCallback(DWCFriendStatusCallback callback, void* param);


/*---------------------------------------------------------------------------*
  Base 64 encoding function
  Arguments  :src    pointer to conversion data
          srclen: length of conversion data
          dst    pointer to buffer storing converted data.
                 When NULL is specified, only the largest needed buffer size is returned.
          dstlen: the size of the buffer for the converted data (string length)
  Returns:-1:     Conversion failed. The needed converted buffer size exceeded that of dstlen.
          Other values: Length of the converted string
  Application  :Encodes the provided data in Base64, and outputs a char-type string
 *---------------------------------------------------------------------------*/
extern int DWC_Base64Encode(const char *src, const u32 srclen, char *dst, const u32 dstlen);


/*---------------------------------------------------------------------------*
  Base 64 decoding function
  Arguments  :src    pointer to base 64 data
          srclen Base64 data length (string length)
          dst    pointer to buffer storing converted data.
                 When NULL is specified, only the largest needed buffer size is returned.
          dstlen  the size of the buffer for the converted data
  Returns:-1:     Conversion failed. The needed converted buffer size exceeded that of dstlen.
          Other values: size of converted data
  Application  :Decodes the provided data from Base64, and outputs char-type data
 *---------------------------------------------------------------------------*/
extern int DWC_Base64Decode(const char *src, const u32 srclen, char *dst, const u32 dstlen);


/*---------------------------------------------------------------------------*
  Function to login to data storage server
  Arguments  :callback: the login completed notification callback
          param: Parameters for the callback
  Returns:TRUE: Start login. Returns callback based on success or failure.
          FALSE: Did not start login because it is before DWC_LoginAsync() is complete and after login was completed.
                and after login was completed. Callback is not returned.
  Application  :Logs in to GameSpy data storage server.
          If not logged in, cannot save to or load from the data storage server.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_LoginToStorageServerAsync(DWCStorageLoginCallback callback, void* param);


/*---------------------------------------------------------------------------*
  Function to log out of data storage server
  Arguments  :None.
  Returns:None.
  Application  :For logging out of GameSpy data storage server and the control object is freed.
          
          Even if this function is not called, if DWC_ShutdownFriendsMatch() is called, the logout process is performed.
          
 *---------------------------------------------------------------------------*/
extern void DWC_LogoutFromStorageServer(void);


/*---------------------------------------------------------------------------*
  Function for registering the callback functions to use to notify that data storage server save/load operations are complete
  Arguments  :saveCallback:  Callback for notifying that save is complete
          loadCallback:  Callback for notifying that load is complete
  Returns:TRUE: Registration succeeded
          FALSE: FriendsMatch library was not running, and the registration failed
  Application  :Registers the callbacks called when save/load operations to the data storage server are complete.
           
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SetStorageServerCallback(DWCSaveToServerCallback saveCallback,
                                         DWCLoadFromServerCallback loadCallback);


/*---------------------------------------------------------------------------*
  Data storage server Public data save function
  Arguments  :keyvalues: Pointer to the data base string (value of key/value)
          param: Parameters for the callback
  Returns:TRUE: Save has started, FALSE: Either offline or save not possible during communication error
  Application  :Save data that anybody can access to the data storage server.
          Data to be saved must be represented by a string consisting of a key/value pair with NULL termination.
          (Written using '\\' as a delimiter such as the example "\\name\\mario\\stage\\3".
          It is possible to save multiple key/value pairs at once such as with this example.)
          The callback function is called once the data has been set.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SavePublicDataAsync(char* keyvalues, void* param);


/*---------------------------------------------------------------------------*
  Data storage server Private data save function
  Arguments  :keyvalues:  Pointer to the data save text string (key/value value) to be saved
          param: Parameters for the callback
  Returns:TRUE: Save has started, FALSE: Either offline or save not possible during communication error
  Application  :Save data that can be accessed by the user of this console only to the data storage server.
          Data to be saved must be represented by a string consisting of a key/value pair with NULL termination.
          (Written using '\\' as a delimiter such as the example "\\name\\mario\\stage\\3".
          It is possible to save multiple key/value pairs at once such as with this example.)
          The callback function is called once the data has been set.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_SavePrivateDataAsync(char* keyvalues, void* param);


/*---------------------------------------------------------------------------*
  Function for loading one's own public data from the data storage server
  Arguments  :keys:  Pointer to the key text string of data to be loaded
          param: Parameters for the callback
  Returns:TRUE: Load has started, FALSE: Either offline or load not possible during communication error
  Application  :Loads public data from the data storage server.
          Data to be loaded must be a text string specified by key and have NULL termination.
          (Written using '\\' as a delimiter such as with the example "\\name\\mario\\stage\\3".
          It is possible to load multiple keys at once such as with this example.)
          The callback function is called once the data has been loaded.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_LoadOwnPublicDataAsync(char* keys, void* param);


/*---------------------------------------------------------------------------*
  Function for loading one's own private data from the data storage server
  Arguments  :keys:  Pointer to the key text string of data to be loaded
          param: Parameters for the callback
  Returns:TRUE: Load has started, FALSE: Either offline or load not possible during communication error
  Application  :Loads private data from the data storage server.
          Data to be loaded must be a text string specified by key and have NULL termination.
          (Written using '\\' as a delimiter such as with the example "\\name\\mario\\stage\\3".
          It is possible to load multiple keys at once such as with this example.)
          The callback function is called once the data has been loaded.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_LoadOwnPrivateDataAsync(char* keys, void* param);


/*---------------------------------------------------------------------------*
  Function for loading one's own data from the data storage server (obsolete function)
  Arguments  :keys:  Pointer to the key text string of data to be loaded
          param: Parameters for the callback
  Returns:TRUE: Load has started, FALSE: Either offline or load not possible during communication error
  Application  :Loads data from the data storage server.
          Data to be loaded must be a text string specified by key and have NULL termination.
          (Written using '\\' as a delimiter such as with the example "\\name\\mario\\stage\\3".
          It is possible to load multiple keys at once such as with this example.)
          The callback function is called once the data has been loaded.
          -> a function with the same content has been renamed as DWC_LoadOwnPrivateDataAsync().
 *---------------------------------------------------------------------------*/
#define DWC_LoadOwnDataAsync DWC_LoadOwnPrivateDataAsync


/*---------------------------------------------------------------------------*
  Function for loading individual public data from the data storage server
  Arguments  :keys:  Pointer to the key text string of data to be loaded
          index:  Friend roster index for the user to be loaded
          param: Parameters for the callback
  Returns:TRUE: loading has begun.
          FALSE: Load impossible because this user is offline, the other party is not a friend, or has a communication error.
  Application  :Loads public data from the data storage server.
          Data to be loaded must be a text string specified by key and have NULL termination.
          (Written using '\\' as a delimiter such as with the example "\\name\\mario\\stage\\3".
          It is possible to load multiple keys at once such as with this example.)
          The callback function is called once the data has been loaded.
 *---------------------------------------------------------------------------*/
extern BOOL DWC_LoadOthersDataAsync(char* keys, int index, void* param);


//----------------------------------------------------------------------------
// Function - internal
//---------------------------------------------------------------------------
extern void DWCi_FriendInit(DWCFriendControl* friendcnt,
                            GPConnection* pGpObj,
                            const u16* playerName,
                            DWCFriendData* friendList,
                            int friendListLen);


extern void DWCi_FriendProcess(void);


extern void DWCi_UpdateServersAsync(const char* authToken,
                                    const char* partnerChallenge,
                                    DWCUpdateServersCallback updateCallback,
                                    void* updateParam,
                                    DWCFriendStatusCallback statusCallback,
                                    void* statusParam,
                                    DWCDeleteFriendListCallback deleteCallback,
                                    void* deleteParam);


extern void DWCi_StopFriendProcess(DWCError error, int errorCode);


extern void DWCi_GPRecvBuddyRequestCallback(GPConnection* connection,
                                            GPRecvBuddyRequestArg* arg,
                                            void* param);

extern void DWCi_GPRecvBuddyAuthCallback(GPConnection* connection,
                                         GPRecvBuddyAuthArg* arg,
                                         void* param );


extern void DWCi_GPRecvBuddyStatusCallback(GPConnection* connection,
                                           GPRecvBuddyStatusArg* arg,
                                           void* param);


extern DWCFriendData* DWCi_GetFriendList(void);


extern int  DWCi_GetFriendListLen(void);


extern int  DWCi_GetProfileIDFromList(int index);


extern int DWCi_GetFriendListIndex(int profileID);


extern void DWCi_InitGPProcessCount(void);


extern GPResult DWCi_SetGPStatus(int status, const char* statusString, const char* locationString);


extern BOOL DWCi_GetGPStatus(int* status, char* statusString, char* locationString);


extern void DWCi_CallBuddyFriendCallback(int index);


extern void DWCi_ShutdownFriend(void);


extern void DWCi_BeginCloseStatsConnection  ( void );
extern void DWCi_EndCloseStatsConnection    ( void );


#ifdef __cplusplus
}
#endif


#endif // DWC_FRIEND_H_
