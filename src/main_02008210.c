#include "file_rom.h"

void CardPullOutWithStatus(u32 status);

void FileRom_HandleOpen(struct file_stream* file, const char* filepath) {
    while (TRUE) {
        if (FS_OpenFile(&file->file,(const char*)filepath) != 0) {
            return;
        }
        CardPullOutWithStatus(1);
    }
}
