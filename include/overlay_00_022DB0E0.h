#ifndef PMDSKY_OVERLAY_00_022DB0E0_H
#define PMDSKY_OVERLAY_00_022DB0E0_H

#include "util.h"

struct unk_022DB0E0 {
    u32 field_0x0;
    u32 field_0x4;
    u32 field_0x8;
};

bool8 DWCi_Acc_SetMaskBits(u32 *p, u32 value, u32 shift, u32 mask);
u64 DWCi_Acc_GetUserId(struct unk_022DB0E0* a);
u32 DWCi_Acc_GetPlayerId(struct unk_022DB0E0* a);
u64 DWCi_Acc_GetFriendKey(struct unk_022DB0E0* a);
u32 DWCi_Acc_GetGsProfileId(struct unk_022DB0E0* a);
void DWCi_Acc_SetUserId(struct unk_022DB0E0* a, u32 lo, u32 hi);
void DWCi_Acc_SetPlayerId(struct unk_022DB0E0* a, u32 v);
void DWCi_Acc_SetFriendKey(struct unk_022DB0E0* a, u32 lo, u32 hi);
void DWCi_Acc_SetGsProfileId(struct unk_022DB0E0* a, u32 v);
u32 DWCi_Acc_GetFlags(struct unk_022DB0E0* a);
u32 DWCi_Acc_GetFlag_DataType(struct unk_022DB0E0 *a);
u32 DWC_IsBuddyFriendData(struct unk_022DB0E0 *a);
u32 DWCi_IsBuddyFriendData__wrap(struct unk_022DB0E0 *a);
u32 Dwci_IsReverseBuddyFriendData(struct unk_022DB0E0 *a);
u32 Dwci_IsBuddyMsgAlreadySent(struct unk_022DB0E0 *a);
u32 DWC_GetFriendDataType(struct unk_022DB0E0 *a);
void DWCi_Acc_SetFlags(struct unk_022DB0E0 *a, u32 v);
void DWCi_Acc_SetFlag_DataType(struct unk_022DB0E0 *a, u32 type);
void DWCi_SetBuddyFriendData(struct unk_022DB0E0 *a);
void Dwci_SetReverseBuddyFlag(struct unk_022DB0E0 *a, bool8 on);

#endif
