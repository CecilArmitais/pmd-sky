#include <nhttp/NHTTP.h>
#include <nitro.h>

#include "nd/DWCi_Nd.h"

#include "DWCi_Nd_lib_int.h"

extern int DWCi_Ndi_nhttpid;

BOOL DWCi_NdCancelAsync(void)
{
    if (!DWCi_Ndi_prepareHttpCallback()) {
        int id;
        BOOL rc;
        DWCi_Ndi_lockGlobal();
        id = DWCi_Ndi_nhttpid;
        DWCi_Ndi_unlockGlobal();
        rc = NHTTP_CancelRequestAsync(id);
        return rc;
    }

    DWCi_Ndi_unprepareHttpCallback();
    return FALSE;
}
