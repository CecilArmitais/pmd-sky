#include <nitro.h>

typedef struct tagAwcSystemGameInfo {
	volatile u16 parent_type;
	volatile u16 debug_info;
	volatile u8 active_channel;
	volatile u8 child_num;
	volatile u16 protocol_version;
} tAwcSystemGameInfo;

BOOL CHT_IsPictochatParent(const WMBssDesc * p_WmBssDesc);

BOOL CHT_IsPictochatParent (const WMBssDesc *p_WmBssDesc)
{
	tAwcSystemGameInfo info;

	if (p_WmBssDesc == NULL) {
		return FALSE;
	}
	if (p_WmBssDesc->gameInfoLength == 0) {
		return FALSE;
	}

	MI_CpuCopy8(p_WmBssDesc->gameInfo.userGameInfo, &info, 8);
	DC_StoreRange(&info, 8);

	if (p_WmBssDesc->gameInfo.ggid == 0) {
		if (info.parent_type == 0x2348 || info.parent_type == 0xBD8A) {
			if (info.protocol_version == 4) {
				return TRUE;
			}
		}
	}
	return FALSE;
}
