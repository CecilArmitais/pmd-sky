#include <string.h>
#include <nitro.h>

#include <base/dwc_common.h>


//----------------------------------------------------------------------------
// Define
//----------------------------------------------------------------------------


//----------------------------------------------------------------------------
// variable
//----------------------------------------------------------------------------
static MATHRandContext32 stRandContext32 = { 0, 0, 0 };  // Random number context


//----------------------------------------------------------------------------
// prototype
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
int  DWC_SetCommonKeyValueString(const char* key, const char* value, char* string, char separator)
{

    SDK_ASSERT(key && value);

    OS_SNPrintf(string, DWC_COMMONSTR_MAX_KEY_VALUE_LEN,
                "%c%s%c%s",
                separator, key, separator, value);

    return (int)strlen(string);
}


/*---------------------------------------------------------------------------*
  Common key/value type string addition function
  Arguments :key: Key string to be set
          value: value string to be set
          string: Pointer to the key/value type string storage location
          separator: Delimiter for separating individual strings
  Returns:Length of the key/value character string after a key/value character string has been added (excluding the NULL terminator)
  Application :Adds a key/value character string to an existing character string.
 *---------------------------------------------------------------------------*/
int  DWC_AddCommonKeyValueString(const char* key, const char* value, char* string, char separator)
{

    (void)DWC_SetCommonKeyValueString(key, value, strchr(string, '\0'), separator);

    return (int)strlen(string);
}


/*---------------------------------------------------------------------------*
  Common key/value type string value acquisition function
  Arguments :key: Key string to be extracted
          value: Pointer to the extracted value string storage location
          string: key/value type string
          separator: Delimiter for separating individual strings
  Returns:Length of the value character string (excluding the NULL terminator) Returns -1 if non existent key is designated
  Application :Gets the value string corresponding to the specified key string from a DWC common key/value string that is separated by the designated delimiter.
          
 *---------------------------------------------------------------------------*/
int  DWC_GetCommonValueString(const char* key, char* value, const char* string, char separator)
{
    const char* pSrcBegin;
    char* pSrcEnd;
    int len;

    SDK_ASSERT(key);

    if (!value) return -1;

    pSrcBegin = strchr(string, separator);  // Gets the start pointer to the key/value string
    if (!pSrcBegin) return -1;

    while (1){
        if (!strncmp(pSrcBegin+1, key, strlen(key)) &&
            (pSrcBegin[strlen(key)+1] == separator)){
            break;  // key discovered
        }

        // Search for next key.
        pSrcBegin = strchr(pSrcBegin+1, separator);
        if (!pSrcBegin) return -1;
        pSrcBegin = strchr(pSrcBegin+1, separator);
        if (!pSrcBegin) return -1;
    }

    // Gets the start pointer to value
    pSrcBegin = strchr(pSrcBegin+1, separator);
    if (!pSrcBegin) return -1;
    pSrcBegin++;

    // Gets the string length of value
    pSrcEnd = strchr(pSrcBegin, separator);
    if (pSrcEnd) len = (int)(pSrcEnd-pSrcBegin);
    else len = (int)strlen(pSrcBegin);

    strncpy(value, pSrcBegin, (u32)len);  // Copies the value string
    value[len] = '\0';

    return len;
}


//----------------------------------------------------------------------------
// Function - internal
//----------------------------------------------------------------------------
/*---------------------------------------------------------------------------*
  Function for getting a 32-bit random number
  Arguments :max: Maximum value of the random number that will be obtained.
              Here, the maximum value for the random number to be obtained is max-1. If 0 has been specified, values will be obtained from the entire range.
  Returns:32-bit random value
  Application :Gets a 32-bit random number generated by the MATH_Rand32 function
 *---------------------------------------------------------------------------*/
u32  DWCi_GetMathRand32(u32 max)
{
    u64 seed;

    if (!stRandContext32.x && !stRandContext32.mul && !stRandContext32.add){
        // Initializes when the random context is not initialized
        OS_GetMacAddress((u8 *)&seed);
        seed = ((seed >> 24) & 0xffffff) | (OS_GetTick() << 24);
        MATH_InitRand32(&stRandContext32, seed);
    }

    return MATH_Rand32(&stRandContext32, max);
}


/*---------------------------------------------------------------------------*
  Gets the string length of a wide character string.
  Arguments :str: Wide character string
  Returns:Number of characters
 *---------------------------------------------------------------------------*/
u32 DWCi_WStrLen( const u16* str )
{
    u32 length = 0;

    while ( str[length] != 0 )
    {
        length++;
    }

    return length;
}


//----------------------------------------------------------------------------
// Function - static
//----------------------------------------------------------------------------
