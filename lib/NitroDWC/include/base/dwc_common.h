/*---------------------------------------------------------------------------*
  Project:  NitroDWC - base - dwc_common
  File:     dwc_common.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_common.h,v $
  Revision 1.11  2005/12/26 06:43:20  nakata
  Moved ingamesn check functions from dwc_common.c to dwc_login.c.

  Revision 1.10  2005/12/26 04:23:18  nakata
  Added NAS return code 40 related functions to Auth.
  Added DWC_GetIngamesnCheckResult() to dwc_common.c/dwc_common.h.
  Fixed the bug that incorrect ingamesn is sent when auth is called in netcheck.

  Revision 1.9  2005/12/21 03:08:19  arakit
  Created the function, DWCi_WStrLen(), to return the string length of wide character strings.

  Revision 1.8  2005/10/28 09:11:20  arakit
  Deleted DWCi_GetCurrentTime().

  Revision 1.7  2005/09/16 07:27:13  arakit
  Changed the maximum length of the common key/value string to 4096.

  Revision 1.6  2005/09/05 11:42:02  arakit
  The character limit for key/value string manipulation function has been abolished.

  Revision 1.5  2005/08/29 12:25:31  arakit
  Added the time function, DWCi_GetCurrentTime.

  Revision 1.4  2005/08/29 06:34:15  arakit
  Added a common key/value string read/write function.

  Revision 1.3  2005/08/23 13:53:05  arakit
  Made to use MATH_Rand* for random functions.

  Revision 1.2  2005/08/20 07:01:19  sasakit
  Format of header include guards has been made uniform.
  Changed to bm/dwc_init.h -> bm/dwc_bm_init.h
  Added a copyright to the header.
  Name spacing for structures has been made as close to the rule as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_COMMON_H_
#define DWC_COMMON_H_

#ifdef __cplusplus
extern "C" {
#endif
    

//----------------------------------------------------------------------------
// Define
//----------------------------------------------------------------------------
// Maximum string length for each common key/value strings.
#define DWC_COMMONSTR_MAX_KEY_VALUE_LEN 4096
    

//----------------------------------------------------------------------------
// enum
//----------------------------------------------------------------------------


//----------------------------------------------------------------------------
// typedef - function
//----------------------------------------------------------------------------


//----------------------------------------------------------------------------
// struct
//----------------------------------------------------------------------------


//----------------------------------------------------------------------------
// Function - external
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  Common key/value type string creation function
  Arguments :key: Key string to be set
          value: value string to be set
          string: Pointer to the key/value type string storage location
          separator: Delimiter for separating individual strings
  Returns:Length of the key/value character string that is set (not including NULL terminator)
  Application :Creates a DWC common key/value string from the specified key/value string
 *---------------------------------------------------------------------------*/
extern int  DWC_SetCommonKeyValueString(const char* key, const char* value, char* string, char separator);


/*---------------------------------------------------------------------------*
  Common key/value type string addition function
  Arguments :key: Key string to be set
          value: value string to be set
          string: Pointer to the key/value type string storage location
          separator: Delimiter for separating individual strings
  Returns:Length of the key/value character string after a key/value character string has been added (excluding the NULL terminator)
  Application :Adds a key/value character string to an existing character string.
 *---------------------------------------------------------------------------*/
extern int  DWC_AddCommonKeyValueString(const char* key, const char* value, char* string, char separator);


/*---------------------------------------------------------------------------*
  Common key/value type string value acquisition function
  Arguments :key: Key string to be extracted
          value: Pointer to the extracted value string storage location
          string: key/value type string
          separator: Delimiter for separating individual strings
  Returns:Length of the value character string (excluding the NULL terminator) Returns -1 if non existent key is designated
  Application :Gets the value string corresponding to the specified key string from a DWC common key/value string that is separated by the designated delimiter.
          
 *---------------------------------------------------------------------------*/
extern int  DWC_GetCommonValueString(const char* key, char* value, const char* string, char separator);


//----------------------------------------------------------------------------
// Function - internal
//----------------------------------------------------------------------------
extern u32  DWCi_GetMathRand32(u32 max);


extern u32  DWCi_WStrLen( const u16* str );


#ifdef __cplusplus
}
#endif


#endif // DWC_COMMON_H_
