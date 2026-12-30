#ifndef PMDSKY_FILE_ROM_H
#define PMDSKY_FILE_ROM_H

#include <nitro/fs/file.h>

extern void FileRom_InitDataTransfer(void);
extern void FileRom_StopDataTransfer(void);

extern void FileRom_Veneer_FileInit(FSFile* file);
extern void FileRom_HandleOpen(FSFile* file, const char* filepath);
extern s32 FileRom_HandleRead(FSFile* file, void* buf, s32 size);
extern u32 FileRom_HandleSeek(FSFile* file, s32 offset, FSSeekFileMode whence);

#endif
