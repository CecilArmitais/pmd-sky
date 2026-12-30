/*---------------------------------------------------------------------------*
  Project:  NitroDWC - util - dwc_utility
  File:     dwc_utility.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_utility.h,v $
  Revision 1.13  2007/03/28 05:17:18  takayama
  Removed the telephone support number from English messages for North America.

  Revision 1.12  2006/12/29 04:27:39  takayama
  EUC -> SJIS

  Revision 1.11  2006/12/18 02:17:42  takayama
  Corrected a definition (KORIA -> HANGUL).

  Revision 1.10  12/06/2006 07:57:58  kokin
  Added support for Korean.

  Revision 1.9  2005/09/13 13:12:56  tsukada
  Reduced the size of work memory.

  Revision 1.8  2005/09/10 14:07:44  tsukada
  Changed parameter specifications

  Revision 1.7  2005/09/01 13:22:17  tsukada
  New

  Revision 1.6  2005/08/20 07:01:21  sasakit
  Format of header include guards has been made uniform.
  Changed bm/dwc_init.h to bm/dwc_bm_init.h
  Added a copyright to the header.
  Name spacing for structures has been made as close to the rule as possible.
  Slightly revised the util_wifiidtool.h and dwc_backup.h files


  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_UTILITY_H_
#define DWC_UTILITY_H_
/*****************************************************************************/
/*                                                                           */
/*  DWC utility header file                                        */
/*      dwc_utility.h                                                        */
/*          Version 1.2                                                         */
/*                                                                           */
/*****************************************************************************/

#ifdef  __cplusplus
extern  "C" {
#endif         // __cplusplus

//=============================================================================
// Definitions
//=============================================================================
// Work memory size
#define  DWC_UTILITY_WORK_SIZE    0x40000

// Language to use
enum  DWC_LANGUAGE {
	DWC_LANGUAGE_JAPANESE,             // Japanese
	DWC_LANGUAGE_ENGLISH,              // English
	DWC_LANGUAGE_FRENCH,               // French
	DWC_LANGUAGE_GERMAN,               // German
	DWC_LANGUAGE_ITALIAN,              // Italian
	DWC_LANGUAGE_SPANISH,              // Spanish
	DWC_LANGUAGE_HANGUL                // Korean
};

// Return value of the setup utility startup function
enum  DWCUTILRESULT {
	DWC_UTIL_RESULT_SUCCESS =  0,      // Succeeded
	DWC_UTIL_RESULT_FAILED  = ~0       // Argument error
};

// Flags
enum  DWCUTILFLAG0 {
	DWC_UTIL_FLAG0_TOP      = 0x0000,
	DWC_UTIL_FLAG0_SETTING  = 0x0001
};
enum  DWCUTILFLAG1 {
	DWC_UTIL_FLAG1_RAKU     = 0x0001,   // Support for easy wireless start
	DWC_UTIL_FLAG1_USA      = 0x0002    // Support for the English telephone support number
};

//-----------------------------------------------------------------------------
// Parameters
//-----------------------------------------------------------------------------
//-------- Region: North America --------
// Start from the top menu
#define  DWC_UTILITY_TOP_MENU_FOR_USA                                         \
	(DWC_UTIL_FLAG0_TOP)

// Start from Wi-Fi connection target selection
#define  DWC_UTILITY_SETTING_FOR_USA                                          \
	(DWC_UTIL_FLAG0_SETTING)

//-------- Region: Europe --------
// Start from the top menu
#define  DWC_UTILITY_TOP_MENU_FOR_EUR                                         \
	(DWC_UTIL_FLAG0_TOP)

// Start from Wi-Fi connection target selection
#define  DWC_UTILITY_SETTING_FOR_EUR                                          \
	(DWC_UTIL_FLAG0_SETTING)

//-------- Region: Japan --------
// Start from the top menu
#define  DWC_UTILITY_TOP_MENU_FOR_JPN                                         \
	(DWC_UTIL_FLAG0_TOP | (DWC_UTIL_FLAG1_RAKU << 4))

// Start from Wi-Fi connection target selection
#define  DWC_UTILITY_SETTING_FOR_JPN                                          \
	(DWC_UTIL_FLAG0_SETTING | (DWC_UTIL_FLAG1_RAKU << 4))

//-------- Region: All --------
// (Japanese cannot be used)
// Start from the top menu
#define  DWC_UTILITY_TOP_MENU_COMMON                                          \
	(DWC_UTIL_FLAG0_TOP)

// Start from Wi-Fi connection target selection
#define  DWC_UTILITY_SETTING_COMMON                                           \
	(DWC_UTIL_FLAG0_SETTING)

#define  DWC_UTILITY_TOP_MENU_EXCEPT_JPN                                      \
	DWC_UTILITY_TOP_MENU_COMMON
#define  DWC_UTILITY_SETTING_EXCEPT_JPN                                       \
	DWC_UTILITY_SETTING_COMMON

//=============================================================================
// Functions
//=============================================================================
//-----------------------------------------------------------------------------
// Feature: Start setup utility
// Arguments: work      - The starting address of working memory
//                    NB: Must have a byte size larger than DWC_UTILITY_WORK_SIZE and must be 32-byte aligned
//                       
//                    NB: May be destroyed after function has ended processing
//        language - Language used by the application
//        param - Select from the list below
//                        DWC_UTILITY_TOP_MENU_FOR_USA
//                        DWC_UTILITY_SETTING_FOR_USA
//                        DWC_UTILITY_TOP_MENU_FOR_EUR
//                        DWC_UTILITY_SETTING_FOR_EUR
//                        DWC_UTILITY_TOP_MENU_FOR_JPN
//                        DWC_UTILITY_SETTING_FOR_JPN
//                        DWC_UTILITY_TOP_MENU_COMMON
//                        DWC_UTILITY_SETTING_COMMON
// Return values: int       - 0        : normal end
//                    Other status: Argument error
//-----------------------------------------------------------------------------
int  DWC_StartUtility(void* work, int language, int param);

/*----------------------------------------------------------------------------/
[Precautions when using the Setup Utility]

- ROM image
  Data used by the setup utility must be stored as a ROM image.
  Files
      You must place /file/dwc/utility.bin in /dwc/ in the NITRO root directory.
  
      
  
  Specifically, add the following three lines to the RomSpec section of the ROM spec file.

      RomSpec
      {
	      .
	      .
	      .
          # From here
		  HostRoot    ./file/dwc    # File directory on the PC host
          Root        /dwc
          File        utility.bin
          # To here
      }

  

- Archive name
      "dwc"
  The above archive name is reserved.
  Do not use this archive name from in the application.

- Notes on making calls
  - Call the configuration utility start functions after ending all processes.
    
	Be sure to turn off functions such as auto sampling for the touch panel.
  - Because the setup utility is designed to startup from a blank screen, it will connect naturally when called from a white screen.
    

- Notes on exiting functions
  - Close functions with the LCD output turned off.
  - Close functions with all IRQ interrupts disabled.
  - VRAM status will be undefined.
  - However, if the function return value is an error, close immediately without performing any operations.

/*---------------------------------------------------------------------------*/

//-----------------------------------------------------------------------------
// Feature: Start setup utility
//          Allocate work memory internally
// Arguments: language - Language used by the application
//        param - Select from the list below
//                        DWC_UTILITY_TOP_MENU_EXCEPT_JPN
//                        DWC_UTILITY_SETTING_EXCEPT_JPN
//                        DWC_UTILITY_TOP_MENU_FOR_JPN
//                        DWC_UTILITY_SETTING_FOR_JPN
// Return values: int       - 0        : normal end
//                    Other status: Argument error
//-----------------------------------------------------------------------------
int  DWC_StartUtilityEx(int language, int param);


#ifdef  __cplusplus
}
#endif         // __cplusplus


#endif // DWC_UTILITY_H_
