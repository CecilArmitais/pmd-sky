#include <nitro/os.h>
#include <nitro/mi.h>
#include <nitro/fs.h>
#include <nitro/mb.h>
#include <nitro/dgt/common.h>
#include <nitro/dgt/dgt.h>

#include <nitro/card/rom.h>
#include <nitro/mb/mb.h>
#include "include/util.h"
#include "include/rom.h"
#include "include/mw_dtor.h"

typedef enum {
	OVERLAYPROC_ARM9,
	OVERLAYPROC_ARM7
} OVERLAYPROC;

int _ISDbgLib_RegistOverlayInfo(OVERLAYPROC nProc, u32 nAddrRAM, u32 nAddrROM, u32 nSize);
int _ISDbgLib_UnregistOverlayInfo(OVERLAYPROC nProc, u32 nAddrRAM, u32 nSize);

#define FS_OVERLAY_FLAG_COMP      0x0001
#define FS_OVERLAY_FLAG_AUTH      0x0002
#define FS_OVERLAY_DIGEST_SIZE    DGT_HASH2_DIGEST_SIZE

extern u8 _020B3364[];
extern u8 _020B3364_END[];

struct fsi_digest_key {
	const void *fsi_digest_key_ptr;
	int fsi_digest_key_len;
};

extern struct fsi_digest_key fsi_digest_key_ptr;

#if !defined(SDK_TEG) || !defined(SDK_ARM9)
    #define FS_NEED_CARD    1
#endif

static u32 FSi_GetOverlayBinarySize (const FSOverlayInfo *p_ovi)
{
	u32 size = (((p_ovi->header.flag & FS_OVERLAY_FLAG_COMP) != 0)
	                ? p_ovi->header.compressed : p_ovi->header.ram_size);
	return size;
}

void FS_ClearOverlayImage (FSOverlayInfo *p_ovi)
{
	u8 *const addr = FS_GetOverlayAddress(p_ovi);
	const u32 image_size = FS_GetOverlayImageSize(p_ovi);
	const u32 total_size = FS_GetOverlayTotalSize(p_ovi);
#if defined(SDK_ARM9)
	IC_InvalidateRange(addr, total_size);
	DC_InvalidateRange(addr, total_size);
#endif
	MI_CpuFill8(addr + image_size, 0, total_size - image_size);
}

#if defined(FS_IMPLEMENT)
    FSFileID FS_GetOverlayFileID (const FSOverlayInfo *p_ovi)
    {
        FSFileID ret;

        ret.arc = &fsi_arc_rom;
        ret.file_id = p_ovi->header.file_id;

        return ret;
    }

    BOOL FSi_LoadOverlayInfoCore (FSOverlayInfo *p_ovi, MIProcessor target, FSOverlayID id,
                                FSArchive *p_arc,
                                u32 offset_arm9, u32 len_arm9, u32 offset_arm7, u32 len_arm7)
    {
        CARDRomRegion pr[1];
        u32 pos;

        if (target == MI_PROCESSOR_ARM9) {
            pr->offset = offset_arm9;
            pr->length = len_arm9;
        } else {
            pr->offset = offset_arm7;
            pr->length = len_arm7;
        }

        pos = (u32)id * sizeof(FSOverlayInfoHeader);

        if (pos >= pr->length) {
            return FALSE;
        } else {
            FSFile file[1];
            FS_InitFile(file);

            if (!FS_OpenFileDirect(file, p_arc, pr->offset + pos, pr->offset + pr->length, (u32) ~0)) {
                return FALSE;
            } else {
                if (FS_ReadFile(file, p_ovi, sizeof(FSOverlayInfoHeader)) !=
                    sizeof(FSOverlayInfoHeader)) {
                    (void)FS_CloseFile(file);
                    return FALSE;
                }

                (void)FS_CloseFile(file);
                p_ovi->target = target;

                if (!FS_OpenFileFast(file, FS_GetOverlayFileID(p_ovi))) {
                    return FALSE;
                } else {
                    p_ovi->file_pos.offset = FS_GetFileImageTop(file);
                    p_ovi->file_pos.length = FS_GetLength(file);
                    (void)FS_CloseFile(file);
                }
            }
        }

        return TRUE;
    }

    BOOL FS_LoadOverlayInfo (FSOverlayInfo *p_ovi, MIProcessor target, FSOverlayID id)
    {
        CARDRomRegion *const pr = (target == MI_PROCESSOR_ARM9) ? &fsi_card_lock_id.fsi_ovt9 : &fsi_card_lock_id.fsi_ovt7;

        if (pr->offset) {
            const u32 pos = (u32)id * sizeof(FSOverlayInfoHeader);

            if (pos >= pr->length) {
                return FALSE;
            } else {
                MI_CpuCopy8((const void *)(pr->offset + pos), p_ovi, sizeof(FSOverlayInfoHeader));
                p_ovi->target = target;

                {
                    FSFile file[1];
                    FS_InitFile(file);

                    if (!FS_OpenFileFast(file, FS_GetOverlayFileID(p_ovi))) {
                        return FALSE;
                    } else {
                        p_ovi->file_pos.offset = FS_GetFileImageTop(file);
                        p_ovi->file_pos.length = FS_GetLength(file);
                        (void)FS_CloseFile(file);
                    }
                }
                return TRUE;
            }
        } else {
            const CARDRomRegion *const p_ovt9 = CARD_GetRomRegionOVT(MI_PROCESSOR_ARM9);
            const CARDRomRegion *const p_ovt7 = CARD_GetRomRegionOVT(MI_PROCESSOR_ARM7);
            return FSi_LoadOverlayInfoCore(p_ovi, target, id,
                                        &fsi_arc_rom,
                                        p_ovt9->offset, p_ovt9->length,
                                        p_ovt7->offset, p_ovt7->length);
        }
    }

    

    BOOL FS_LoadOverlayImage (FSOverlayInfo *p_ovi)
    {
        FSFile p_file[1];
        FS_InitFile(p_file);

        if (!FS_OpenFileFast(p_file, FS_GetOverlayFileID(p_ovi))) {
            return FALSE;
        } else {
            s32 size = (s32)FSi_GetOverlayBinarySize(p_ovi);
            FS_ClearOverlayImage(p_ovi);
            if (FS_ReadFile(p_file, FS_GetOverlayAddress(p_ovi), size) != size) {
                (void)FS_CloseFile(p_file);
                return FALSE;
            }
        }

        (void)FS_CloseFile(p_file);
        return TRUE;
    }
#endif

static BOOL FSi_CompareDigest (const u8 *spec_digest, void *src, int len)
{
	int i;
	u8 digest[FS_OVERLAY_DIGEST_SIZE];
	u8 digest_key[64];

	MI_CpuClear8(digest, sizeof(digest));
	MI_CpuCopy8(fsi_digest_key_ptr.fsi_digest_key_ptr, digest_key, (u32)fsi_digest_key_ptr.fsi_digest_key_len);
	DGT_Hash2CalcHmac(digest, src, len, digest_key, fsi_digest_key_ptr.fsi_digest_key_len);

	for (i = 0; i < sizeof(digest); i += sizeof(u32)) {
		if (*(const u32 *)(digest + i) != *(const u32 *)(spec_digest + i))
			break;
	}

	return (i == sizeof(digest));
}

void FS_StartOverlay (FSOverlayInfo *p_ovi)
{
	u32 rare_size = FSi_GetOverlayBinarySize(p_ovi);

#ifndef SDK_TEG
	if (MB_IsMultiBootChild()) {
		BOOL ret = FALSE;

		if ((p_ovi->header.flag & FS_OVERLAY_FLAG_AUTH) != 0) {
			const u32 odt_max =
				(u32)((_020B3364_END - _020B3364) / FS_OVERLAY_DIGEST_SIZE);
			if (p_ovi->header.id < odt_max) {
				const u8 *spec_digest = (_020B3364 +
				                         FS_OVERLAY_DIGEST_SIZE * p_ovi->header.id);
				ret = FSi_CompareDigest(spec_digest, p_ovi->header.ram_address, (int)rare_size);
			}
		}
		if (!ret) {
			MI_CpuClear8(p_ovi->header.ram_address, rare_size);
			OS_TPanic("FS_StartOverlay() failed! (invalid overlay-segment data)");
			return;
		}
	}
#endif

#ifndef SDK_ARM7
	if ((p_ovi->header.flag & FS_OVERLAY_FLAG_COMP) != 0) {
		MIi_UncompressBackward(p_ovi->header.ram_address + rare_size);
	}
	DC_FlushRange(FS_GetOverlayAddress(p_ovi), FS_GetOverlayImageSize(p_ovi));
#endif

#if !defined(SDK_FINALROM)
	(void)_ISDbgLib_RegistOverlayInfo((p_ovi->target == MI_PROCESSOR_ARM9)
	                                  ? OVERLAYPROC_ARM9 : OVERLAYPROC_ARM7,
	                                  (u32)FS_GetOverlayAddress(p_ovi),
	                                  p_ovi->file_pos.offset, FS_GetOverlayImageSize(p_ovi));
#endif

	{

		FSOverlayInitFunc *p = p_ovi->header.sinit_init;
		FSOverlayInitFunc *q = p_ovi->header.sinit_init_end;

		for (; p < q; ++p) {
			if (*p)
				(**p)();
		}
	}

}

void FS_EndOverlay (FSOverlayInfo *p_ovi)
{
	for (;;) {
		MWiDestructorChain *head = NULL, *tail = NULL;
		const u32 region_top = (u32)FS_GetOverlayAddress(p_ovi);
		const u32 region_bottom = region_top + FS_GetOverlayTotalSize(p_ovi);

		{
			OSIntrMode bak_psr = OS_DisableInterrupts();
			MWiDestructorChain *prev = NULL;
			MWiDestructorChain *base = __global_destructor_chain;
			MWiDestructorChain *p = base;

			while (p) {
				MWiDestructorChain *next = p->next;
				const u32 dtor = (u32)p->dtor;
				const u32 obj = (u32)p->obj;

				if (((obj == 0) && (dtor >= region_top) && (dtor < region_bottom)) ||
				    ((obj >= region_top) && (obj < region_bottom))) {

					if (!tail) {
						head = p;
					} else {
						tail->next = p;
					}
					if (base == p) {
						base = __global_destructor_chain = next;
					}
					tail = p, p->next = NULL;
					if (prev) {
						prev->next = next;
					}
				} else {
					prev = p;
				}
				p = next;
			}
			(void)OS_RestoreInterrupts(bak_psr);
		}

		if (!head) {
			break;
		}

		do {
			MWiDestructorChain *next = head->next;
			if (head->dtor) {
				(*head->dtor)(head->obj);
			}
			head = next;
		} while (head);

	}

#if !defined(SDK_FINALROM)
	(void)_ISDbgLib_UnregistOverlayInfo((p_ovi->target ==
	                                     MI_PROCESSOR_ARM9) ? OVERLAYPROC_ARM9 : OVERLAYPROC_ARM7,
	                                    (u32)FS_GetOverlayAddress(p_ovi),
	                                    FS_GetOverlayImageSize(p_ovi));
#endif

}

BOOL FS_UnloadOverlayImage (FSOverlayInfo *p_ovi)
{
	FS_EndOverlay(p_ovi);
	return TRUE;
}

#if defined(FS_IMPLEMENT)
    

    BOOL FS_UnloadOverlay (MIProcessor target, FSOverlayID id)
    {
        FS_ASSERT_INIT(FALSE);

        {
            FSOverlayInfo ovi;
            if (!FS_LoadOverlayInfo(&ovi, target, id) || !FS_UnloadOverlayImage(&ovi))
                return FALSE;
        }
        return TRUE;
    }
#else
    

    

    BOOL FS_UnloadOverlay (MIProcessor target, FSOverlayID id)
    {
        FS_ASSERT_INIT(FALSE);
        (void)target;
        (void)id;
        return TRUE;
    }
#endif

