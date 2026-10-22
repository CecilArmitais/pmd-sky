#include <nitro.h>
#include <base/dwc_base_gamespy.h>
#include <common/gsAvailable.h>
#include <natneg/natneg.h>
#include <gstats/gpersist.h>

#include <base/dwc_report.h>
#include <base/dwc_account.h>
#include <base/dwc_error.h>
#include <base/dwc_connectinet.h>
#include <base/dwc_login.h>
#include <base/dwc_friend.h>
#include <base/dwc_match.h>
#include <base/dwc_transport.h>
#include <base/dwc_common.h>
#include <base/dwc_main.h>


//----------------------------------------------------------------------------
// define
//----------------------------------------------------------------------------


//----------------------------------------------------------------------------
// variable
//----------------------------------------------------------------------------
// Pointer to FriendsMatch control object
static DWCFriendsMatchControl* stpDwcCnt = NULL;

static int stLastSocketError = 0;  // Last socket error number generated

// gt2 connection list
// [todo]
// Make changes so that the list will be of game specified size, as with InfoList.
static GT2Connection stGt2ConnectionList[DWC_MAX_CONNECTIONS];
// gt2 connection data list
static DWCConnectionInfo stConnectionInfoList[DWC_MAX_CONNECTIONS];


//----------------------------------------------------------------------------
// prototype
//----------------------------------------------------------------------------
static BOOL DWCs_UpdateConnection( void );
static void DWCs_ForceShutdown( void );

static void DWCi_SetState(DWCState state);

static int  DWCi_DeleteAID(u8 aid);
static u32  DWCi_GetAIDBitmapFromList(u8* aidList, int aidListLen);

static GPResult DWCi_HandleGPError(GPResult result);
static GT2Result DWCi_HandleGT2Error(GT2Result result);

static void DWCi_LoginCallback(DWCError error, int profileID, void *param);
static void DWCi_UpdateServersCallback(DWCError error, BOOL isChanged, void* param);
static void DWCi_MatchedCallback(DWCError error, BOOL cancel, BOOL self, BOOL isServer, int profileID, void* param);

static void DWCi_GPErrorCallback(GPConnection* pconnection, GPErrorArg* arg, void* param);
static void DWCi_GPRecvBuddyMessageCallback(GPConnection* pconnection, GPRecvBuddyMessageArg* arg, void* param);

static void DWCi_GT2ReceivedCallback(GT2Connection connection, GT2Byte* message, int len, GT2Bool reliable);
static void DWCi_GT2ClosedCallback(GT2Connection connection, GT2CloseReason reason);
static void DWCi_GT2PingCallback(GT2Connection connection, int latency);
static void DWCi_GT2SocketErrorCallback(GT2Socket socket);


//----------------------------------------------------------------------------
// function - external
//----------------------------------------------------------------------------

/*---------------------------------------------------------------------------*
  FriendsMatch Library initialization function
  Arguments    : dwccnt         Pointer to the FriendsMatch control object
                 userdata       Pointer to the user data object
                 productID      Product ID received from GameSpy
                 gameName       Game name received from GameSpy (NULL termination required)
                 secretKey      Secret key received from GameSpy (NULL termination required)
                 sendBufSize    Size of send buffer used by DWC_Transport A default of 8 KB is used if zero is specified.
                 recvBufSize    Size of receive buffer used by DWC_Transport A default of 8 KB is used if zero is specified.
                 friendList     Friend roster (NULL is OK if not used by the game)
                 friendListLen  The maximum size of the friend roster (number of entries)
  Return value : None
  Use          : Initializes the FriendsMatch library
 *---------------------------------------------------------------------------*/
void DWC_InitFriendsMatch(DWCFriendsMatchControl* dwccnt,
              DWCUserData* userdata,
              int productID,
              const char* gameName,
              const char* secretKey,
              int sendBufSize,
              int recvBufSize,
              DWCFriendData friendList[],
              int friendListLen)
{
    u32 cpySize;

    SDK_ASSERT(dwccnt);
    SDK_ASSERT(gameName);
    SDK_ASSERT(secretKey);
    SDK_ASSERT(friendListLen <= DWC_MAX_MATCH_IDX_LIST);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_InitFriendsMatch() was called!!\n");

    stpDwcCnt = dwccnt;  // Set a pointer to the control structure

    DWC_ClearError();  // Clear errors up to this point

    stpDwcCnt->gt2Socket              = NULL;
    stpDwcCnt->gt2Callbacks.connected = DWCi_GT2ConnectedCallback;  // Defined by dwc_match.c
    stpDwcCnt->gt2Callbacks.received  = DWCi_GT2ReceivedCallback;
    stpDwcCnt->gt2Callbacks.closed    = DWCi_GT2ClosedCallback;
    stpDwcCnt->gt2Callbacks.ping      = DWCi_GT2PingCallback;
    stpDwcCnt->gt2SendBufSize         = sendBufSize ? sendBufSize : 8*1024;
    stpDwcCnt->gt2RecvBufSize         = recvBufSize ? recvBufSize : 8*1024;

    stpDwcCnt->gpObj            = NULL;
    stpDwcCnt->userdata         = userdata;

    stpDwcCnt->state            = DWC_STATE_INIT;
    stpDwcCnt->lastState        = DWC_STATE_INIT;
    stpDwcCnt->aid              = 0;
    stpDwcCnt->ownCloseFlag     = FALSE;
    stpDwcCnt->profileID        = 0;
    stpDwcCnt->gameName         = gcd_gamename;    // Store a pointer to stats variable
    stpDwcCnt->secretKey        = gcd_secret_key;  // Store a pointer to stats variable

    stpDwcCnt->loginCallback         = NULL;
    stpDwcCnt->loginParam            = NULL;
    stpDwcCnt->updateServersCallback = NULL;
    stpDwcCnt->updateServersParam    = NULL;
    stpDwcCnt->matchedCallback       = NULL;
    stpDwcCnt->matchedParam          = NULL;
    stpDwcCnt->matchedSCCallback     = NULL;
    stpDwcCnt->matchedSCParam        = NULL;
    stpDwcCnt->closedCallback        = NULL;
    stpDwcCnt->closedParam           = NULL;

    // Initializes the gt2 connection list and g2 connection data list
    DWCi_ClearGT2ConnectionList();

    // Initialization of the login control structure
    DWCi_LoginInit(&stpDwcCnt->logcnt, userdata, &stpDwcCnt->gpObj, productID, userdata->gamecode, stpDwcCnt->playerName, DWCi_LoginCallback, NULL);

    // Initialization of the friend management structure
    DWCi_FriendInit(&stpDwcCnt->friendcnt, &stpDwcCnt->gpObj, stpDwcCnt->playerName, friendList, friendListLen);

    // Matchmaking control structure initialization
    DWCi_MatchInit(&stpDwcCnt->matchcnt, &stpDwcCnt->gpObj,
                   &stpDwcCnt->gt2Socket, &stpDwcCnt->gt2Callbacks,
                   gcd_gamename, gcd_secret_key,
                   friendList, friendListLen);

    // Transport control structure initialization
    DWCi_InitTransport(&stpDwcCnt->transinfo);

    // Set global variable for GameSpy persistent SDK (gcd_gamename, gcd_secret_key)
    cpySize = strlen(gameName) < sizeof(gcd_gamename) ? strlen(gameName) : sizeof(gcd_gamename)-1;
    MI_CpuCopy8(gameName, gcd_gamename, cpySize);
    gcd_gamename[cpySize] = '\0';
    
    cpySize = strlen(secretKey) < sizeof(gcd_secret_key) ? strlen(secretKey) : sizeof(gcd_secret_key)-1;
    MI_CpuCopy8(secretKey, gcd_secret_key, cpySize);
    gcd_secret_key[cpySize] = '\0';
}


/*---------------------------------------------------------------------------*
  FriendsMatch Library closing function
  Arguments    : None
  Return value : None
  Use          : Exits the FriendsMatch library and frees GameSpySDK heap region
 *---------------------------------------------------------------------------*/
void DWC_ShutdownFriendsMatch(void)
{

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG,
               "!!DWC_ShutdownFriendsMatch() was called!! stpDwcCnt = 0x%x\n",
               stpDwcCnt);

    if (!stpDwcCnt) return;

    // GP status is put offline
    // -> Sending close inside gpDestroy() (this is sent immediately) will have the same effect
    //if (stpDwcCnt->gpObj){
    //    (void)DWCi_SetGPStatus(DWC_STATUS_OFFLINE, "", "");
    //    (void)gpProcess(&stpDwcCnt->gpObj);  // up to GP server
    //}

    // Release QR2 object
    // Since qr2_shutdown() will be sent, call it before gt2CloseSocket()
    if (stpDwcCnt->matchcnt.qr2Obj){
        qr2_shutdown(stpDwcCnt->matchcnt.qr2Obj);
        stpDwcCnt->matchcnt.qr2Obj = NULL;  // Must be manually cleared to NULL!
    }
#ifdef DWC_QR2_ALIVE_DURING_MATCHING
    stpDwcCnt->matchcnt.qr2ShutdownFlag = 0;  // Clear QR2 shutdown flag
#endif

    // Releases SB object
    if (stpDwcCnt->matchcnt.sbObj){
        ServerBrowserFree(stpDwcCnt->matchcnt.sbObj);
        stpDwcCnt->matchcnt.sbObj = NULL;  // Must be manually cleared to NULL!
    }

    // Releases negotiation list
    DWCi_NNFreeNegotiateList();

    // Free persistent objects
    DWCi_BeginCloseStatsConnection();
    CloseStatsConnection();  
    DWCi_EndCloseStatsConnection();

    // Releases GP objects
    // [todo]
    // Although this also exhibits problems when called from within a callback, it must be released
    if (stpDwcCnt->gpObj){
         // A final send error may be generated when WCM is disconnected. A memory leak will occur when this happens.
        (void)gpSetCallback(&stpDwcCnt->gpObj, GP_ERROR, (GPCallback)NULL, NULL);
        (void)gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_MESSAGE, (GPCallback)NULL, NULL);
        (void)gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_REQUEST, (GPCallback)NULL, NULL);
        (void)gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_STATUS, (GPCallback)NULL, NULL);
        (void)gpProcess(&stpDwcCnt->gpObj); // Release the memory backlog.
        gpDestroy(&stpDwcCnt->gpObj);
        stpDwcCnt->gpObj = NULL;
    }

    // Shutdown each module (mainly clears control objects)
    DWCi_ShutdownLogin();
    DWCi_ShutdownFriend();
    DWCi_ShutdownMatch();
    DWCi_ShutdownTransport();

    // Releases GT2 socket
    // [todo]
    // Check whether a lack of objects may result in any halts when the function is called within the callback.

    if (stpDwcCnt->gt2Socket){
        gt2CloseSocket(stpDwcCnt->gt2Socket);
        stpDwcCnt->gt2Socket = NULL;  // Must be manually cleared to NULL!
    }

#ifdef GSI_MEM_MANAGED
    gsMemMgrDestroy();  // Releases GameSpy heap memory and heap manager
#endif

    stpDwcCnt = NULL;  // Clear FriendsMatch control objects
    
    // Initialize parameters
    //DWC_InitFriendsMatch(dwccnt, dwccnt->userdata, dwccnt->logcnt.productID, dwccnt->gameName,
    //                     dwccnt->secretKey, dwccnt->gt2SendBufSize,
    //                     dwccnt->gt2RecvBufSize, NULL, NULL);
}


/*---------------------------------------------------------------------------*
  FriendsMatch Library communications update function
  Arguments    : None
  Return value : None
  Use          : Called every game frame, this function updates FriendsMatch Library communication
 *---------------------------------------------------------------------------*/
void DWC_ProcessFriendsMatch(void)
{
    GSIACResult acResult;
    GPResult gpResult;

    if ( DWC_UpdateConnection() )
    {
        // DCF has been disconnected.
        DWCs_ForceShutdown();
    }

    if (!stpDwcCnt || (stpDwcCnt->state == DWC_STATE_INIT) || DWCi_IsError())
        return;

    switch (stpDwcCnt->state){
    case DWC_STATE_AVAILABLE_CHECK:  // Performing game availability status check
        acResult = GSIAvailableCheckThink();  // Update AvailableCheck
        switch (acResult){
        case GSIACAvailable:    // Available.
            DWC_Printf(DWC_REPORTFLAG_ACHECK, "Confirmed the backend of GameSpy server.\n");
            // Initialize GP
            //
            // Nintendo DS
            //
            // namespaceID - 16
            // partnerID -   11(not used for this GameSpy SDK version)
            // partnerCode - NDS(used by NAS)
            //
            gpResult = gpInitialize(&stpDwcCnt->gpObj, stpDwcCnt->logcnt.productID, 16, 11);
            if (DWCi_HandleGPError(gpResult)) return;

#if 0       // On hold because this is untested
            // The GP cache is limited only to BUDDY
            gpResult = gpDisable(&stpDwcCnt->gpObj, GP_INFO_CACHING_BUDDY_ONLY); 
            if (DWCi_HandleGPError(gpResult)) return;
#endif
            
            // Set GP callback function
            gpResult = gpSetCallback(&stpDwcCnt->gpObj, GP_ERROR,
                                     (GPCallback)DWCi_GPErrorCallback,
                                     NULL);
            if (DWCi_HandleGPError(gpResult)) return;

            gpResult = gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_MESSAGE,
                                     (GPCallback)DWCi_GPRecvBuddyMessageCallback,
                                     NULL);
            if (DWCi_HandleGPError(gpResult)) return;

            gpResult = gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_AUTH,
                                     (GPCallback)DWCi_GPRecvBuddyAuthCallback,
                                     NULL);
            if (DWCi_HandleGPError(gpResult)) return;

            // DWCi_GPRecvBuddyRequestCallback() is defined in dwc_friend.c
            gpResult = gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_REQUEST,
                                     (GPCallback)DWCi_GPRecvBuddyRequestCallback,
                                     NULL);
            if (DWCi_HandleGPError(gpResult)) return;

            // DWCi_GPRecvBuddyStatusCallback() is defined in dwc_friend.c
            gpResult = gpSetCallback(&stpDwcCnt->gpObj, GP_RECV_BUDDY_STATUS,
                                     (GPCallback)DWCi_GPRecvBuddyStatusCallback,
                                     NULL);
            if (DWCi_HandleGPError(gpResult)) return;

            DWCi_SetState(DWC_STATE_LOGIN);

            // Call a login internal function
            DWCi_LoginAsync();
            break;
        case GSIACUnavailable:  // Exit service
            // Exit login processing
            DWCi_StopLogin(DWC_ERROR_AUTH_OUT_OF_SERVICE, -20110); // Server exit error code: -20110
            return;
            break;
        case GSIACTemporarilyUnavailable:  // Temporarily unavailable
            // Exit login processing
            DWCi_StopLogin(DWC_ERROR_AUTH_STOP_SERVICE, -20101); // service temporarily unavailable error code: -20101
            return;
            break;
        default:
            break;
        }
        break;
        
    case DWC_STATE_LOGIN:  // Processing login
        DWCi_LoginProcess();
        break;

    case DWC_STATE_UPDATE_SERVERS:  // Friend roster synchronization in progress
    case DWC_STATE_ONLINE:          // Online
        DWCi_FriendProcess();
        DWCi_MatchProcess(FALSE);  // Call qr2_think(), gt2Think() here
        break;

    case DWC_STATE_MATCHING:  // matchmaking in progress
        DWCi_MatchProcess(TRUE);
        DWCi_FriendProcess();
        break;

    case DWC_STATE_CONNECTED:  // Connection completed
		DWCi_TransportProcess();
        DWCi_FriendProcess();

        if ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) ||
            (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL)){
            // Perform matchmaking if joining mid-game is allowed
            DWCi_MatchProcess(TRUE);
        }
        else if (stpDwcCnt->gt2Socket){
            // Call qr2_think(), gt2Think() here if other than the above
            DWCi_MatchProcess(FALSE);
        }
        break;

    default:
        break;
    }

#ifdef DWC_QR2_ALIVE_DURING_MATCHING
    if (stpDwcCnt->matchcnt.qr2ShutdownFlag == 1){
        // End QR2 if the QR2 shutdown flag has been set
        if (stpDwcCnt->matchcnt.qr2Obj != NULL){
            qr2_shutdown(stpDwcCnt->matchcnt.qr2Obj);
            stpDwcCnt->matchcnt.qr2Obj = NULL;  // Must be manually cleared to NULL!
        }
        stpDwcCnt->matchcnt.qr2ShutdownFlag = 0;  // Clear QR2 shutdown flag
    }
#endif
}


/*---------------------------------------------------------------------------*
  Wi-Fi connection login function
  Arguments    : ingamesn  Screen name used in the game
                 reserved  Past specification returns NULL.
                 callback  Callback function for notification of login completion
                 param     Parameters for the callback
  Return value : TRUE : Function call completed. Returns callback based on success or failure.
                 FALSE: Function should not be called. Callback is not returned.
  Use          : Checks whether the game is available, performs remote authentication, and connects to the GP server
 *---------------------------------------------------------------------------*/
BOOL DWC_LoginAsync(const u16*  ingamesn,
                    const char* reserved,
                    DWCLoginCallback callback,
                    void* param)
{
#pragma unused(reserved)
    u32 len;

    SDK_ASSERT(stpDwcCnt);
//    SDK_ASSERT(userID);
//    SDK_ASSERT(password);
    SDK_ASSERT(callback);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_LoginAsync() was called!!\n");

    if (ingamesn == NULL){
        // ingamesn must be set.
        DWC_Printf(DWC_REPORTFLAG_WARNING, "ingamesn is NULL!!\n");
        return FALSE;
    }

    // [arakit] main 051025
    if (DWCi_IsError() || (stpDwcCnt->state != DWC_STATE_INIT)){
        // Do nothing when called during login or when already logged in
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        return FALSE;
    }
    // [arakit] main 051025

    stpDwcCnt->loginCallback   = callback;
    stpDwcCnt->loginParam      = param;
    //stpDwcCnt->logcnt.userID   = userID;
    //stpDwcCnt->logcnt.password = password;

    // Registers the in-game screen name.
    if (!ingamesn || (ingamesn[0] == '\0')){
        len = 0;
    }
    else {
        // Copy up to maximum character count
        MI_CpuClear16( stpDwcCnt->playerName, DWC_MAX_PLAYER_NAME*2 );
        len = DWCi_WStrLen(ingamesn) <= DWC_MAX_PLAYER_NAME-1 ? DWCi_WStrLen(ingamesn) : DWC_MAX_PLAYER_NAME-1;
        MI_CpuCopy16(ingamesn, stpDwcCnt->playerName, len*2);
    }
    stpDwcCnt->playerName[len] = 0;

    // Attempted login even though not connected to the Internet yet.
    if (DWC_GetInetStatus() != DWC_CONNECTINET_STATE_CONNECTED )
    {
        DWCi_StopLogin( DWC_ERROR_AUTH_ANY, DWC_ECODE_SEQ_LOGIN + DWC_ECODE_TYPE_NETWORK );
        // [arakit] main 051025
        return TRUE;
    }

    DWCi_SetState(DWC_STATE_AVAILABLE_CHECK);

    // Check whether the game specified by GAME_NAME can be handled by the GameSpy server before using GameSpy API.

	// Start availability check
	GSIStartAvailableCheck(stpDwcCnt->gameName);

    // [arakit] main 051025
    return TRUE;
}


/*---------------------------------------------------------------------------*
  Friend roster synchronization function
  Function     : playerName: User's player name that is referenced by other players
                                 ->The past specification. The set value will be ignored in the current version.
                 updateCallback  Friend roster synchronization completion callback
                 updateParam     Parameters for the above callback
                 statusCallback  Callback for notification of changes in friend status
                 statusParam     Parameters for the above callback
                 deleteCallback  Friend roster delete callback
                 deleteParam     Parameters for the above callback
  Return value : TRUE : Function call completed. Returns callback based on success or failure.
                 FALSE: Function should not be called. Callback is not returned.
  Use          : Performs synchronization between the friend roster in GP server (Buddy List) and the local friend roster after login completion.

 *---------------------------------------------------------------------------*/
BOOL DWC_UpdateServersAsync(const char* playerName,
                            DWCUpdateServersCallback updateCallback,
                            void* updateParam,
                            DWCFriendStatusCallback statusCallback,
                            void* statusParam,
                            DWCDeleteFriendListCallback deleteCallback,
                            void* deleteParam)
{
#pragma unused(playerName)
    //u32 len;

    // [arakit] main 051025
    SDK_ASSERT(stpDwcCnt);
    SDK_ASSERT(updateCallback);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_UpdateServersAsync() was called!!\n");

    // [arakit] main 051025
    if (DWCi_IsError() ||
        (stpDwcCnt->state < DWC_STATE_ONLINE) || (stpDwcCnt->state == DWC_STATE_UPDATE_SERVERS)){
        // STATE_ONLINE when called during login callback
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        return FALSE;
    }

#if 0
    // Gets the player name -> Player name is not set here.
    if (!playerName || (playerName[0] == '\0')){
        len = 0;
    }
    else {
        len = strlen(playerName) < DWC_MAX_PLAYER_NAME ? strlen(playerName) : DWC_MAX_PLAYER_NAME-1;
        MI_CpuCopy8(playerName, stpDwcCnt->playerName, len);
    }
    stpDwcCnt->playerName[len] = '\0';  // Guarantees NULL termination
#endif

    stpDwcCnt->updateServersCallback = updateCallback;
    stpDwcCnt->updateServersParam    = updateParam;

    // Transition to friend roster synchronization state
    DWCi_SetState(DWC_STATE_UPDATE_SERVERS);

    // Begin friend roster synchronization
    DWCi_UpdateServersAsync(stpDwcCnt->logcnt.authToken,
                            stpDwcCnt->logcnt.partnerChallenge,
                            DWCi_UpdateServersCallback, NULL,
                            statusCallback, statusParam,
                            deleteCallback, deleteParam);

    return TRUE;
}


/*---------------------------------------------------------------------------*
  Friend unspecified peer-matchmaking start function
  Arguments    : numEntry        Requested number of entries for the network (including self)
                 addFilter       Matchmaking condition string to be added by the game
                                 Pass NULL if not adding any conditions.
                                 Conditions can be written in standard SQL format.
                                 Currently, the maximum specifiable character string length is 127 characters, and the debug build will check for character overruns.
                                 This character string is copied and stored within the library.

                 matchedCallback Callback when matchmaking is complete
                 matchedParam    Parameters for the above callback
                 evalCallback    Player evaluation callback
                 evalParam       Parameters for the above callback
  Return value : TRUE : Function call completed. Matchmaking result comes back in callback.
                 FALSE: Function should not be called. Callback is not returned.
  Use          : Creates a mesh-type network based on the number of players without specifying friends
 *---------------------------------------------------------------------------*/
// [arakit] main 051025
BOOL DWC_ConnectToAnybodyAsync(u8  numEntry,
                               const char* addFilter,
                               DWCMatchedCallback matchedCallback,
                               void* matchedParam,
                               DWCEvalPlayerCallback evalCallback,
                               void* evalParam)
{

    SDK_ASSERT(stpDwcCnt);
    SDK_ASSERT((numEntry > 1) && (numEntry <= DWC_MAX_CONNECTIONS));
    SDK_ASSERT(matchedCallback);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_ConnectToAnybodyAsync() was called!!\n");

    if (DWCi_IsError() || (stpDwcCnt->state != DWC_STATE_ONLINE)){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        // [arakit] main 051025
        return FALSE;
    }

    // Initializes the gt2 connection list and g2 connection data list
    DWCi_ClearGT2ConnectionList();

    stpDwcCnt->matchedCallback = matchedCallback;
    stpDwcCnt->matchedParam    = matchedParam;

    DWCi_SetState(DWC_STATE_MATCHING);

    // matchmaking function call
    // Subtract 1 for numEntry because within the matchmaking processing it represents the number of connected players not including one's self
    DWCi_ConnectToAnybodyAsync((u8)(numEntry-1),
                               addFilter,
                               DWCi_MatchedCallback, NULL,
                               evalCallback, evalParam);

    // [arakit] main 051025
    return TRUE;
}


/*---------------------------------------------------------------------------*
  Friend specified peer-matchmaking start function
  Arguments    : friendIdxList     Connection requested friend index list.
                                   If NULL, the entire friend roster will be the target of connection request.
                 friendIdxListLen  Connection request friend index list length
                 numEntry          Requested number of entries for the network (including self)
                 distantFriend     TRUE: Allows connection by friends of a friend, FALSE: Such connections are not allowed
                 matchedCallback   Callback when matchmaking is complete
                 matchedParam      Parameters for the above callback
                 evalCallback      Player evaluation callback
                 evalParam         Parameters for the above callback
  Return value : TRUE : Function call completed. Matchmaking result comes back in callback.
                 FALSE: Function should not be called. Callback is not returned.
  Use          : Specify friends for connection to create a mesh-type network.
 *---------------------------------------------------------------------------*/
// [arakit] main 051025
BOOL DWC_ConnectToFriendsAsync(const u8 friendIdxList[],
                               int friendIdxListLen,
                               u8  numEntry,
                               BOOL distantFriend,
                               DWCMatchedCallback matchedCallback,
                               void* matchedParam,
                               DWCEvalPlayerCallback evalCallback,
                               void* evalParam)
{
    // Temporary friend roster. Change the size when the maximum friend number is received from the game
    u8  tmpFriendIdxList[DWC_MAX_MATCH_IDX_LIST];
    u8  idxList[DWC_MAX_MATCH_IDX_LIST];
    u8  i;
    u32 j;

    SDK_ASSERT(stpDwcCnt);
    SDK_ASSERT(friendIdxListLen <= DWC_MAX_MATCH_IDX_LIST);
    SDK_ASSERT((numEntry > 1) && (numEntry <= DWC_MAX_CONNECTIONS));
    SDK_ASSERT(matchedCallback);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_ConnectToFriendsAsync() was called!!\n");

    if (DWCi_IsError() || (stpDwcCnt->state != DWC_STATE_ONLINE)){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        // [arakit] main 051025
        return FALSE;
    }

    // Initializes the gt2 connection list and g2 connection data list
    DWCi_ClearGT2ConnectionList();

    stpDwcCnt->matchedCallback = matchedCallback;
    stpDwcCnt->matchedParam    = matchedParam;

    DWCi_SetState(DWC_STATE_MATCHING);

    // Subtract 1 for numEntry because within the matchmaking processing it represents the number of connected players not including one's self
    if (friendIdxList){
        // matchmaking function call
        DWCi_ConnectToFriendsAsync(friendIdxList, friendIdxListLen,
                                   (u8)(numEntry-1),
                                   distantFriend,
                                   DWCi_MatchedCallback, NULL,
                                   evalCallback, evalParam);
    }
    else {
        // If the friend index list is not specified, register an index for all friends to the index list and pass to the matchmaking function.

        friendIdxListLen = 0;
        
        // Create an index list from which indices will be obtained
        for (i = 0; i < DWCi_GetFriendListLen(); i++){
            idxList[i] = i;
        }

        // Extract index values from the index list, and create a friend index list.

        for (i = 0; i < DWCi_GetFriendListLen(); i++){
            u32 randIdx = DWCi_GetMathRand32((u32)(DWCi_GetFriendListLen()-i));

#ifdef DWC_MATCH_ACCEPT_NO_FRIEND
            // Set all even if not an established friend
            tmpFriendIdxList[i] = idxList[randIdx];
            friendIdxListLen++;
            
#else
            // avoids selection of invalid friend data
            if (DWCi_Acc_IsValidFriendData(&(DWCi_GetFriendList())[idxList[randIdx]])){
                tmpFriendIdxList[i] = idxList[randIdx];
                friendIdxListLen++;
            }
#endif

            // Remove the space that results from extraction of index
            for (j = randIdx; j < DWCi_GetFriendListLen()-i-1; j++){
                idxList[j] = idxList[j+1];
            }
        }
            
        // matchmaking function call
        DWCi_ConnectToFriendsAsync(tmpFriendIdxList, friendIdxListLen,
                                   (u8)(numEntry-1),
                                   distantFriend,
                                   DWCi_MatchedCallback, NULL,
                                   evalCallback, evalParam);
    }

    // [arakit] main 051025
    return TRUE;
}


/*---------------------------------------------------------------------------*
  Server-client matchmaking server startup function
  Arguments    : maxEntry          Maximum number of entries (including self)
                 matchedCallback   Callback when matchmaking is complete. Called every time a client is connected.
                 matchedParam      Parameters for the above callback
                 newClientCallback New client connection notification callback
                 newClientParam    Parameters for the above callback
  Return value : TRUE : Function call completed. Matchmaking result comes back in callback.
                 FALSE: Function should not be called. Callback is not returned.
  Use          : Sets up a server, and performs connection/disconnection operation when there is a request from the client.

 *---------------------------------------------------------------------------*/
// [arakit] main 051025 051027
BOOL DWC_SetupGameServer(u8  maxEntry,
                         DWCMatchedSCCallback matchedCallback,
                         void* matchedParam,
                         DWCNewClientCallback newClientCallback,
                         void* newClientParam)
{

    SDK_ASSERT(stpDwcCnt);
    SDK_ASSERT((maxEntry > 1) && (maxEntry <= DWC_MAX_CONNECTIONS));
    SDK_ASSERT(matchedCallback);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_SetupGameServer() was called!!\n");

    if (DWCi_IsError() || (stpDwcCnt->state != DWC_STATE_ONLINE)){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        // [arakit] main 051025
        return FALSE;
    }

    // Initializes the gt2 connection list and g2 connection data list
    DWCi_ClearGT2ConnectionList();

    stpDwcCnt->matchedSCCallback = matchedCallback;
    stpDwcCnt->matchedSCParam    = matchedParam;

    // Always AID = 0 for the server
    stpDwcCnt->aid = 0;

    DWCi_SetState(DWC_STATE_MATCHING);

    // matchmaking function call
    // Subtract 1 for maxEntry because within matchmaking it represents the number of connected players not including one's self
    // [arakit] main 051027
    DWCi_SetupGameServer((u8)(maxEntry-1),
                         DWCi_MatchedCallback, NULL,
                         newClientCallback, newClientParam);

    // [arakit] main 051025
    return TRUE;
}


/*---------------------------------------------------------------------------*
  Server-client matchmaking client startup function
  Arguments    : serverIndex        Friend roster index for the connection target server
                 matchedCallback    Callback when matchmaking is complete. Called every time a client is connected.
                 matchedParam       Parameters for the above callback
                 newClientCallback  New client connection notification callback
                 newClientParam     Parameters for the above callback
  Return value : TRUE : Function call completed. Matchmaking result comes back in callback.
                 FALSE: Function should not be called. Callback is not returned.
  Use          : Connects to a target server specified by a friend roster index.
                 Also, if a new client attempt to connect to the server, it performs a connection with that client.

 *---------------------------------------------------------------------------*/
// [arakit] main 051025
BOOL DWC_ConnectToGameServerAsync(int serverIndex,
                                  DWCMatchedSCCallback matchedCallback,
                                  void* matchedParam,
                                  DWCNewClientCallback newClientCallback,
                                  void* newClientParam)
{
    int profileID;
    int buddyIdx = -1;
    GPBuddyStatus status;
    // [arakit] main 051025
    DWCError dwcError;

    SDK_ASSERT(stpDwcCnt);
    SDK_ASSERT(matchedCallback);

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_ConnectToGameServerAsync() was called!!\n");

    if (DWCi_IsError() || (stpDwcCnt->state != DWC_STATE_ONLINE)){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        // [arakit] main 051025
        return FALSE;
    }

    // Initializes the gt2 connection list and g2 connection data list
    DWCi_ClearGT2ConnectionList();

    stpDwcCnt->matchedSCCallback = matchedCallback;
    stpDwcCnt->matchedSCParam    = matchedParam;

    DWCi_SetState(DWC_STATE_MATCHING);

    if (!(profileID = DWCi_GetProfileIDFromList(serverIndex)) ||
        !gpIsBuddy(&stpDwcCnt->gpObj, profileID)){
        // Error out and make a callback if the index specified does not have a Profile ID or if the other party is not a friend.

        // [arakit] main 051025
        DWC_Printf(DWC_REPORTFLAG_ERROR, "pid %d is not buddy.\n", profileID);
        dwcError = DWC_ERROR_NOT_FRIEND_SERVER;
        goto error;
        // [arakit] main 051025
    }

    // Error impossible
    (void)gpGetBuddyIndex(&stpDwcCnt->gpObj, profileID, &buddyIdx);
    (void)gpGetBuddyStatus(&stpDwcCnt->gpObj, buddyIdx, &status);
    
    if (status.status != DWC_STATUS_MATCH_SC_SV){
        // Error out and make a callback if the specified party had not setup a matchmaking server.

        // [arakit] main 051025
        DWC_Printf(DWC_REPORTFLAG_ERROR, "pid %d is not game server.\n", profileID);
        dwcError = DWC_ERROR_NOT_FRIEND_SERVER;
        goto error;
        // [arakit] main 051025
    }

    // [arakit] main 051024
    {
        char valueStr[4];
        u8   maxEntry, numEntry;

        valueStr[0] = '0';  // Just in case, initialize to zero persons
            
        // Reads the maximum number of connected persons allowed for the server
        DWC_GetCommonValueString(DWC_GP_SSTR_KEY_MATCH_SC_MAX, valueStr,
                                 status.statusString, '/');
        maxEntry = (u8)strtoul(valueStr, NULL, 10);

        // Reads the number of currently connected persons to the server
        DWC_GetCommonValueString(DWC_GP_SSTR_KEY_MATCH_SC_NUM, valueStr,
                                 status.statusString, '/');
        numEntry = (u8)strtoul(valueStr, NULL, 10);

        if (numEntry == maxEntry){
            // [arakit] main 051025
            DWC_Printf(DWC_REPORTFLAG_ERROR, "pid %d is fully occupied.\n", profileID);
            dwcError = DWC_ERROR_SERVER_FULL;
            goto error;
            // [arakit] main 051025
        }
    }
    // [arakit] main 051024

    // matchmaking function call
    DWCi_ConnectToGameServerAsync(profileID, DWCi_MatchedCallback, NULL,
                                  newClientCallback, newClientParam);

    // [arakit] main 051025
    return TRUE;

    // [arakit] main 051025
error:
    // Error processing
    DWCi_SetError(dwcError, 0);
            
    stpDwcCnt->matchedSCCallback(dwcError,
                                 FALSE, TRUE, FALSE,
                                 0, stpDwcCnt->matchedSCParam);

    if ((stpDwcCnt != NULL) && (stpDwcCnt->state == DWC_STATE_MATCHING)){
        // Return to online state if still in matchmaking state
        DWCi_SetState(DWC_STATE_ONLINE);
        // Set GP status to online.
        (void)DWCi_SetGPStatus(DWC_STATUS_ONLINE, "", NULL);
    }

    return TRUE;
    // [arakit] main 051025
}


/*---------------------------------------------------------------------------*
  Connection close callback setup function
  Arguments     : callback  The callback that is called each time a connection is closed.
                  param     Parameters for the above callback
  Return values : TRUE : registration succeeded
                  FALSE: FriendsMatch library was not running, and the registration failed
  Use           : Sets the callback for closing connections
 *---------------------------------------------------------------------------*/
BOOL DWC_SetConnectionClosedCallback(DWCConnectionClosedCallback callback, void* param)
{

    if (!stpDwcCnt) return FALSE;

    stpDwcCnt->closedCallback = callback;
    stpDwcCnt->closedParam    = param;

    return TRUE;
}


/*---------------------------------------------------------------------------*
  Function for closing all connections (obsolete function)
  Arguments     : None
  Return values : Succeeded if zero or greater, failed if negative
                  0 : Execute close. Callback is called when the close process completes.
                  1 : Although close processing was performed, the callback is not called because the number of connected hosts is 0.
                      Only for servers performing server-client matchmaking.
                  -1: Connection is not complete, or did not perform close because error was generated.
  Use           : Closes all current connections.
                  A callback function specified by DWC_SetConnectionClosedCallback() is called each time a connection is closed. Nintendo Wi-Fi Connection will be left in login state.

                  Other hosts are also notified of this close.

                  If there are no connected hosts in the server-client matchmaking server, only the close operation is performed, and a callback will not be called.

                  -> Use DWC_CloseAllConnectionsHard().
 *---------------------------------------------------------------------------*/
int  DWC_CloseConnectionsAsync(void)
{

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_CloseConnectionsAsync() was called!!\n");

    if (!stpDwcCnt || DWCi_IsError() ||
        ((stpDwcCnt->state != DWC_STATE_MATCHING) && (stpDwcCnt->state != DWC_STATE_CONNECTED))){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        return -1;
    }

    if (!stpDwcCnt->matchcnt.gt2NumConnection){
        // Perform exit processing here for servers using server-client matchmaking
        // (Only the server-client matchmaking server can call close when the number of connection hosts is 0)

        DWC_Printf(DWC_REPORTFLAG_TRANSPORT, "Closed 0 connection.\n");

        // Set GP status to online.
        (void)DWCi_SetGPStatus(DWC_STATUS_ONLINE, "", NULL);

        // Frees even the memory being used by NN
        DWCi_NNFreeNegotiateList();

        DWCi_SetState(DWC_STATE_ONLINE);  // Returns to login mode
            
        return 1;
    }

    // Close the connections for all connected hosts
    gt2CloseAllConnections(stpDwcCnt->gt2Socket);

    return 0;
}


/*---------------------------------------------------------------------------*
  Function for force-closing all connections
  Arguments     : None
  Return values : Succeeded if zero or greater, failed if negative
                  0 : Execute close.
                  1 : Although close processing was performed, the callback is not called because the number of connected hosts is 0.
                      Only for servers performing server-client matchmaking.
                  -1: Connection is not complete, or did not perform close because error was generated.
  Use           : Closes all current connections.
                  The close process completes within this function. Before leaving this function, a callback function specified by DWC_SetConnectionClosedCallback() is called each time a connection is closed. Nintendo Wi-Fi Connection will be left in login state.



                  Other hosts are also notified of this close.
                  If there are no connected hosts in the server-client matchmaking server, only the close operation is performed, and a callback will not be called.

 *---------------------------------------------------------------------------*/
int  DWC_CloseAllConnectionsHard(void)
{

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_CloseAllConnectionsHard() was called!!\n");

    if (!stpDwcCnt || DWCi_IsError() ||
        ((stpDwcCnt->state != DWC_STATE_MATCHING) && (stpDwcCnt->state != DWC_STATE_CONNECTED))){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        return -1;
    }

    if (!stpDwcCnt->matchcnt.gt2NumConnection){
        // Perform exit processing here for servers using server-client matchmaking
        // (Only the server-client matchmaking server can call close when the number of connection hosts is 0)

        DWC_Printf(DWC_REPORTFLAG_TRANSPORT, "Closed 0 connection.\n");

        // Set GP status to online.
        (void)DWCi_SetGPStatus(DWC_STATUS_ONLINE, "", NULL);

        // Frees even the memory being used by NN
        DWCi_NNFreeNegotiateList();

        DWCi_SetState(DWC_STATE_ONLINE);  // Returns to login mode
            
        return 1;
    }

    stpDwcCnt->ownCloseFlag = TRUE;   // Record that the connection was closed from the game

    // Close the connections for all connected hosts
    gt2CloseAllConnectionsHard(stpDwcCnt->gt2Socket);

    stpDwcCnt->ownCloseFlag = FALSE;  // Lower the flag

    return 0;
}


/*---------------------------------------------------------------------------*
  Connection force close function
  Arguments     : aid  The AID of the host to be closed.
  Return values : 0 : Started close.
                  -1: Connection is not complete, or did not perform close because error was generated.
                  -2: Did nothing because the specified AID is already closed.
  Use           : Forcibly closes the connection with the specified AID.
                  The close process completes within this function. Before leaving this function, a callback function specified by DWC_SetConnectionClosedCallback() is called. Nintendo Wi-Fi Connection will be left in login state.


                  Other hosts are also notified of this close.
                  Use only to handle abnormal situations such as connection closing on hosts unable to communicate, such as due to powering down.

 *---------------------------------------------------------------------------*/
int  DWC_CloseConnectionHard(u8 aid)
{
    GT2Connection connection;

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG, "!!DWC_CloseConnectionHard() was called!! aid = %d.\n", aid);

    if (!stpDwcCnt || DWCi_IsError() ||
        ((stpDwcCnt->state != DWC_STATE_MATCHING) && (stpDwcCnt->state != DWC_STATE_CONNECTED))){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        return -1;
    }
    
    if (!(connection = DWCi_GetGT2Connection(aid))){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "No connection!\n");
        return -2;
    }
    
    gt2CloseConnectionHard(connection);

    return 0;
}


/*---------------------------------------------------------------------------*
  Bitmap specified forced connection close function
  Arguments     : bitmap  Pointer to the AID bitmap for hosts to be closed.
                          Sets the successfully closed AID bits and returns the result.
                          Always lower the bit for self, even if it is set.
  Return values : 0 : Start close. A callback is called every time a close operation is completed.
                  -1: Connection is not complete, or did not perform close because error was generated.
                  -2: Did nothing since all AIDs are already closed.
  Use           : Forcibly closes the connection with the specified AID.
                  The close process completes within this function. Before leaving this function, a callback function specified by DWC_SetConnectionClosedCallback() is called. Nintendo Wi-Fi Connection will be left in login state.


                  Other hosts are also notified of this close.
                  Use only to handle abnormal situations such as connection closing on hosts unable to communicate, such as due to powering down.

 *---------------------------------------------------------------------------*/
int  DWC_CloseConnectionHardBitmap(u32* bitmap)
{
    u8  aid;
    u32 bitmask;

    // [arakit] main 051013
    DWC_Printf(DWC_REPORTFLAG_DEBUG,
               "!!DWC_CloseConnectionHardBitmap() was called!! AID bitmap = 0x%x\n",
               (bitmap == NULL) ? 0 : *bitmap);

    if (!stpDwcCnt || !bitmap || DWCi_IsError() ||
        ((stpDwcCnt->state != DWC_STATE_MATCHING) && (stpDwcCnt->state != DWC_STATE_CONNECTED))){
        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_DEBUG, "But ignored.\n");
        return -1;
    }

    for (aid = 0; aid < DWC_MAX_CONNECTIONS; aid++){
        bitmask = 1U << aid;

        if (*bitmap & bitmask){
            if (aid == DWC_GetMyAID()){
                *bitmap &= ~bitmask;       // Set the AID bit for oneself back to 0
            }
            else if (DWC_CloseConnectionHard(aid)){
                *bitmap &= ~bitmask;  // Close failed
            }
        }
    }

    if (!*bitmap) return -2;  // No connections existed
    return 0;  // Close succeeded
}


/*---------------------------------------------------------------------------*
  Connection host count acquisition function
  Arguments     : None
  Return values : Number of hosts making up the network (including this one).
                  Returns 0 when offline.
  Use           : This function returns the number of hosts on a mesh-type network.
 *---------------------------------------------------------------------------*/
int DWC_GetNumConnectionHost(void)
{

    if (!stpDwcCnt) return 0;

    if ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) ||
        (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL)){
        // Return only the number of valid AID if joining mid-game is allowed.
        return DWCi_GetNumValidConnection()+1;
    }
    else {
        // Return the number of actual current connections even if in the middle of matchmaking.
        return DWCi_GetNumAllConnection()+1;
    }
}


/*---------------------------------------------------------------------------*
  User AID acquisition function
  Arguments    : None
  Return value : AID of self
  Use          : Returns the AID of self (unique host ID used in the mesh network).
 *---------------------------------------------------------------------------*/
u8  DWC_GetMyAID(void)
{

    if (!stpDwcCnt) return 0;

    return stpDwcCnt->aid;
}


/*---------------------------------------------------------------------------*
  Connected host AID list acquisition function
  Arguments    : aidList  Pointer to the AID list
  Return value : The AID list length (including self)
  Use          : Gets a pointer to the AID list (does not copy)
                 The AID list is filled, in order, with currently enabled AIDs. The number of instances represents the number of hosts currently connected, including this host.

 *---------------------------------------------------------------------------*/
int DWC_GetAIDList(u8** aidList)
{

    if (!stpDwcCnt) return 0;

    *aidList = stpDwcCnt->matchcnt.aidList;

    if ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) ||
        (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL)){
        // Return only the valid AID if joining mid-game is allowed.
        return DWCi_GetValidAIDList(aidList);
    }
    else {
        return DWCi_GetAllAIDList(aidList);
    }
}


/*---------------------------------------------------------------------------*
  Connected host AID bitmap acquisition function
  Arguments    : None
  Return value : AID bitmap. Returns 0 when offline.
  Use          : Gets the AID bitmap for currently connected hosts.
 *---------------------------------------------------------------------------*/
u32 DWC_GetAIDBitmap(void)
{
    u8* pAidList;
    u32 bitmap = 0;
    int numHost;

    if (!stpDwcCnt) return 0;

    numHost = DWC_GetAIDList(&pAidList);

    // Get AID bitmap
    bitmap = DWCi_GetAIDBitmapFromList(pAidList, numHost);

    return bitmap;
}


/*---------------------------------------------------------------------------*
  AID validity determination function
  Arguments     : aid  AID
  Return values : TRUE: The AID is valid, FALSE: AID invalid
  Use           : This function checks whether or not the specified AID is valid (whether or not it is connected to this host).
                  Returns FALSE if your own AID was specified.
                  AID of a newly connected client (when matchmaking) will be judged invalid.
 *---------------------------------------------------------------------------*/
BOOL DWC_IsValidAID(u8 aid)
{

    if (!stpDwcCnt) return FALSE;

    // Have the game view only the matchmake completed hosts as valid whether there is a connection or not.

    if (!(stpDwcCnt->matchcnt.validAidBitmap & (1 << aid))) return FALSE;

    return DWCi_IsValidAID(aid);
}


/*---------------------------------------------------------------------------*
  FriendsMatch library status acquisition function
  Arguments    : None
  Return value : DWCState type enumerator
  Use          : Obtains the processing state of the FriendsMatch library.
 *---------------------------------------------------------------------------*/
DWCState DWC_GetState(void)
{

    if (!stpDwcCnt){
        return DWC_STATE_INIT;
    }
    else {
        return stpDwcCnt->state;
    }
}


/*---------------------------------------------------------------------------*
  Socket error acquisition function
  Arguments    : None
  Return value : GT2 socket error type
  Use          : Gets the socket error type in the GameSpy gt2 SDK
 *---------------------------------------------------------------------------*/
int DWC_GetLastSocketError(void)
{

    return stLastSocketError;
}


//----------------------------------------------------------------------------
// function - internal
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  GT2 initialization function
  Arguments    : None
  Return value : GT2 processing result type
  Use          : Performs GT2 initialization
 *---------------------------------------------------------------------------*/
GT2Result DWCi_GT2Startup(void)
{
    u16 baseport;
    GT2Result gt2Result;

    if (stpDwcCnt->gt2Socket){
        // If arrived here when gt2 socket is already available, do nothing.
        DWC_Printf(DWC_REPORTFLAG_WARNING, "gt2Socket is already made.\n");
        return GT2Success;
    }

    // Randomly generate a port to be used for the GT2 socket
    baseport = (u16)(0xc000+DWCi_GetMathRand32(0x4000));

    DWC_Printf(DWC_REPORTFLAG_MATCH_NN, "--- Private port = %d ---\n", baseport);

    // Create socket
    gt2Result = gt2CreateSocket(&stpDwcCnt->gt2Socket,
                                gt2AddressToString(0, baseport, NULL),
                                stpDwcCnt->gt2SendBufSize,
                                stpDwcCnt->gt2RecvBufSize,
                                DWCi_GT2SocketErrorCallback);
    if (DWCi_HandleGT2Error(gt2Result)) return gt2Result;

    // Function set for connection request receive callbacks
    // Defined by dwc_match.c
    gt2Listen(stpDwcCnt->gt2Socket, DWCi_GT2ConnectAttemptCallback);

    // Registration of "unidentifiable GT2" message receive callback function
    // Defined by dwc_match.c
    gt2SetUnrecognizedMessageCallback(stpDwcCnt->gt2Socket, DWCi_GT2UnrecognizedMessageCallback);

    return gt2Result;
}


/*---------------------------------------------------------------------------*
  GT2 connection acquisition function
  Argument     : aid  Host AID
  Return value : GT2 connection. Returns NULL if no connection corresponds to the AID
  Use          : Gets the GT2 connection value that corresponds to the AID
 *---------------------------------------------------------------------------*/
GT2Connection DWCi_GetGT2Connection(u8 aid)
{
    int i;

    if (!stpDwcCnt) return NULL;

    for (i = 0; i < DWC_MAX_CONNECTIONS; i++){
        if (stGt2ConnectionList[i] &&
            (((DWCConnectionInfo *)gt2GetConnectionData(stGt2ConnectionList[i]))->aid == aid)){
            return stGt2ConnectionList[i];
        }
    }

    return NULL;
}


/*---------------------------------------------------------------------------*
  Function for getting the AID from the GT2 connection
  Arguments    : connection  GT2 connection type
  Return value : Connection AID
  Use          : Gets the AID from the GT2 connection
 *---------------------------------------------------------------------------*/
u8  DWCi_GetConnectionAID(GT2Connection connection)
{

    return ((DWCConnectionInfo *)gt2GetConnectionData(connection))->aid;
}


/*---------------------------------------------------------------------------*
  Function for getting the index from the GT2 connection
  Arguments    : connection  GT2 connection type
  Return value : Index of the connection in the connection list
  Use          : Get the index in the connection list from GT2 connection
 *---------------------------------------------------------------------------*/
u8  DWCi_GetConnectionIndex(GT2Connection connection)
{

    return ((DWCConnectionInfo *)gt2GetConnectionData(connection))->index;
}


/*---------------------------------------------------------------------------*
  Function for getting the user data from the GT2 connection
  Arguments    : connection  GT2 connection type
  Return value : Pointer to the connection specific user setting data
  Use          : Obtains a pointer to a connection specific user setting data from GT2Connection.

 *---------------------------------------------------------------------------*/
void* DWCi_GetConnectionUserData(GT2Connection connection)
{

    return ((DWCConnectionInfo *)gt2GetConnectionData(connection))->param;
}


/*---------------------------------------------------------------------------*
  Function for getting an empty index on the GT2 connection list
  Arguments    : None
  Return value : Empty index in list. Returns -1 if no spots are empty.
  Use          : Gets an empty index on the GT2 connection list.
 *---------------------------------------------------------------------------*/
int  DWCi_GT2GetConnectionListIdx(void)
{
    int i;

    for (i = 0; i < DWC_MAX_CONNECTIONS; i++){
        if (!stGt2ConnectionList[i]){
            return i;
        }
    }

    return -1;
}


/*---------------------------------------------------------------------------*
  GT2 connection list and GT2 connection information list initialization function
  Arguments    : None
  Return value : None
  Use          : Initializes the GT2 connection list and the GT2 connection information list
 *---------------------------------------------------------------------------*/
void DWCi_ClearGT2ConnectionList(void)
{
    
    MI_CpuClear32(stGt2ConnectionList, sizeof(GT2Connection)*DWC_MAX_CONNECTIONS);
    MI_CpuClear32(stConnectionInfoList, sizeof(DWCConnectionInfo)*DWC_MAX_CONNECTIONS);
}


/*---------------------------------------------------------------------------*
  GT2 connection list pointer acquisition function
  Arguments    : index  Index to the GT2 connection list
  Return value : Pointer to the GT2 connection list
  Use          : Obtains a pointer to GT2 connection list element from an index
 *---------------------------------------------------------------------------*/
GT2Connection* DWCi_GetGT2ConnectionByIdx(int index)
{

    return &stGt2ConnectionList[index];
}


/*---------------------------------------------------------------------------*
  GT2 connection list pointer acquisition function
  Arguments    : profileID  The host profile ID
                 numHost    Number of hosts to be checked
  Return value : Pointer to the GT2 connection list
                 Returns NULL if no connection corresponds to the Profile ID.
  Use          : Obtains a pointer to GT2 connection list element from the profile ID
 *---------------------------------------------------------------------------*/
GT2Connection* DWCi_GetGT2ConnectionByProfileID(int profileID, int numHost)
{
    u8 i;

    for (i = 0; i < numHost; i++){
        if (stpDwcCnt->matchcnt.sbPidList[i] == profileID) break;
    }

    if (i >= numHost) return NULL;  // Specified host not present

    return DWCi_GetGT2ConnectionByIdx(DWCi_GetConnectionIndex(DWCi_GetGT2Connection(stpDwcCnt->matchcnt.aidList[i])));
}


/*---------------------------------------------------------------------------*
  GT2 connection information list pointer acquisition function
  Arguments    : index  Index to the GT2 connection list
  Return value : Pointer to the GT2 connection information list
  Use          : Obtains a pointer to GT2 connection information list elements that corresponds to the GT2 connection list index (of the same index).

 *---------------------------------------------------------------------------*/
DWCConnectionInfo* DWCi_GetConnectionInfoByIdx(int index)
{

    return &stConnectionInfoList[index];
}


/*---------------------------------------------------------------------------*
  AID validity determination function (version for internal use)
  Arguments     : aid  AID
  Return values : TRUE: The AID is valid, FALSE: AID invalid
  Use           : Checks whether or not the specified AID is valid (whether or not the AID is connected).
                  Returns FALSE if your own AID was specified.
                  Unlike public version, AID of a newly connected client (when matchmaking) will be judged valid.

 *---------------------------------------------------------------------------*/
BOOL DWCi_IsValidAID(u8 aid)
{
    int i;

    for (i = 0; i < DWC_MAX_CONNECTIONS; i++){
        if (stGt2ConnectionList[i] &&
            (((DWCConnectionInfo *)gt2GetConnectionData(stGt2ConnectionList[i]))->aid == aid)){
            return TRUE;
        }
    }

    return FALSE;
}

/*---------------------------------------------------------------------------*
  Function for resetting the AID
 *---------------------------------------------------------------------------*/
void DWCi_ResetMyAID(void)
{
    stpDwcCnt->aid = 0;
    DWC_Printf( DWC_REPORTFLAG_DEBUG, "My AID has been reset as 0.\n" );
}

//----------------------------------------------------------------------------
// function - static
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  DCF communication termination function
  Arguments    : None
  Return value : None
  Use          : This is called when DCF is disconnected. Any required operations will be written here.
 *---------------------------------------------------------------------------*/
static void DWCs_ForceShutdown( void )
{
    // Functions that can be forcibly called will be called here.
}


/*---------------------------------------------------------------------------*
  FriendsMatch Library status setting function
  Arguments    : DWCState type enumerator
  Return value : None
  Use          : Sets the processing state of the FriendsMatch library
 *---------------------------------------------------------------------------*/
static void DWCi_SetState(DWCState state)
{

    stpDwcCnt->lastState = stpDwcCnt->state;
    stpDwcCnt->state     = state;
}


/*---------------------------------------------------------------------------*
  AID deletion function
  Arguments    : aid : AID to be removed from list
  Return value : Profile ID corresponding to the deleted AID
  Use          : Removes a specified AID from the AID list, and removes the freed space in the AID list and the space in the profile list with dependant index.

 *---------------------------------------------------------------------------*/
static int DWCi_DeleteAID(u8 aid)
{
    u8* pAidList;
    int numHost;
    int i;

    numHost = DWCi_GetAllAIDList(&pAidList);

    for (i = 0; i < numHost; i++){
        if (pAidList[i] == aid) break;
    }

    if (i == numHost) return 0;  // A non-existent AID was specified

    return DWCi_DeleteHostByIndex(i, numHost);
}


/*---------------------------------------------------------------------------*
  AID bitmap acquisition function
  Arguments    : aidList     AID bitmap source list
                 aidListLen  AID list length (number of connected hosts + 1)
  Return value : AID bitmap.
  Use          : Creates an AID bitmap from the specified AID list
 *---------------------------------------------------------------------------*/
static u32 DWCi_GetAIDBitmapFromList(u8* aidList, int aidListLen)
{
    u32 bitmap = 0;
    int i;

    for (i = 0; i < aidListLen; i++){
        bitmap |= 1 << aidList[i];
    }

    return bitmap;
}


/*---------------------------------------------------------------------------*
  Error processing function for GPResult
  Arguments    : result GP processing result type
  Return value : GP processing result type (the argument is returned unaltered)
  Use          : Makes an error display (or terminates processing) that corresponds to the GPResult value, passes a corresponding DWC error, and calls a corresponding callback.

 *---------------------------------------------------------------------------*/
static GPResult DWCi_HandleGPError(GPResult result)
{
    int errorCode;
    DWCError dwcError;

    if (result == GP_NO_ERROR) return GP_NO_ERROR;

    DWC_Printf(DWC_REPORTFLAG_ERROR, "Main, GP error %d\n", result);

    switch (result){
    case GP_MEMORY_ERROR:
        dwcError  = DWC_ERROR_FATAL;
        errorCode = DWC_ECODE_TYPE_ALLOC;
        break;
    case GP_PARAMETER_ERROR:
        dwcError  = DWC_ERROR_FATAL;
        errorCode = DWC_ECODE_TYPE_PARAM;
        break;
    case GP_NETWORK_ERROR:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_TYPE_NETWORK;
        break;
    case GP_SERVER_ERROR:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_TYPE_SERVER;
        break;
    }

    // Add a base error code and call specific error handlings for various operations
    switch (stpDwcCnt->state){
    case DWC_STATE_AVAILABLE_CHECK:
        errorCode += DWC_ECODE_SEQ_LOGIN+DWC_ECODE_GS_GP;
        DWCi_StopLogin(dwcError, errorCode);
        break;
    case DWC_STATE_LOGIN:
        errorCode += DWC_ECODE_SEQ_LOGIN+DWC_ECODE_GS_GP;
        // [arakit] main 051027
        if (stpDwcCnt->logcnt.state < DWC_LOGIN_STATE_REMOTE_AUTH){
            // If in the middle of login and gpConnect has not yet started, halt login and make a callback from the game.

            DWCi_StopLogin(dwcError, errorCode);
        }
        else {
            // If in the middle of login and gpConnect has already started, the login will be halted and game callback will be made in GPConnectCallback. Do nothing here (do not even set any errors, as that would pause the operation).


            DWC_Printf(DWC_REPORTFLAG_ERROR, "Not handle an error here.\n");
            // [arakit] main 051027
        }
        break;
    case DWC_STATE_MATCHING:
        // When there is a matchmaking error in a pre-existing STATE_CONNECTED state, it is not necessary to return a separate matchmaking completion callback.


        errorCode += DWC_ECODE_SEQ_MATCH+DWC_ECODE_GS_GP;
        DWCi_StopMatching(dwcError, errorCode);
        break;
    case DWC_STATE_UPDATE_SERVERS:
        errorCode += DWC_ECODE_SEQ_FRIEND+DWC_ECODE_GS_GP;
        break;
    default:
        errorCode += DWC_ECODE_SEQ_ETC+DWC_ECODE_GS_GP;
        break;
    }

    // Always exit friend management processing
    DWCi_StopFriendProcess(dwcError, errorCode);

    return result;
}


/*---------------------------------------------------------------------------*
  Error handling function for GT2Result
  Argument     : result  GT2 processing result type
  Return value : GT2 processing result type (the argument is returned unaltered)
  Use          : Makes an error display (or terminates processing) that corresponds to the GT2Result value, passes a corresponding DWC error, and calls a corresponding callback.

 *---------------------------------------------------------------------------*/
static GT2Result DWCi_HandleGT2Error(GT2Result result)
{
    int errorCode;
    DWCError dwcError;

    if (result == GT2Success) return GT2Success;

    DWC_Printf(DWC_REPORTFLAG_ERROR, "Main, GT2 error %d\n", result);

    switch (result){
    case GT2OutOfMemory:
        dwcError  = DWC_ERROR_FATAL;
        errorCode = DWC_ECODE_TYPE_ALLOC;
        break;
    case GT2Rejected:
    case GT2DuplicateAddress:
        dwcError  = DWC_ERROR_NONE;
        errorCode = 0;
        result    = GT2Success;
        break;
    case GT2NetworkError:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_TYPE_NETWORK;
        break;
    case GT2AddressError:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_TYPE_DNS;
        break;
    case GT2TimedOut:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_TYPE_TIMEOUT;
        break;
    case GT2NegotiationError:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_TYPE_PEER;
        break;
    }

    // Currently only called when gt2CreatSocket is called during login
    if (dwcError){
        // Base error code added
        errorCode += DWC_ECODE_SEQ_LOGIN+DWC_ECODE_GS_GT2;
        DWCi_StopLogin(dwcError, errorCode);
    }

    return result;
}


/*---------------------------------------------------------------------------*
  Login complete callback function
  Arguments    : error      DWC error type
                 profileID  Profile ID obtained as a result of login
                 param      Parameters for the callback
  Return value : None
  Use          : Login complete callback.
                 Called from a function in dwc_login.c when login is complete.
 *---------------------------------------------------------------------------*/
static void DWCi_LoginCallback(DWCError error, int profileID, void *param)
{
#pragma unused(param)

    if (error == DWC_ERROR_NONE){
        // Sets status to online if login succeeds
        stpDwcCnt->profileID = profileID;
        DWCi_SetState(DWC_STATE_ONLINE);

        // Initialize the gpProcess() call counter
        DWCi_InitGPProcessCount();
    }
    else {
        // When login fails
        DWCi_SetState(DWC_STATE_INIT);
    }

    // Calls the callback function given by the game
    if ( stpDwcCnt->loginCallback != NULL )
    {
        stpDwcCnt->loginCallback(error, profileID, stpDwcCnt->loginParam);
    }
}


/*---------------------------------------------------------------------------*
  Friend roster synchronization completion callback function
  Arguments    : error      DWC error type
                 isChanged  TRUE: Friend roster has changed, FALSE : Friend roster has not changed
                 param      Parameters for the callback
  Return value : None
  Use          : Friend roster synchronization completion callback.
                 Called from within dwc_friend.c when friend roster synchronization completes.
 *---------------------------------------------------------------------------*/
static void DWCi_UpdateServersCallback(DWCError error, BOOL isChanged, void* param)
{
#pragma unused(param)

    // [arakit] main 051008
    if (stpDwcCnt->lastState != DWC_STATE_UPDATE_SERVERS){
        // After DWC_UpdateServersAsyn() is called, revert to the state before the call if not transitioned to another state.

        // [todo]
        // It is necessary to remove UPDATE_SERVERS from the main state because changes in two or more states cannot be handled

        DWCi_SetState(stpDwcCnt->lastState);
    }
    // [arakit] main 051008

    // Calls the callback given by the game
    stpDwcCnt->updateServersCallback(error, isChanged, stpDwcCnt->updateServersParam);
}


/*---------------------------------------------------------------------------*
  matchmaking complete callback function
  Arguments    : error  DWC error type
                 cancel TRUE : Matchmaking has terminated due to cancellation
                        FALSE: Not cancelled
                 self   TRUE : Connection processing for self has completed, FALSE: Connection processing for others has completed
                 index  Friend-roster index of the connection host during server-client matchmaking

                 param  Parameters for the callback
  Return value : None
  Use          : Matchmake completion callback.
                 Called from a function in dwc_match.c when matchmaking is complete.
 *---------------------------------------------------------------------------*/
static void DWCi_MatchedCallback(DWCError error, BOOL cancel, BOOL self, BOOL isServer, int index, void* param)
{
#pragma unused(param)
    int i;

    if ((error == DWC_ERROR_NONE) && cancel){
        // When matchmaking has been canceled
        if (stpDwcCnt->matchcnt.state == DWC_MATCH_STATE_INIT){
            // When matchmaking has completed due to cancellation by self
            // QR2 key data is cleared so that another client will not search the remaining QR2 key data and send a reserve command.

            DWCi_ClearQR2Key();

            // Returns to online status
            DWCi_SetState(DWC_STATE_ONLINE);
        }
        // Processing continues in the case of a server-client matchmaking even if a cancellation is issued by another host
    }
    else if (error == DWC_ERROR_NONE){
        // Sets status to connected
        DWCi_SetState(DWC_STATE_CONNECTED);

        // Gets one's own AID
        // (The server for server-client matchmaking is obtained at the start of matchmaking, but make it go through the same process)

        for (i = 0; i <= stpDwcCnt->matchcnt.gt2NumConnection; i++){
            if (stpDwcCnt->matchcnt.sbPidList[i] == stpDwcCnt->profileID){
                stpDwcCnt->aid = stpDwcCnt->matchcnt.aidList[i];
                break;
            }
        }
    }

#ifndef	SDK_FINALROM
    if (!error){
        int i;
        // [test]
        // Debug display
        for (i = 0; i < stpDwcCnt->matchcnt.gt2NumConnection+1; i++){
            DWC_Printf(DWC_REPORTFLAG_DEBUG,
                       "aid[%d] = %d, pid[%d] = %u\n",
                       i, stpDwcCnt->matchcnt.aidList[i],
                       i, stpDwcCnt->matchcnt.sbPidList[i]);
        }
    }
#endif

    // Update valid AID bitmap
    stpDwcCnt->matchcnt.validAidBitmap =
        DWCi_GetAIDBitmapFromList(stpDwcCnt->matchcnt.aidList, stpDwcCnt->matchcnt.gt2NumConnection+1);
    // Update number of valid connections as a set
    DWCi_SetNumValidConnection();

    // Calls the callback given by the game
    if ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) ||
        (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL)){
        stpDwcCnt->matchedSCCallback(error, cancel, self, isServer, index,
                                     stpDwcCnt->matchedSCParam);
    }
    else {
        stpDwcCnt->matchedCallback(error, cancel, stpDwcCnt->matchedParam);
    }

    // [arakit] main 051007
    if ((error != DWC_ERROR_NONE) &&
        (stpDwcCnt != NULL) && (stpDwcCnt->state == DWC_STATE_MATCHING)){
        // Return to online status if the matchmaking status remains unchanged when an error has occurred
        DWCi_SetState(DWC_STATE_ONLINE);
        // GP status is always set inside DWCi_StopMatching()
    }
    // [arakit] main 051007
}


/*---------------------------------------------------------------------------*
  GP error callback function
  Arguments    : pconnection  Pointer to the GP connection object
                 arg          Pointer to GP error structure
                 param        Parameters for the callback
  Return value : None
  Use          : GP error callback
 *---------------------------------------------------------------------------*/
static void DWCi_GPErrorCallback(GPConnection* pconnection, GPErrorArg* arg, void* param)
{
#pragma unused(pconnection)
#pragma unused(param)
	gsi_char* errorCodeString;
	gsi_char* resultString;
    GPResult gpResult;

#ifdef DWC_IGNORE_GP_ERROR_ALREADY_BUDDY
    if (arg->errorCode == GP_ADDBUDDY_ALREADY_BUDDY ||
        arg->errorCode == GP_BM_NOT_BUDDY ||
        arg->errorCode == GP_DELBUDDY_NOT_BUDDY
	){
        // Ignore friend registration request errors for registered friends
        DWC_Printf(DWC_REPORTFLAG_DEBUG,
                   "Ignore GP ALLREADY_BUDDY or NOT_BUDDY %d.\n",
                   arg->errorCode);
        return;
    }
#endif

#define RESULT(x) case x: resultString = #x; break;
	switch (arg->result){
	RESULT(GP_NO_ERROR)
	RESULT(GP_MEMORY_ERROR)
	RESULT(GP_PARAMETER_ERROR)
	RESULT(GP_NETWORK_ERROR)
	RESULT(GP_SERVER_ERROR)
	default:
		resultString = "Unknown result!\n";
	}

#define ERRORCODE(x) case x: errorCodeString = #x; break;
	switch(arg->errorCode){
	ERRORCODE(GP_GENERAL)
	ERRORCODE(GP_PARSE)
	ERRORCODE(GP_NOT_LOGGED_IN)
	ERRORCODE(GP_BAD_SESSKEY)
	ERRORCODE(GP_DATABASE)
	ERRORCODE(GP_NETWORK)
	ERRORCODE(GP_FORCED_DISCONNECT)
	ERRORCODE(GP_CONNECTION_CLOSED)
	ERRORCODE(GP_LOGIN)
	ERRORCODE(GP_LOGIN_TIMEOUT)
	ERRORCODE(GP_LOGIN_BAD_NICK)
	ERRORCODE(GP_LOGIN_BAD_EMAIL)
	ERRORCODE(GP_LOGIN_BAD_PASSWORD)
	ERRORCODE(GP_LOGIN_BAD_PROFILE)
	ERRORCODE(GP_LOGIN_PROFILE_DELETED)
	ERRORCODE(GP_LOGIN_CONNECTION_FAILED)
	ERRORCODE(GP_LOGIN_SERVER_AUTH_FAILED)
	ERRORCODE(GP_NEWUSER)
	ERRORCODE(GP_NEWUSER_BAD_NICK)
	ERRORCODE(GP_NEWUSER_BAD_PASSWORD)
	ERRORCODE(GP_UPDATEUI)
	ERRORCODE(GP_UPDATEUI_BAD_EMAIL)
	ERRORCODE(GP_NEWPROFILE)
	ERRORCODE(GP_NEWPROFILE_BAD_NICK)
	ERRORCODE(GP_NEWPROFILE_BAD_OLD_NICK)
	ERRORCODE(GP_UPDATEPRO)
	ERRORCODE(GP_UPDATEPRO_BAD_NICK)
	ERRORCODE(GP_ADDBUDDY)
	ERRORCODE(GP_ADDBUDDY_BAD_FROM)
	ERRORCODE(GP_ADDBUDDY_BAD_NEW)
	ERRORCODE(GP_ADDBUDDY_ALREADY_BUDDY)
	ERRORCODE(GP_AUTHADD)
	ERRORCODE(GP_AUTHADD_BAD_FROM)
	ERRORCODE(GP_AUTHADD_BAD_SIG)
	ERRORCODE(GP_STATUS)
	ERRORCODE(GP_BM)
	ERRORCODE(GP_BM_NOT_BUDDY)
	ERRORCODE(GP_GETPROFILE)
	ERRORCODE(GP_GETPROFILE_BAD_PROFILE)
	ERRORCODE(GP_DELBUDDY)
	ERRORCODE(GP_DELBUDDY_NOT_BUDDY)
	ERRORCODE(GP_DELPROFILE)
	ERRORCODE(GP_DELPROFILE_LAST_PROFILE)
	ERRORCODE(GP_SEARCH)
	ERRORCODE(GP_SEARCH_CONNECTION_FAILED)
	default:
		errorCodeString = "Unknown error code!\n";
	}

	if (arg->fatal){
		DWC_Printf(DWC_REPORTFLAG_ERROR, "FATAL ERROR\n");
	}
	else {
		DWC_Printf(DWC_REPORTFLAG_ERROR, "ERROR\n");
	}
    
	DWC_Printf(DWC_REPORTFLAG_ERROR, "RESULT: %s (%d)\n", resultString, arg->result);
	DWC_Printf(DWC_REPORTFLAG_ERROR, "ERROR CODE: %s (0x%X)\n", errorCodeString, arg->errorCode);
	DWC_Printf(DWC_REPORTFLAG_ERROR, "ERROR STRING: %s\n", arg->errorString);

    // All regarded as network errors
    gpResult = GP_NETWORK_ERROR;

    // GP error handling function call
    (void)DWCi_HandleGPError(gpResult);
}


/*---------------------------------------------------------------------------*
  GP friend message receive callback function
  Arguments    : pconnection  Pointer to the GP connection object
                 arg          Pointer to a GPRecvBuddyMessageArg type object
                 param        Parameters for the callback
  Return value : None
  Use          : GP friend message received callback.
 *---------------------------------------------------------------------------*/
static void DWCi_GPRecvBuddyMessageCallback(GPConnection* pconnection, GPRecvBuddyMessageArg* arg, void* param)
{
#pragma unused(param)
    char version[12] = { 0, };
    char* message = arg->message;
    u32 len;

    if (memcmp(message, DWC_GP_COMMAND_STRING, strlen(DWC_GP_COMMAND_STRING))){
        // Do nothing when a friend message that is not a DWC GP command is received
        DWC_Printf(DWC_REPORTFLAG_WARNING,
                   "Received undefined buddy message. '%s'\n",
                   message);
        return;
    }

    message += strlen(DWC_GP_COMMAND_STRING);
    len = (u32)(strchr(message, 'v')-message);
    strncpy(version, message, len);
    if ((len > 10) || (strtoul(version, NULL, 10) != DWC_MATCHING_VERSION)){
        // Received a command of a wrong version
        DWC_Printf(DWC_REPORTFLAG_WARNING,
                   "Received different version buddy message command. '%s'\n",
                   message);
        return;
    }

    message += len+1;
    if (memcmp(message, DWC_GP_COMMAND_MATCH_STRING, strlen(DWC_GP_COMMAND_MATCH_STRING)) == 0){
        // [arakit] main 051010
        // If the matchmake command is made in the middle of matchmaking, call a matchmaking callback (call even in CONNECTED state of server-client matchmaking).


        if ((stpDwcCnt->state == DWC_STATE_MATCHING) ||
            ((stpDwcCnt->state == DWC_STATE_CONNECTED) &&
             ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) ||
              (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL)))){
            message += strlen(DWC_GP_COMMAND_MATCH_STRING);
            DWCi_MatchGPRecvBuddyMsgCallback(pconnection, arg->profile, message);
        }
        else {
            DWC_Printf(DWC_REPORTFLAG_DEBUG, "Ignore delayed GP matching command.\n");
        }
        // [arakit] main 051010
    }
    //else {
    //    DWC_Printf(DWC_REPORTFLAG_WARNING,
    //               "Received undefined buddy message command. '%s'\n",
    //               arg->message);
    //}
}


/*---------------------------------------------------------------------------*
  GT2 data received callback function
  Arguments    : connection  Structure pointers for the received connection
                 message     Received data
                 len         Size of received data
                 reliable    Indicates whether or not data is reliable
  Return value : None
  Use          : GT2 data received callback
 *---------------------------------------------------------------------------*/
static void DWCi_GT2ReceivedCallback(GT2Connection connection, GT2Byte* message, int len, GT2Bool reliable)
{

	// DWC transport reception
    DWCi_RecvCallback( connection, message, len, reliable );
}


/*---------------------------------------------------------------------------*
  GT2 connection disconnected callback function
  Arguments    : connection  Structure pointers for the disconnected connection
                 reason      Reason for disconnection
  Return value : None
  Use          : GT2 connection disconnected callback
 *---------------------------------------------------------------------------*/
static void DWCi_GT2ClosedCallback(GT2Connection connection, GT2CloseReason reason)
{
    u8  aid;
    int profileID = 0;
    int errorCode;
    int i;
    BOOL isServer = FALSE;
    BOOL aidValid;
    DWCConnectionInfo* conninfo;
    DWCError dwcError;

#if 0
    // [todo]
    // The return value of GOAGetLastError() was always negative, and could not be used as a condition.
    // If a disconnection callback is called at the socket error, an unexpected operation may result depending on the implementation of the game.

    if (GOAGetLastError(gt2GetSocketSOCKET(stpDwcCnt->gt2Socket)) < 0){
        // At a socket error, "reason" will come here with LocalClose, but this will be called before SocketErrorCallback. Look at the errors set by GameSpy to stop the processing from continuing.


        DWC_Printf(DWC_REPORTFLAG_ERROR,
                   "Connection was closed by socket error.\n");
        return;
    }
#endif

    if (DWCi_IsShutdownMatch()){
        // To prevent data access exception, do nothing here when a connection is completed or when DWC_ShutdownFriendsMatch is called during matchmaking (usually should not be called).


        // [arakit] main 051013
        DWC_Printf(DWC_REPORTFLAG_WARNING,
                   "Called DWC_ShutdownFriendsMatch() with unexpected status.\n");
        return;
    }
        

    switch (reason){
	case GT2LocalClose:
	case GT2RemoteClose:
        dwcError = DWC_ERROR_NONE;
        break;
	case GT2CommunicationError:
	case GT2SocketError:
        dwcError  = DWC_ERROR_NETWORK;
        errorCode = DWC_ECODE_GS_GT2+DWC_ECODE_TYPE_CLOSE;
        break;
	case GT2NotEnoughMemory:
		dwcError  = DWC_ERROR_FATAL;
        errorCode = DWC_ECODE_GS_GT2+DWC_ECODE_TYPE_CLOSE+DWC_ECODE_TYPE_ALLOC;
        break;
    }

    DWC_Printf(DWC_REPORTFLAG_DEBUG, "Connection was closed (reason %d).\n", reason);

    if (!dwcError){
        // Obtain connection data
	    conninfo = (DWCConnectionInfo *)gt2GetConnectionData(connection);

        if (!conninfo){
            // The case where gt2CloseSocket is called from within this callback and returned here. Do nothing.

            // While the library will not call it, if the user calls a DWC_ShutdownFriendsMatch() within the callback, come here.

            return;
        }
        
        aid = conninfo->aid;  // Backup AID

        // Record whether the AID is from a matchmaking completed host
        if (stpDwcCnt->matchcnt.validAidBitmap & (1 << aid))
             aidValid = TRUE;
        else aidValid = FALSE;

        // Clears the transport connection structure
        DWCi_ClearTransConnection(aid);

        DWC_Printf(DWC_REPORTFLAG_DEBUG, "aid = %d (validity %d).\n",
                   aid, aidValid);

        // If in a server-client matchmaking, record that the server has closed.

        // If a client, aid = 0 is always a server, so this alone can be used to make the determination.
        if (((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) &&
             (reason == GT2LocalClose)) ||
            ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL) &&
             (aid == 0))){
            isServer = TRUE;
        }

        // Remove an AID from the AID list and remove the blank entries.
        // Perform similar removal operation on the profile ID list.
        profileID = DWCi_DeleteAID(aid);

        // [todo]
        // Memory should be deallocated here.
    	stGt2ConnectionList[conninfo->index] = NULL;

        if ( stpDwcCnt->matchcnt.gt2NumConnection > 0 )
        {
        stpDwcCnt->matchcnt.gt2NumConnection--;
        }
        if ( stpDwcCnt->matchcnt.qr2NNFinishCount > 0 )
        {
        stpDwcCnt->matchcnt.qr2NNFinishCount--;
    }
    }

    if (!stpDwcCnt->ownCloseFlag &&
        (stpDwcCnt->state == DWC_STATE_CONNECTED) && !aidValid){
        // When a newly-connected client cancels matchmaking during server-client matchmaking.

        // Or, when response has disappeared even for a newly-connected client when matchmaking has completed and synchronization adjustment is in progress.

        if ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) &&
            (dwcError == DWC_ERROR_NONE)){
            // During synchronous adjustment, there are cases in which gpStatus is set to the number of players including the newly-connected clients when an already-connected client is closed, so set GP status to the number of connected players here.



            (void)DWCi_GPSetServerStatus();
            
            // The server-client matchmaking server sends cancellation notification to the already-connected clients.

            DWCi_ProcessMatchSCClosing(profileID);
        }

        DWC_Printf(DWC_REPORTFLAG_DEBUG, "Closing process by matching SC.\n");
        return;
    }
    else if (DWCi_ProcessMatchClosing(dwcError, errorCode, profileID)){
        // When a connection is closed during matchmaking, processing for matchmaking skips the process ahead of this one.

        DWC_Printf(DWC_REPORTFLAG_DEBUG, "Closing process by matching.\n");
        return;
    }

    if (dwcError){
        // If there is an error, process it here
        DWCi_SetError(dwcError,  errorCode+DWC_ECODE_SEQ_MATCH);
        return;
    }


    // For friend specified or unspecified matchmaking, control will not arrive here or beyond unless matchmaking has completed.
    // When using server-client matchmaking, control only arrives here if the already-connected host is closed after its own connection is completed.


    // [arakit] main 051010
    if ((!stpDwcCnt->ownCloseFlag) &&
        ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV) ||
         (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_CL)) &&
        (stpDwcCnt->matchcnt.sbPidList[stpDwcCnt->matchcnt.gt2NumConnection+2] != 0)){
        // Make an adjustment so that the list will not become misaligned in server-client matchmaking when a connected client closes a connection before the new client is connected.


        // Since the active AID bitmap will be changed by the next function, temporarily set the AID so that the AID = 0 bit is not disabled.

        stpDwcCnt->matchcnt.aidList[stpDwcCnt->matchcnt.gt2NumConnection+1] =
            stpDwcCnt->matchcnt.aidList[stpDwcCnt->matchcnt.gt2NumConnection+2];

        // Shift the data for the newly connected client up on the list
        (void)DWCi_DeleteHostByIndex(stpDwcCnt->matchcnt.gt2NumConnection+1,
                                     stpDwcCnt->matchcnt.gt2NumConnection+3);
    }
    // [arakit] main 051010
        
    if (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV){
        // for the server-client matchmaking server
        if (!stpDwcCnt->ownCloseFlag){
            // If not closed through DWC_CloseAllConnectionsHard(), set the decrease in the number of connected players to GP status.

            (void)DWCi_GPSetServerStatus();
        }
        else if (stpDwcCnt->matchcnt.gt2NumConnection == 0){
            // If the close operation has completed through DWC_CloseAllConnectionsHard(), set the GP status to "online."

            (void)DWCi_SetGPStatus(DWC_STATUS_ONLINE, "", NULL);
        }
    }
    else if (stpDwcCnt->matchcnt.gt2NumConnection == 0){
        // Outside of the server-client matchmaking server, set GP status to "online" once all connections has closed.

        (void)DWCi_SetGPStatus(DWC_STATUS_ONLINE, "", NULL);
    }

    for (i = 0; i < stpDwcCnt->matchcnt.gt2NumConnection+1; i++){
         DWC_Printf(DWC_REPORTFLAG_DEBUG,
                    "aid[%d] = %d, pid[%d] = %u\n",
                    i, stpDwcCnt->matchcnt.aidList[i],
                    i, stpDwcCnt->matchcnt.sbPidList[i]);
    }

    if ((stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_ANYBODY) ||
        (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_FRIEND)){
        // For friend specified or unspecified matchmaking, decrease the number of requested players to mirror the number of current connection, and make sure there are no reservations from clients.

        stpDwcCnt->matchcnt.qr2NumEntry = stpDwcCnt->matchcnt.qr2NNFinishCount;

        // Notifies the GameSpy server of changes in status
        qr2_send_statechanged(stpDwcCnt->matchcnt.qr2Obj);
    }

    if (stpDwcCnt->closedCallback && aidValid){
        // Calls the callback given by the game.
        // Do not call a callback for clients that have not finished connecting in server-client matchmaking.

        stpDwcCnt->closedCallback(dwcError,
                                  reason == GT2LocalClose ? TRUE : FALSE,
                                  isServer,
                                  aid,
                                  DWCi_GetFriendListIndex(profileID),
                                  stpDwcCnt->closedParam);
    }

    // The server in the server-client matchmaking is not affected when the connection is closed and the number of connection host becomes 0, so it will leave here.

    if (!stpDwcCnt->ownCloseFlag &&
        (stpDwcCnt->matchcnt.qr2MatchType == DWC_MATCH_TYPE_SC_SV))
        return;

    if (!stpDwcCnt->matchcnt.gt2NumConnection){
        // Also free the region used by NN for server-client matchmaking when all connections have closed.

		DWCi_NNFreeNegotiateList();

        // QR2 key data is cleared so that another client will not search the remaining QR2 key data and send a reserve command.

        DWCi_ClearQR2Key();

        DWCi_SetState(DWC_STATE_ONLINE);  // Returns to login mode
    }
}


/*---------------------------------------------------------------------------*
  GT2 PING callback
  Arguments    : connection  Structure pointers for the PING completed connection
                 latency     Connection latency to the target host
  Return value : None
  Use          : GT2 PING callback
 *---------------------------------------------------------------------------*/
static void DWCi_GT2PingCallback(GT2Connection connection, int latency)
{
#pragma unused(connection)
    
	DWC_Printf(DWC_REPORTFLAG_TRANSPORT, "Ping: %dms\n", latency);

	// Ping callback set by DWC transport
    DWCi_PingCallback( connection, latency );
}


/*---------------------------------------------------------------------------*
  GT2 socket error callback function
  Argument     : socket  GT2Socket object
  Return value : None
  Use          : GT2 socket error callback
 *---------------------------------------------------------------------------*/
static void DWCi_GT2SocketErrorCallback(GT2Socket socket)
{

    stLastSocketError = GOAGetLastError(gt2GetSocketSOCKET(socket));

    DWC_Printf(DWC_REPORTFLAG_ERROR, "Socket fatal error! (%d)\n",
               stLastSocketError);

    // This may occur during matchmaking, but matchmake close process is not called because it will be handled as a fatal error.

    DWCi_SetError(DWC_ERROR_FATAL, DWC_ECODE_SEQ_ETC+DWC_ECODE_GS_GT2+DWC_ECODE_TYPE_SO_SOCKET);

    // Must be cleared to NULL because sockets are closed by gti2SocketError() when there is a socket error!

    stpDwcCnt->gt2Socket = NULL;
}
