/*---------------------------------------------------------------------------*
  Project:  NitroDWC - base - dwc_error
  File:     dwc_error.h

  Copyright 2005 Nintendo. All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_error.h,v $
  Revision 1.38  2007/04/06 13:02:13  takayama
  Reviewed error definitions for illegal character string check function.

  Revision 1.37  2007/03/28 09:43:46  nakata
  Revisions related to DWC_ECODE_TYPE_PROF.

  Revision 1.36  2006/06/22 02:03:17  nakata
  Removed the insufficient buffer error in the Download Library. (We don't want to increase the types of DWCErrors.)

  Revision 1.35  2006/06/22 00:49:17  nakata
  Added an insufficient buffer error in the Download Library.

  Revision 1.34  2006/06/01 04:48:49  takayama
  Fixed the problem where a warning was appearing when compiling

  Revision 1.33  2006/05/29 01:00:42  nakata
  Deleted an unnecessary error code related to DWC_Nd

  Revision 1.32  2006/05/25 09:06:53  nakata
  Added DWC_ERROR_SVL_HTTP

  Revision 1.31  2006/05/25 09:05:36  takayama
  Separated GHTTP library errors from FriendsMatch library errors to increase independence from each other.
  

  Revision 1.30  2006/05/25 05:09:50  nakata
  Made changes following the addition of DWC error return functionality to DWC_Nd and DWC_SVL.

  Revision 1.29  2006/05/17 00:50:34  nakata
  Modified the DWC_Nd error constant names

  Revision 1.28  2006/04/28 12:25:13  nakata
  Made revisions in accordance with the changes to the constant name

  Revision 1.27  2006/04/28 08:16:51  nakata
  Eliminated the Nd server error number (no longer needed)

  Revision 1.26  2006/04/27 07:33:04  nakata
  Changed the UNKNOWN error code for Nd library.

  Revision 1.25  2006/04/27 05:15:25  nakata
  Added error codes for the Nd library

  Revision 1.24  2006/04/26 10:52:17  nakata
  Added error codes for the extended features.

  Revision 1.23  2006/01/23 04:50:43  arakit
  Revised comments to match standardized terminology.

  Revision 1.22  2005/12/26 23:59:55  arakit
  Corrected an error in a comment

  Revision 1.21  2005/10/24 12:14:49  arakit
  Added the DWC_ERROR_SERVER_FULL error to show that, during server-client matchmaking, the server has exceeded its client quota.
  

  Revision 1.20  2005/10/20 09:59:45  sasakit
  Added GT2-related errors.

  Revision 1.19  2005/10/14 08:43:23  onozawa
  Added GHTTP error codes.

  Revision 1.18  2005/10/14 06:58:31  arakit
  Added more GHTTP error codes.

  Revision 1.17  2005/10/14 06:41:37  arakit
  Added GHTTP error codes.

  Revision 1.16  2005/10/11 04:08:18  arakit
  Added the DWC_GetLastErrorEx function to allow the additional retrieval of an error processing type.

  Revision 1.15  2005/10/05 09:29:43  arakit
  Added a matchmaking option to block matchmaking after it has completed, and return a dedicated error to blocked clients, during server-client matchmaking.
  

  Revision 1.14  2005/10/03 05:06:49  arakit
  Changed DWC_ECODE_SEQ_TRANSPORT to DWC_ECODE_SEQ_ETC.

  Revision 1.13  2005/09/30 02:49:04  arakit
  Added error code for failed connections to server/client type.

  Revision 1.12  2005/09/28 12:40:54  arakit
  Added error for specified number of failures of NAT negotiation.

  Revision 1.11  2005/09/24 12:57:10  arakit
  Added error for exceeding max. number of connections.

  Revision 1.10  2005/09/13 07:35:19  sasakit
  Added DWC_ERROR_DISCONNECTED to error state.

  Revision 1.9  2005/09/06 09:12:38  sasakit
  Added error processing for ConnectInet.

  Revision 1.8  2005/09/01 12:15:16  arakit
  Corrected comments regarding error.

  Revision 1.7  2005/08/29 06:34:51  arakit
  Created socketErrorCallback function for gt2.

  Revision 1.6  08/26/2005 09:15:22  arakit
  Reorganized the checks on ASSERT and module control variables.
  - Changed code so that arguments of the external function DWC_ShutdownFriendsMatch() are not taken.
  Also, made it so this function clears the control variables for each module to NULL.
  - Changed the error processing function and inserted error setting and checking where necessary.

  Revision 1.5  2005/08/20 07:01:19  sasakit
  Format of header include guards has been unified.
  Changed to bm/dwc_init.h -> bm/dwc_bm_init.h
  Added a copyright to the header.
  Namespacing for structures has been made as close to the rules as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files.


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_ERROR_H_
#define DWC_ERROR_H_

#ifdef __cplusplus
extern "C" {
#endif

//----------------------------------------------------------------------------
// defines
//----------------------------------------------------------------------------


//----------------------------------------------------------------------------
// enum
//----------------------------------------------------------------------------
// Error enumerator
typedef enum {
    DWC_ERROR_NONE = 0,            // No error
    DWC_ERROR_DS_MEMORY_ANY,       // Errors related to system save data
    DWC_ERROR_AUTH_ANY,            // Errors related to authentication
    DWC_ERROR_AUTH_OUT_OF_SERVICE, // Exit service
    DWC_ERROR_AUTH_STOP_SERVICE,   // temporary service interruption
    DWC_ERROR_AC_ANY,              // Errors related to automatic connections
    DWC_ERROR_NETWORK,             // Other network errors
    DWC_ERROR_GHTTP_ANY,           // GHTTP (HTTP communication)-related errors
    DWC_ERROR_DISCONNECTED,        // Disconnected
    DWC_ERROR_FATAL,               // fatal error

    // [arakit] main 051011
    // Minor error in sequence (DWCErrorType = DWC_ETYPE_LIGHT)
    DWC_ERROR_FRIENDS_SHORTAGE,    // Attempted to start a friend-specified peer-matchmaking when there is insufficient number of valid friends
    DWC_ERROR_NOT_FRIEND_SERVER,   // The friend specified in the server is not a friend with others, or the server is not set during server-client matchmaking.
    DWC_ERROR_MO_SC_CONNECT_BLOCK, // Connection is denied by the server in the matchmaking option of the server-client matchmaking.
    // [arakit] main 051011
    // [arakit] main 051024
    DWC_ERROR_SERVER_FULL,         // The server-client matchmaking server is full
	
	// [nakata] Added error types for the Nd library
	DWC_ERROR_ND_ANY,
	DWC_ERROR_ND_HTTP,
	
	// [nakata] Added error types for the SVL library
	DWC_ERROR_SVL_ANY,
	DWC_ERROR_SVL_HTTP,
    
    // [nakata] Added error types for illegal character string checks
    DWC_ERROR_PROF_ANY,
    DWC_ERROR_PROF_HTTP,
	
	// [masuda] gdb library error
	DWC_ERROR_GDB_ANY,
    
    // A client-to-client connection notification may have failed
    DWC_ERROR_MATCH_NOTICE,
	
    DWC_ERROR_NUM
} DWCError;

// [arakit] main 051010
// Error type indicating processing required when an error is detected
typedef enum {
    DWC_ETYPE_NO_ERROR = 0,   // No error
    DWC_ETYPE_LIGHT,          // Only game specific displays; display of error code is unnecessary
    DWC_ETYPE_SHOW_ERROR,     // Display only the error codes
    DWC_ETYPE_SHUTDOWN_FM,    // It is necessary to call the DWC_ShutdownFriendsMatch function to terminate the FriendsMatch library.
                              // Error codes must also be displayed.
    DWC_ETYPE_SHUTDOWN_GHTTP, // It is necessary to call the DWC_ShutdownGHTTP function to terminate the GHTTP library.
                              // Error codes must also be displayed.
    DWC_ETYPE_SHUTDOWN_ND,    // DWC_Nd library must be closed by calling the DWC_NdCleanupAsync function.
                              // Error codes must also be displayed.
    DWC_ETYPE_DISCONNECT,     // If in the middle of FriendsMatch operation, the DWC_ShutdownFriendsMatch function must be called, and the connection must be terminated using the DWC_CleanupInet function.
                              //Error codes must also be displayed.
    DWC_ETYPE_FATAL,          // This is equivalent to a fatal error. Prompt user to turn off power.
                              // Error codes must also be displayed.
    DWC_ETYPE_NUM
} DWCErrorType;
// [arakit] main 051010

// Individual elements of dwc_base error codes for debugging:
enum {
    // Which sequence did this error occur in?
    DWC_ECODE_SEQ_LOGIN          = (-60000),  // Error at login
    DWC_ECODE_SEQ_FRIEND         = (-70000),  // Error at friend management
    DWC_ECODE_SEQ_MATCH          = (-80000),  // Error during matchmaking
    DWC_ECODE_SEQ_ETC            = (-90000),  // Error during any other operations

    // If this is a GameSpy error, which SDK caused the error?
    DWC_ECODE_GS_GP              =  (-1000),  // GameSpy GP error
    DWC_ECODE_GS_PERS            =  (-2000),  // GameSpy persistent error
    DWC_ECODE_GS_STATS           =  (-3000),  // GameSpy stats error
    DWC_ECODE_GS_QR2             =  (-4000),  // GameSpy QR2 error
    DWC_ECODE_GS_SB              =  (-5000),  // GameSpy server browsing error
    DWC_ECODE_GS_NN              =  (-6000),  // GameSpy NAT negotiation error
    DWC_ECODE_GS_GT2             =  (-7000),  // GameSpy gt2 error
    DWC_ECODE_GS_HTTP            =  (-8000),  // GameSpy HTTP error
    DWC_ECODE_GS_ETC             =  (-9000),  // Errors from miscellaneous GameSpy SDK

    // Standard error types
    DWC_ECODE_TYPE_NETWORK       =   ( -10),  // Network troubles
    DWC_ECODE_TYPE_SERVER        =   ( -20),  // GameSpy server troubles
    DWC_ECODE_TYPE_DNS           =   ( -30),  // DNS troubles
    DWC_ECODE_TYPE_DATA          =   ( -40),  // Received invalid data
    DWC_ECODE_TYPE_SOCKET        =   ( -50),  // Socket communication error
    DWC_ECODE_TYPE_BIND          =   ( -60),  // Socket bind error
    DWC_ECODE_TYPE_TIMEOUT       =   ( -70),  // Timeout occurred
    DWC_ECODE_TYPE_PEER          =   ( -80),  // Problem with 1-to-1 communications
    DWC_ECODE_TYPE_CONN_OVER     =   (-100),  // Number of connections exceeded
    DWC_ECODE_TYPE_STATS_AUTH    =   (-200),  // STATS server login error
    DWC_ECODE_TYPE_STATS_LOAD    =   (-210),  // STATS server data load error
    DWC_ECODE_TYPE_STATS_SAVE    =   (-220),  // STATS server data save error
    DWC_ECODE_TYPE_NOT_FRIEND    =   (-400),  // The other party specified is not mutually registered as a friend
    DWC_ECODE_TYPE_OTHER         =   (-410),  // The other party has terminated the connection (mainly during server-client matchmaking)
    DWC_ECODE_TYPE_MUCH_FAILURE  =   (-420),  // NAT negotiations have failed for the designated number of times or more
    DWC_ECODE_TYPE_SC_CL_FAIL    =   (-430),  // Client failed to connect during server-client matchmaking
    DWC_ECODE_TYPE_MATCH_NOTICE  =   (-440),  // A client-to-client connection notification may have failed
    DWC_ECODE_TYPE_CLOSE         =   (-600),  // Errors at the close of the connection
    DWC_ECODE_TYPE_TRANS_HEADER  =   (-610),  // Reliable data received in an invalid receive state
    DWC_ECODE_TYPE_TRANS_BODY    =   (-620),  // Receive buffer overflow
    DWC_ECODE_TYPE_TRANS_SEND    =   (-630),  // Reliable transmission failed
    DWC_ECODE_TYPE_TRANS_UNKNOWN_PEER =   (-640), ///< Reception from a gt2 connection unrecognized by the local host
    DWC_ECODE_TYPE_AC_FATAL      =   (-700),  // Error group used by AC during AC processing. In this case, the low order digits represent the dedicated state value.
    DWC_ECODE_TYPE_OPEN_FILE     =   (-800),  // GHTTP file open failed
    DWC_ECODE_TYPE_INVALID_POST  =   (-810),  // Invalid GHTTP transfer
    DWC_ECODE_TYPE_REQ_INVALID   =   (-820),  // Invalid GHTTP file name or other information
    DWC_ECODE_TYPE_UNSPECIFIED   =   (-830),  // Unspecified GHTTP error
    DWC_ECODE_TYPE_BUFF_OVER     =   (-840),  // GHTTP buffer overflow
    DWC_ECODE_TYPE_PARSE_URL     =   (-850),  // GHTTP URL parsing error
    DWC_ECODE_TYPE_BAD_RESPONSE  =   (-860),  // Bad response from GHTTP server
    DWC_ECODE_TYPE_REJECTED      =   (-870),  // Requests from GHTTP server rejected
    DWC_ECODE_TYPE_FILE_RW       =   (-880),  // GHTTP local file read/write error
    DWC_ECODE_TYPE_INCOMPLETE    =   (-890),  // GHTTP download has halted
    DWC_ECODE_TYPE_TO_BIG        =   (-900),  // The GHTTP file size is too big and cannot be downloaded
    DWC_ECODE_TYPE_ENCRYPTION    =   (-910),  // GHTTP encryption error
	
    // Specialized categories of Fatal Error
    DWC_ECODE_TYPE_ALLOC         =     (-1),  // Memory allocation failure
    DWC_ECODE_TYPE_PARAM         =     (-2),  // Parameter error
    DWC_ECODE_TYPE_SO_SOCKET     =     (-3),  // GameSpy gt2 socket error caused by SO error
    DWC_ECODE_TYPE_NOT_INIT      =     (-4),  // Library not initialized.
    DWC_ECODE_TYPE_DUP_INIT      =     (-5),  // Library initialized twice.
    DWC_ECODE_TYPE_WM_INIT       =     (-6),  // WM initialization failed.
    DWC_ECODE_TYPE_UNEXPECTED    =     (-9),  // Unexpected state, or an unknown GameSpy error

	// 30000 error code definition (for extended features)
	DWC_ECODE_SEQ_ADDINS        =   (-30000), // Expanded feature error
	
	DWC_ECODE_FUNC_ND            =   (-1000), // Region for DWC_Nd
    DWC_ECODE_FUNC_PROF          =   (-3000), // Illegal string check region
	
	DWC_ECODE_TYPE_ND_ALLOC      =   ( -1), // Memory allocation failure
	DWC_ECODE_TYPE_ND_FATAL      =   ( -9), // Fatal error
	DWC_ECODE_TYPE_ND_BUSY       =   (-10), // A new request was made in the middle of a download
	DWC_ECODE_TYPE_ND_HTTP       =   (-20), // HTTP communication failed
	DWC_ECODE_TYPE_ND_BUFFULL    =   (-30), // Insufficient HTTP communications buffer
	DWC_ECODE_TYPE_ND_SERVER     =   (  0), // The server has returned an error code

	DWC_ECODE_TYPE_PROF_CONN     =   ( -10),// There was a problem connecting to the server during an illegal string check
	DWC_ECODE_TYPE_PROF_PARSE    =   ( -20),// Incorrect server response during an illegal string check
	DWC_ECODE_TYPE_PROF_OTHER    =   ( -30) // A miscellaneous error occurred during an illegal string check
};


//----------------------------------------------------------------------------
// Function - external
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  error acquisition function
  Arguments　:errorCode: Pointer to the error code storage location. Pass NULL unless otherwise required.
  Returns:Error types
  Application　:Gets the last communication error type and error code.
 *---------------------------------------------------------------------------*/
extern DWCError DWC_GetLastError(int* errorCode);


// [arakit] main 051011
/*---------------------------------------------------------------------------*
  Expanded error acquisition function
  Arguments　:errorCode: Pointer to the error code storage location. Pass NULL unless otherwise required.
          errorType: Pointer to the error handling type storage location Pass NULL unless otherwise required.
  Returns:Error types
  Application　:Get the last communication error type, error code and error handling type.
 *---------------------------------------------------------------------------*/
extern DWCError DWC_GetLastErrorEx(int* errorCode, DWCErrorType* errorType);
// [arakit] main 051011


/*---------------------------------------------------------------------------*
  Clear error function
  Arguments　:None.
  Returns:None.
  Application　:Clear records of communication errors. Fatal errors cannot be cleared.
 *---------------------------------------------------------------------------*/
extern void DWC_ClearError(void);


//----------------------------------------------------------------------------
// Function - internal
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  Error check function
  Arguments　:None.
  Returns:TRUE: Error, FALSE: No error
  Application　:Check whether or not a communication error has occurred
 *---------------------------------------------------------------------------*/
extern BOOL DWCi_IsError(void);


/*---------------------------------------------------------------------------*
  Error set function
  Arguments　:error: Error type
          errorCode: Error code representing detailed error information
  Returns:None.
  Application　:Record occurrences of communication errors. Fatal errors cannot be overwritten.
 *---------------------------------------------------------------------------*/
extern void DWCi_SetError(DWCError error, int errorCode);


#ifdef __cplusplus
}
#endif


#endif // DWC_ERROR_H_
