/*---------------------------------------------------------------------------*
  Project:  NitroDWC public include file
  File:     dwc_gdb.h

  Copyright 2005-2007 Nintendo. All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law. They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

 *---------------------------------------------------------------------------*/

#ifndef DWC_GDB_H_
#define DWC_GDB_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <dwc.h>
#include <gs/nonport.h>
#include <gs/sake/sake.h>
#include <nitro/os.h>
#include <nitro/types.h>

/* -------------------------------------------------------------------------
        define
   ------------------------------------------------------------------------- */
#if defined(_NITRO)
typedef s32 DWCTick;
#endif

/* -------------------------------------------------------------------------
        enum
   ------------------------------------------------------------------------- */

/// Enumerator type that shows the field type.
typedef enum {
	DWC_GDB_FIELD_TYPE_BYTE,			///< 1-byte unsigned integer.
	DWC_GDB_FIELD_TYPE_SHORT,			///< 2-byte signed integer.
	DWC_GDB_FIELD_TYPE_INT,				///< 4-byte signed integer.
	DWC_GDB_FIELD_TYPE_FLOAT,			///< 8-byte floating point number.
	DWC_GDB_FIELD_TYPE_ASCII_STRING,	///< String of single-byte characters.
	DWC_GDB_FIELD_TYPE_UNICODE_STRING,	///< String of double-byte characters.
	DWC_GDB_FIELD_TYPE_BOOLEAN,			///< Boolean value.
	DWC_GDB_FIELD_TYPE_DATE_AND_TIME,	///< Time indicated in Unix time.
	DWC_GDB_FIELD_TYPE_BINARY_DATA,		///< Binary data.
	DWC_GDB_FIELD_TYPE_NUM_FIELD_TYPES
} DWCGdbFieldType;

/// Enumerator type that shows errors.
typedef enum {
	DWC_GDB_ERROR_NONE = 0,					///< Completed normally.
	DWC_GDB_ERROR_OUT_OF_MEMORY = 1,		///< Could not allocate memory from the allocator given by DWC_Init.
	DWC_GDB_ERROR_NOT_AVAILABLE = 2,		///< 
	DWC_GDB_ERROR_CORE_SHUTDOWN = 3,		///< 
	DWC_GDB_ERROR_NOT_LOGIN = 4,			///< Not properly logged in to Nintendo Wi-Fi Connection.
	DWC_GDB_ERROR_NOT_AUTHENTICATED = 5,	///< Not properly logged in to Nintendo Wi-Fi Connection.
	DWC_GDB_ERROR_BAD_INPUT = 6,			///< 
	DWC_GDB_ERROR_BAD_TABLENAME = 7,		///< 
	DWC_GDB_ERROR_BAD_FIELDS = 8,			///< 
	DWC_GDB_ERROR_BAD_NUM_FIELDS = 9,		///< 
	DWC_GDB_ERROR_BAD_FIELD_NAME = 10,		///< 
	DWC_GDB_ERROR_BAD_FIELD_TYPE = 11,		///< 
	DWC_GDB_ERROR_BAD_FIELD_VALUE = 12,		///< 
	DWC_GDB_ERROR_BAD_OFFSET = 13,			///< 
	DWC_GDB_ERROR_BAD_MAX = 14,				///< 
	DWC_GDB_ERROR_BAD_RECORDIDS = 15,		///< 
	DWC_GDB_ERROR_BAD_NUM_RECORDIDS = 16,	///< 
	DWC_GDB_ERROR_UNKNOWN = 17,				///< 
	DWC_GDB_ERROR_ALREADY_INITIALIZED = 18,	///< Already initialized.
	DWC_GDB_ERROR_NOT_INITIALIZED = 19,		///< Not initialized.
	DWC_GDB_ERROR_IN_ASYNC_PROCESS = 20,	///< Asynchronous process in progress.
	DWC_GDB_ERROR_GHTTP = 21,				///< A GHTTP error occurred.
	DWC_GDB_ERROR_IN_DWC_ERROR = 22			///< A DWC error has occurred. Take actions to deal with the error.
} DWCGdbError;

/// Enumerator type that shows asynchronous processing results.
typedef enum {
	DWC_GDB_ASYNC_RESULT_NONE = 0,					///< Asynchronous processing has not yet completed.
	DWC_GDB_ASYNC_RESULT_SUCCESS = 1,				///< Success.
	DWC_GDB_ASYNC_RESULT_SECRET_KEY_INVALID = 2,
	DWC_GDB_ASYNC_RESULT_SERVICE_DISABLED = 3,
	DWC_GDB_ASYNC_RESULT_CONNECTION_TIMEOUT = 4,
	DWC_GDB_ASYNC_RESULT_CONNECTION_ERROR = 5,
	DWC_GDB_ASYNC_RESULT_MALFORMED_RESPONSE = 6,
	DWC_GDB_ASYNC_RESULT_OUT_OF_MEMORY = 7,
	DWC_GDB_ASYNC_RESULT_DATABASE_UNAVAILABLE = 8,
	DWC_GDB_ASYNC_RESULT_LOGIN_TICKET_INVALID = 9,
	DWC_GDB_ASYNC_RESULT_LOGIN_TICKET_EXPIRED = 10,
	DWC_GDB_ASYNC_RESULT_TABLE_NOT_FOUND = 11,
	DWC_GDB_ASYNC_RESULT_RECORD_NOT_FOUND = 12,
	DWC_GDB_ASYNC_RESULT_FIELD_NOT_FOUND = 13,
	DWC_GDB_ASYNC_RESULT_FIELD_TYPE_INVALID = 14,
	DWC_GDB_ASYNC_RESULT_NO_PERMISSION = 15,
	DWC_GDB_ASYNC_RESULT_RECORD_LIMIT_REACHED = 16,
	DWC_GDB_ASYNC_RESULT_ALREADY_RATED = 17,
	DWC_GDB_ASYNC_RESULT_NOT_RATEABLE = 18,
	DWC_GDB_ASYNC_RESULT_NOT_OWNED = 19,
	DWC_GDB_ASYNC_RESULT_FILTER_INVALID = 20,
	DWC_GDB_ASYNC_RESULT_SORT_INVALID = 21,
	DWC_GDB_ASYNC_RESULT_UNKNOWN_ERROR = 22,
	DWC_GDB_ASYNC_RESULT_BAD_HTTP_METHOD = 23,
	DWC_GDB_ASYNC_RESULT_BAD_FILE_COUNT = 24,
	DWC_GDB_ASYNC_RESULT_MISSING_PARAMETER = 25,
	DWC_GDB_ASYNC_RESULT_FILE_NOT_FOUND = 26,
	DWC_GDB_ASYNC_RESULT_FILE_TOO_LARGE = 27,
	DWC_GDB_ASYNC_RESULT_FILE_UNKNOWN_ERROR = 28,
	DWC_GDB_ASYNC_RESULT_GHTTP_ERROR = 29,			///< A GHTTP error occurred.
	DWC_GDB_ASYNC_RESULT_TARGET_FILTER_INVALID = 30,
	DWC_GDB_ASYNC_RESULT_SERVER_ERROR = 31
} DWCGdbAsyncResult;

/// Enumerator type that shows the DWCGdb library state.
typedef enum {
	DWC_GDB_STATE_UNINITIALIZED,	///< Uninitialized state
	DWC_GDB_STATE_IDLE,				///< Initialized, and no asynchronous processes are in progress.
	DWC_GDB_STATE_IN_ASYNC_PROCESS,	///< Asynchronous processes are in progress.
	DWC_GDB_STATE_ERROR_OCCURED		///< An error has occurred.
} DWCGdbState;


/* -------------------------------------------------------------------------
        struct
   ------------------------------------------------------------------------- */

/// Values for the binary data type.
typedef struct {
	u8*		data;		///< Data content. This region is released when exiting a callback.
	s32     size;		///< Data size.
} DWCGdbBinaryData;

/// Show field values.
typedef union {
	u8		int_u8;			///< 1-byte unsigned integer.
	s16		int_s16;		///< 2-byte signed integer.
	s32		int_s32;		///< 4-byte signed integer.
	f32		float_f64;		///< 8-byte floating point number.
	char*	ascii_string;	///< String of single-byte characters.
	u16*	wide_string;	///< String of double-byte characters.
	int		boolean;		///< Boolean value.
	DWCTick	datetime;		///< Time indicated in Unix time.
	DWCGdbBinaryData	binary_data;	///< Binary data.
} DWCGdbValue;

/// Show fields.
typedef struct {
	char*		name;		///< Field name.
	DWCGdbFieldType type;	///< Field type.
	DWCGdbValue	value;		///< Field value.
} DWCGdbField;

/// Show search conditions.
typedef struct {
	char*	filter;			///< Perform the same actions as a SQL "WHERE" statement. This is treated as unspecified if set to NULL.
	char*	sort;			///< Perform the same actions as a SQL "ORDER BY" statement. This is treated as unspecified if set to NULL.
	int		offset;			///< Specify the number of the search result to be obtained first.
	int		max;			///< Specify the maximum number of search results to be obtained.
	char*	target_filter;	///< In order to obtain surrounding records using surrounding_num, this filter must be set to search for a single record only.
							///< You can pass NULL here if it is unused.
	int		surrounding_num; ///< This is used in combination with target_filter. When a value of 1 or greater is specified, the search results will be obtained along with the specified number of records both above and below.
	int*	ownerids;		///< Specifies an array of profile IDs for the authors of the records that will be searched. You can pass NULL here if ownerid_num is set to zero.
	int		ownerid_num;	///< Specifies the length of the array specified by ownerids. You can enter zero here if it is unused.
	BOOL	cache_flag;		///< Indicates if search results will be cached on the server.
} DWCGdbSearchCond;

/* -------------------------------------------------------------------------
        typedef - callback
   ------------------------------------------------------------------------- */

/**
 *	Callback function when asynchronous processing results and records are gotten.
 *	
 *	Fields passed as arguments to the callback are deallocated when the callback exits, so copy important data inside the callback.
 *	
 *	
 *	@param record_num	The number of records.
 *	@param records		The record array.
 *	@param user_param	Parameters passed to the asynchronous process when it was run.
*/
typedef void (*DWCGdbGetRecordsCallback)(int record_num, DWCGdbField** records, void* user_param);

/**
 *	Callback function when asynchronous processing results and files are gotten.
 *	
 *	When TRUE is given as the clear_buf argument to DWC_GdbDownloadFileAsync, the region given as the data argument is deallocated when the callback exists.
 *	It will not be deallocated when FALSE is given, so use DWC_Free to deallocate it at the appropriate time.
 *	
 *	@param data			Gotten data.
 *	@param size			Gotten data size.
 *	@param user_param	Parameters passed to the asynchronous process when it was run.
*/
typedef void (*DWCGdbDownloadFileCallback)(const void* data, int size, void* user_param);


/* -------------------------------------------------------------------------
        function - external
   ------------------------------------------------------------------------- */

//--- Auto Function Prototype --- Don't comment here.
extern DWCGdbError DWC_GdbInitialize(int game_id, const DWCUserData* userdata);
extern DWCGdbError DWC_GdbShutdown();
extern void DWC_GdbProcess();
extern DWCGdbState DWC_GdbGetState();
extern DWCGdbAsyncResult DWC_GdbGetAsyncResult();
extern DWCGdbField* DWC_GdbGetFieldByName(const char* field_name, DWCGdbField* fields, int field_num);
extern DWCGdbError DWC_GdbCreateRecordAsync(const char* table_name, DWCGdbField* fields, int field_num, int* record_id);
extern DWCGdbError DWC_GdbDeleteRecordAsync(const char* table_name, int record_id);
extern DWCGdbError DWC_GdbUpdateRecordAsync(const char* table_name, int record_id, DWCGdbField* fields, int field_num);
extern DWCGdbError DWC_GdbDownloadFileAsync(int file_id, int buf_size, BOOL clear_buf, DWCGdbDownloadFileCallback callback, void* user_param);
extern DWCGdbError DWC_GdbUploadFileAsync(const void* data, int size, const char* file_name, int* file_id);
extern DWCGdbError DWC_GdbGetMyRecordsAsync(const char* table_name, const char** field_names, int field_num, DWCGdbGetRecordsCallback callback, void* user_param);
extern DWCGdbError DWC_GdbGetRecordLimitAsync(const char* table_name, int* limit_num, int* owned_num);
extern DWCGdbError DWC_GdbGetRecordsAsync(const char* table_name, const int* record_ids, int record_num, const char** field_names, int field_num, DWCGdbGetRecordsCallback callback, void* user_param);
extern DWCGdbError DWC_GdbRateRecordAsync(const char* table_name, int record_id, u8 rating);
extern DWCGdbError DWC_GdbSearchRecordsAsync(const char* table_name, const char** field_names, int field_num, const DWCGdbSearchCond* search_cond, DWCGdbGetRecordsCallback callback, void* user_param);
extern DWCGdbError DWC_GdbGetRandomRecordAsync(const char* table_name, const char** field_names, int field_num, const char* filter, DWCGdbGetRecordsCallback callback, void* user_param);
extern DWCGdbError DWC_GdbGetRecordCountAsync(const char* table_name, const char* filter, BOOL cache_flag, int* count);
extern int DWC_GdbUCS2ToUTF8Str(const u16* src, char* dst, const unsigned int dstlen);
//--- End of Auto Function Prototype



#ifdef __cplusplus
}
#endif

#endif // DWC_GDB_H_
