#include "file_rom.h"

void CardPullOutWithStatus(u32 status);

void FileRom_HandleOpen(FSFile* file, const char* filepath) {
    while (TRUE) {
        if (FS_OpenFile(file,(const char*)filepath) != 0) {
            return;
        }
        CardPullOutWithStatus(1);
    }
}
