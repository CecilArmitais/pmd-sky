#include <nitro.h>

#include <nitro/card/common.h>
#include <nitro/card/rom.h>
#include <nitro/card/pullOut.h>
#include <nitro/mb/mb.h>
#include <nitro/os/common/spinLock.h>
#include "include/util.h"
#include "include/rom.h"

extern const char _020B2BB4[];

#if defined(FS_IMPLEMENT)
    FSArchive fsi_arc_rom;

    struct fsi_rom_globals fsi_card_lock_id;
#endif

#if defined(FS_IMPLEMENT)
static void FSi_OnRomReadDone (void *p_arc)
{
	FS_NotifyArchiveAsyncEnd((FSArchive *)p_arc,
	                         CARD_IsPulledOut()? FS_RESULT_ERROR : FS_RESULT_SUCCESS);
}

static FSResult FSi_ReadRomCallback (FSArchive *p_arc, void *dst, u32 src, u32 len)
{
	CARD_ReadRomAsync(fsi_card_lock_id.fsi_default_dma_no, (const void *)src, dst, len, FSi_OnRomReadDone, p_arc);
	return FS_RESULT_PROC_ASYNC;
}

static FSResult FSi_WriteDummyCallback (FSArchive *p_arc, const void *src, u32 dst, u32 len)
{
	(void)p_arc;
	(void)src;
	(void)dst;
	(void)len;

	return FS_RESULT_FAILURE;
}

static FSResult FSi_RomArchiveProc (FSFile *p_file, FSCommandType cmd)
{
	(void)p_file;

	switch (cmd) {
	case FS_COMMAND_ACTIVATE:
		CARD_LockRom((u16)fsi_card_lock_id.fsi_card_lock_id);
		return FS_RESULT_SUCCESS;
	case FS_COMMAND_IDLE:
		CARD_UnlockRom((u16)fsi_card_lock_id.fsi_card_lock_id);
		return FS_RESULT_SUCCESS;
	case FS_COMMAND_WRITEFILE:
		return FS_RESULT_UNSUPPORTED;
	default:
		return FS_RESULT_PROC_UNKNOWN;
	}

}

static FSResult FSi_ReadDummyCallback (FSArchive *p_arc, void *dst, u32 src, u32 len)
{
	(void)p_arc;
	(void)dst;
	(void)src;
	(void)len;
	return FS_RESULT_FAILURE;
}

static FSResult FSi_EmptyArchiveProc (FSFile *p_file, FSCommandType cmd)
{
	(void)p_file;
	(void)cmd;
	return FS_RESULT_UNSUPPORTED;
}

void FSi_InitRom (u32 default_dma_no)
{
	fsi_card_lock_id.fsi_default_dma_no = default_dma_no;
	fsi_card_lock_id.fsi_card_lock_id = OS_GetLockID();
	fsi_card_lock_id.fsi_ovt9.offset = 0;
	fsi_card_lock_id.fsi_ovt9.length = 0;
	fsi_card_lock_id.fsi_ovt7.offset = 0;
	fsi_card_lock_id.fsi_ovt7.length = 0;

	CARD_Init();

	FS_InitArchive(&fsi_arc_rom);
	(void)FS_RegisterArchiveName(&fsi_arc_rom, _020B2BB4, 3);

	if (MB_IsMultiBootChild()) {
		fsi_card_lock_id.fsi_ovt9.offset = (u32) ~0;
		fsi_card_lock_id.fsi_ovt9.length = 0;
		fsi_card_lock_id.fsi_ovt7.offset = (u32) ~0;
		fsi_card_lock_id.fsi_ovt7.length = 0;

		FS_SetArchiveProc(&fsi_arc_rom, FSi_EmptyArchiveProc, (u32)FS_ARCHIVE_PROC_ALL);
		(void)FS_LoadArchive(&fsi_arc_rom, 0x00000000,
		                     0, 0, 0, 0, FSi_ReadDummyCallback, FSi_WriteDummyCallback);
	} else {
		const CARDRomRegion *const fnt = CARD_GetRomRegionFNT();
		const CARDRomRegion *const fat = CARD_GetRomRegionFAT();

		FS_SetArchiveProc(&fsi_arc_rom, FSi_RomArchiveProc,
		                  FS_ARCHIVE_PROC_WRITEFILE |
		                  FS_ARCHIVE_PROC_ACTIVATE | FS_ARCHIVE_PROC_IDLE);

		if ((fnt->offset == 0xFFFFFFFF) || (fnt->offset == 0x00000000) ||
		    (fat->offset == 0xFFFFFFFF) || (fat->offset == 0x00000000)) {
			OS_Warning("file-system : no MAKEROM-information in rom header.");
		} else {
			(void)FS_LoadArchive(&fsi_arc_rom, 0x00000000,
			                     fat->offset, fat->length,
			                     fnt->offset, fnt->length,
			                     FSi_ReadRomCallback, FSi_WriteDummyCallback);
		}
	}

}

#endif
