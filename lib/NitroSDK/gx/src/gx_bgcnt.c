#include <nitro.h>

void * G2_GetBG0ScrPtr (void)
{
	int base = (reg_G2_BG0CNT & REG_G2_BG0CNT_SCREENBASE_MASK) >> REG_G2_BG0CNT_SCREENBASE_SHIFT;
	u32 offset = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGSCREENOFFSET_MASK) >> REG_GX_DISPCNT_BGSCREENOFFSET_SHIFT;

	return (void *)(HW_BG_VRAM + offset * 0x10000 + base * 0x800);
}

void * G2S_GetBG0ScrPtr (void)
{
	return (void *)(HW_DB_BG_VRAM
	                + ((reg_G2S_DB_BG0CNT & REG_G2S_DB_BG0CNT_SCREENBASE_MASK)
	                   >> REG_G2S_DB_BG0CNT_SCREENBASE_SHIFT) * 0x800);
}

void * G2_GetBG1ScrPtr (void)
{
	int base = (reg_G2_BG1CNT & REG_G2_BG1CNT_SCREENBASE_MASK) >> REG_G2_BG1CNT_SCREENBASE_SHIFT;
	u32 offset = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGSCREENOFFSET_MASK) >> REG_GX_DISPCNT_BGSCREENOFFSET_SHIFT;

	return (void *)(HW_BG_VRAM + offset * 0x10000 + base * 0x800);
}

void * G2S_GetBG1ScrPtr (void)
{
	return (void *)(HW_DB_BG_VRAM
	                + ((reg_G2S_DB_BG1CNT & REG_G2S_DB_BG1CNT_SCREENBASE_MASK)
	                   >> REG_G2S_DB_BG1CNT_SCREENBASE_SHIFT) * 0x800);
}

void * G2_GetBG2ScrPtr (void)
{
	u32 bgmode = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGMODE_MASK) >> REG_GX_DISPCNT_BGMODE_SHIFT;
	u32 cnt = reg_G2_BG2CNT;
	u32 offset = ((reg_GX_DISPCNT & REG_GX_DISPCNT_BGSCREENOFFSET_MASK) >> REG_GX_DISPCNT_BGSCREENOFFSET_SHIFT) * 0x10000;
	u32 base = (cnt & REG_G2_BG2CNT_SCREENBASE_MASK) >> REG_G2_BG2CNT_SCREENBASE_SHIFT;

	switch (bgmode) {
	case 0:
	case 1:
	case 2:
	case 3:
	case 4:
		return (void *)(HW_BG_VRAM + offset + base * 0x800);
	case 5:
		if (cnt & REG_G2_BG2CNT_COLORMODE_MASK) {
			return (void *)(HW_BG_VRAM + base * 0x4000);
		}
		return (void *)(HW_BG_VRAM + offset + base * 0x800);
	case 6:
		return (void *)HW_BG_VRAM;
	default:
		return NULL;
	}
}

void * G2_GetBG3ScrPtr (void)
{
	u32 bgmode = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGMODE_MASK) >> REG_GX_DISPCNT_BGMODE_SHIFT;
	u32 cnt = reg_G2_BG3CNT;
	u32 offset = ((reg_GX_DISPCNT & REG_GX_DISPCNT_BGSCREENOFFSET_MASK) >> REG_GX_DISPCNT_BGSCREENOFFSET_SHIFT) * 0x10000;
	u32 base = (cnt & REG_G2_BG3CNT_SCREENBASE_MASK) >> REG_G2_BG3CNT_SCREENBASE_SHIFT;

	switch (bgmode) {
	case 0:
	case 1:
	case 2:
		return (void *)(HW_BG_VRAM + offset + base * 0x800);
	case 3:
	case 4:
	case 5:
		if (cnt & REG_G2_BG3CNT_COLORMODE_MASK) {
			return (void *)(HW_BG_VRAM + base * 0x4000);
		} else {
			return (void *)(HW_BG_VRAM + offset + base * 0x800);
		}
	case 6:
		return NULL;
	default:
		return NULL;
	}
}

void * G2_GetBG0CharPtr (void)
{
	int base = (reg_G2_BG0CNT & REG_G2_BG0CNT_CHARBASE_MASK) >> REG_G2_BG0CNT_CHARBASE_SHIFT;
	u32 offset = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGCHAROFFSET_MASK) >> REG_GX_DISPCNT_BGCHAROFFSET_SHIFT;

	return (void *)(HW_BG_VRAM + offset * 0x10000 + base * 0x4000);
}

void * G2S_GetBG0CharPtr (void)
{
	return (void *)(HW_DB_BG_VRAM
	                + ((reg_G2S_DB_BG0CNT & REG_G2S_DB_BG0CNT_CHARBASE_MASK)
	                   >> REG_G2S_DB_BG0CNT_CHARBASE_SHIFT) * 0x4000);
}

void * G2_GetBG1CharPtr (void)
{
	int base = (reg_G2_BG1CNT & REG_G2_BG1CNT_CHARBASE_MASK) >> REG_G2_BG1CNT_CHARBASE_SHIFT;
	u32 offset = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGCHAROFFSET_MASK) >> REG_GX_DISPCNT_BGCHAROFFSET_SHIFT;

	return (void *)(HW_BG_VRAM + offset * 0x10000 + base * 0x4000);
}

void * G2S_GetBG1CharPtr (void)
{
	return (void *)(HW_DB_BG_VRAM
	                + ((reg_G2S_DB_BG1CNT & REG_G2S_DB_BG1CNT_CHARBASE_MASK)
	                   >> REG_G2S_DB_BG1CNT_CHARBASE_SHIFT) * 0x4000);
}

void * G2_GetBG2CharPtr (void)
{
	u32 base;
	u32 offset;
	int bgmode = (int)((reg_GX_DISPCNT & REG_GX_DISPCNT_BGMODE_MASK) >> REG_GX_DISPCNT_BGMODE_SHIFT);
	u32 cnt = reg_G2_BG2CNT;

	if (bgmode < 5 || !(cnt & REG_G2_BG2CNT_COLORMODE_MASK)) {
		base = (cnt & REG_G2_BG2CNT_CHARBASE_MASK) >> REG_G2_BG2CNT_CHARBASE_SHIFT;
		offset = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGCHAROFFSET_MASK) >> REG_GX_DISPCNT_BGCHAROFFSET_SHIFT;

		return (void *)(HW_BG_VRAM + offset * 0x10000 + base * 0x4000);
	}

	return NULL;
}

void * G2_GetBG3CharPtr (void)
{
	u32 base;
	u32 offset;
	int bgmode = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGMODE_MASK) >> REG_GX_DISPCNT_BGMODE_SHIFT;
	u16 cnt = reg_G2_BG3CNT;

	if (bgmode < 3 || (bgmode < 6 && (cnt & REG_G2_BG3CNT_COLORMODE_MASK) == 0)) {
		base = (u32)(cnt & REG_G2_BG3CNT_CHARBASE_MASK) >> REG_G2_BG3CNT_CHARBASE_SHIFT;
		offset = (reg_GX_DISPCNT & REG_GX_DISPCNT_BGCHAROFFSET_MASK) >> REG_GX_DISPCNT_BGCHAROFFSET_SHIFT;

		return (void *)(HW_BG_VRAM + offset * 0x10000 + base * 0x4000);
	}

	return NULL;
}
