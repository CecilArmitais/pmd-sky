#include <nitro.h>

struct unk_020851AC_50 {
	volatile u16 field_0x0;
	volatile u16 field_0x2;
	volatile u16 field_0x4;
	volatile u16 field_0x6;
};

struct unk_020851AC {
	u8 field_0x0[0x3c];
	u16 field_0x3c;
	u8 field_0x3e[0x6];
	u32 field_0x44;
	u8 field_0x48[0x8];
	struct unk_020851AC_50 field_0x50;
};

BOOL CHT_IsPictochatParent(const struct unk_020851AC * p);

BOOL CHT_IsPictochatParent (const struct unk_020851AC *p)
{
	struct unk_020851AC_50 info;

	if (p == NULL) {
		return FALSE;
	}
	if (p->field_0x3c == 0) {
		return FALSE;
	}

	MI_CpuCopy8(&p->field_0x50, &info, 8);
	DC_StoreRange(&info, 8);

	if (p->field_0x44 == 0) {
		if (info.field_0x0 == 0x2348 || info.field_0x0 == 0xBD8A) {
			if (info.field_0x6 == 4) {
				return TRUE;
			}
		}
	}
	return FALSE;
}
