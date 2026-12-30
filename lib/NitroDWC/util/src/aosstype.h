/*                                                      */
/********************************************************/
/*                                                      */
/*                A.O.S.S                               */
/*                aosstype.h                            */
/*                Copyright 2004 Buffalo Inc            */
/*                Version 1.03                          */
/*                                                      */
/********************************************************/
/*                                                      */

#ifndef __AOSSTYPE_H
#define __AOSSTYPE_H

#ifdef AOSS_TR

# include "types.h"
typedef unsigned char UCHAR;
typedef char CHAR;
typedef unsigned char UINT8;
typedef char INT8;
typedef unsigned short UINT16;
typedef short INT16;
typedef unsigned long UINT32;
typedef long INT32;
typedef void VOID;
# define CONST const

#elif defined(AOSS_ES)

typedef unsigned char UCHAR;
typedef char CHAR;
typedef unsigned char UINT8;
typedef   signed char INT8;
typedef unsigned short UINT16;
typedef   signed short INT16;
typedef unsigned int UINT;
typedef   signed int INT;
typedef unsigned long UINT32;
typedef   signed long INT32;
typedef void VOID;
# define CONST const

#elif defined(AOSS_PR)

typedef unsigned char UCHAR;
typedef char CHAR;
typedef unsigned char UINT8;
typedef char INT8;
typedef unsigned short UINT16;
typedef short INT16;
typedef unsigned long UINT;
typedef long INT;
typedef unsigned long UINT32;
typedef long INT32;
typedef void VOID;
# define CONST const

#else

typedef unsigned char UCHAR;
typedef char CHAR;
typedef unsigned char UINT8;
typedef char INT8;
typedef unsigned short UINT16;
typedef short INT16;
typedef unsigned int UINT;
typedef int INT;
typedef unsigned long UINT32;
typedef long INT32;
typedef void VOID;
# define CONST const

#endif

#endif

