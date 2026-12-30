/*---------------------------------------------------------------------------*
  Project:  NitroDWC -  - 
  File:     dwc_nd.h

  Copyright 2005 Nintendo.  All rights reserved.

  These coded instructions, statements, and computer programs contain
  proprietary information of Nintendo of America Inc. and/or Nintendo
  Company Ltd., and are protected by Federal copyright law.  They may
  not be disclosed to third parties or copied or duplicated in any form,
  in whole or in part, without the prior written consent of Nintendo.

  $Log: dwc_nd.h,v $
  Revision 1.8  2006/09/05 05:37:09  takayama
  Changed the type of the DWC_NdCleanupAsync function return value from void to BOOL.

  Revision 1.7  2006/05/15 01:18:19  nakata
  Added support for the 5/12 version of the DWC_Nd library

  Revision 1.6  2006/05/12 11:25:10  nakata
  Made changes in response to Ooki's remarks

  Revision 1.5  2006/05/10 11:59:21  nakata
  Made changes to the initialization functions in accordance with the changes to the Nd library specifications

  Revision 1.4  2006/05/02 00:27:15  nakata
  Updated DWC_nd to the 5/2 version

  Revision 1.3  2006/04/28 12:26:58  nakata
  Suppressed the warning when compiling DWC_ND_PARAMERR

  Revision 1.2  2006/04/28 10:09:02  nakata
  Added a password to DWC_NdInitAsync
  Changed functions together with modifications to the specification of DWC_NdGetFileAsync.
  Added revised headers that go along with each of the constants in the guidelines

  Revision 1.1  2006/04/25 11:46:56  nakata
  Added the DWC_Nd wrapper



  $NoKeywords: $
 *---------------------------------------------------------------------------*/
#ifndef DWC_ND_H_
#define DWC_ND_H_

#include <nd/DWCi_Nd.h>

#ifdef __cplusplus
extern "C" {
#endif


/* -------------------------------------------------------------------------
        Define
   ------------------------------------------------------------------------- */

//


/* -------------------------------------------------------------------------
        enum
   ------------------------------------------------------------------------- */

//


/* -------------------------------------------------------------------------
        typedef - function
   ------------------------------------------------------------------------- */

//


/* -------------------------------------------------------------------------
        struct
   ------------------------------------------------------------------------- */

//


/* -------------------------------------------------------------------------
        Function - external
   ------------------------------------------------------------------------- */

/*---------------------------------------------------------------------------*
  Name:			DWC_NdInitAsync

  Description:	The Nd library initialization function

  Arguments:	callback - The pointer to the notification callback function that the Nd library calls.
                gamecd - The game code needed to access the download server
                passwd - The password needed to access the download server
  Returns:		TRUE  - Initialization successful
				FALSE - Initialization failed
 *---------------------------------------------------------------------------*/
BOOL DWC_NdInitAsync(DWCNdCallback callback, char *gamecd, char *passwd);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdCleanupAsync

  Description:	The Nd library deallocation function

  Arguments:	callback - The pointer to the deallocation complete notification callback function that the Nd library calls.
  Returns:		None
 *---------------------------------------------------------------------------*/
BOOL DWC_NdCleanupAsync(DWCNdCleanupCallback callback);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdSetAttr

  Description:	The function for configuring attributes at download

  Arguments:	attr1 - Attribute character string 1
				attr2 - Attribute character string 2
				attr3 - Attribute character string 3
  Returns:		TRUE  - Attribute configuration successful
				FALSE - Attribute configuration failed
 *---------------------------------------------------------------------------*/
BOOL DWC_NdSetAttr(const char* attr1, const char* attr2, const char* attr3);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdGetFileListNumAsync

  Description:	A function for starting the process for getting the total number of file list entries.

  Arguments:	entrynum - The pointer to the region that stores the total number of file list entries when networking is complete
  Returns:		TRUE  - Networking has started, waiting for the process to complete
				FALSE - Process failure
 *---------------------------------------------------------------------------*/
BOOL DWC_NdGetFileListNumAsync(int* entrynum);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdFileListAsync

  Description:	A function that starts the process for obtaining the file list.

  Arguments:	filelist - The pointer to the array where the obtained file list is stored
				offset   - The offset of the starting position of the obtained file list
				num      - The maximum length of the file list to obtain
  Returns:		TRUE  - Networking has started, waiting for the process to complete
				FALSE - Process failure
 *---------------------------------------------------------------------------*/
BOOL DWC_NdGetFileListAsync(DWCNdFileInfo* filelist, unsigned int offset, unsigned int num);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdGetFileAsync

  Description:	A function that starts the process for obtaining the file.

  Arguments:	filename - The name of the file to be obtained
				buf      - The pointer to the region where the obtained file data is stored
				size     - The size of the region where the obtained file data is stored
  Returns:		TRUE  - Networking has started, waiting for the process to complete
				FALSE - Process failure
 *---------------------------------------------------------------------------*/
BOOL DWC_NdGetFileAsync(DWCNdFileInfo *fileinfo, char* buf, unsigned int size);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdGetFileExAsync

  Description:	A function that starts the process for obtaining a file (extended version).

  Arguments:	filename - The name of the file to be obtained
				buf      - The pointer to the region where the obtained file data is stored
				size     - The size of the region where the obtained file data is stored
                opt      - Character string included in the get request (specify a 32-character string, including a null terminator)
  Returns:		TRUE  - Networking has started, waiting for the process to complete
				FALSE - Process failure
 *---------------------------------------------------------------------------*/
BOOL DWC_NdGetFileExAsync(DWCNdFileInfo *fileinfo, char* buf, unsigned int size, const char* opt);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdCancelAsync

  Description:	A function that notifies of a disconnect in a running process.

  Arguments:	None
  Returns:		TRUE  - Process successfully interrupted, and waiting for process to complete
				FALSE - Process failure
 *---------------------------------------------------------------------------*/
BOOL DWC_NdCancelAsync(void);

/*---------------------------------------------------------------------------*
  Name:			DWC_NdGetProgress

  Description:	A function that gets the progress of a running process.

  Arguments:	received   - The pointer to the region where the number of bytes of received data are stored
				contentlen - The pointer to the region where the received data content length is stored
  Returns:		TRUE  - Progress successfully obtained
				FALSE - Failed to obtain progress, or process is not running
 *---------------------------------------------------------------------------*/
BOOL DWC_NdGetProgress(u32* received, u32* contentlen);

#ifdef __cplusplus
}
#endif

#endif // DWC_ND_H_
