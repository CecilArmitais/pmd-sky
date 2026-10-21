#include "overlay_00_022DB0E0.h"

u32 DWCi_Acc_GetFlag_DataType(struct unk_022DB0E0 *a)
{
    return DWCi_Acc_GetFlags(a) & 3;
}

u32 DWC_IsBuddyFriendData(struct unk_022DB0E0 *a)
{
    return DWCi_IsBuddyFriendData__wrap(a) && Dwci_IsReverseBuddyFriendData(a);
}

u32 DWCi_IsBuddyFriendData__wrap(struct unk_022DB0E0 *a)
{
    if (DWCi_Acc_GetFlag_DataType(a) == 3) {
        return (DWCi_Acc_GetFlags(a) & 4) == 4;
    }

    return 0;
}

u32 Dwci_IsReverseBuddyFriendData(struct unk_022DB0E0 *a)
{
    return (DWCi_Acc_GetFlags(a) & 8) == 8;
}

u32 Dwci_IsBuddyMsgAlreadySent(struct unk_022DB0E0 *a)
{
    return (DWCi_Acc_GetFlags(a) & 0x20) == 0x20;
}

u32 DWC_GetFriendDataType(struct unk_022DB0E0 *a)
{
    return DWCi_Acc_GetFlag_DataType(a);
}

void DWCi_Acc_SetFlags(struct unk_022DB0E0 *a, u32 v)
{
    DWCi_Acc_SetMaskBits((u32 *) a, v, 0xB, 0x1FFFFF);
}

void DWCi_Acc_SetFlag_DataType(struct unk_022DB0E0 *a, u32 type)
{
    u32 flags = DWCi_Acc_GetFlags(a);

    DWCi_Acc_SetFlags(a, (flags & ~3) | type);
}

void DWCi_SetBuddyFriendData(struct unk_022DB0E0 *a)
{
    u32 flags;

    if (DWCi_Acc_GetFlag_DataType(a) != 3) {
        return;
    }

    flags = DWCi_Acc_GetFlags(a) | 4;
    DWCi_Acc_SetFlags(a, flags);
}

void Dwci_SetReverseBuddyFlag(struct unk_022DB0E0 *a, bool8 on)
{
    u32 flags;

    if (on) {
        flags = DWCi_Acc_GetFlags(a) | 8;
    } else {
        flags = DWCi_Acc_GetFlags(a) & ~8;
    }

    DWCi_Acc_SetFlags(a, flags);
}
