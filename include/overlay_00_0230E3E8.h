#ifndef PMDSKY_OVERLAY_00_0230E3E8_H
#define PMDSKY_OVERLAY_00_0230E3E8_H

struct unk_0230E3E8 {
    u32 field_0x0;
    u16 field_0x4;
    u8 field_0x6[6];
    s32 field_0xC;
    u8 field_0x10[0x20];
    void *field_0x30;
    u8 field_0x34[0xC];
    void *field_0x40;
    u8 field_0x44[0x10];
    u32 field_0x54;
    u32 field_0x58;
};

struct unk_0230E420 {
    s32 field_0x0;
    u32 field_0x4;
    u16 field_0x8;
};

s32 gt2GetConnectionState(struct unk_0230E3E8* c);
u32 gt2GetRemoteIP(struct unk_0230E3E8* c);
u16 gt2GetRemotePort(struct unk_0230E3E8* c);
u32 gt2GetLocalIP(struct unk_0230E420* s);
u16 gt2GetLocalPort(struct unk_0230E420* s);
u32 gt2GetOutgoingBufferSize(struct unk_0230E3E8* c);
u32 gt2GetOutgoingBufferFreeSpace(struct unk_0230E3E8* c);
s32 gt2GetSocketSOCKET(struct unk_0230E420* s);
void gt2SetUnrecognizedMessageCallback(struct unk_0230E3E8* c, void *callback);
void Gt2SetConnectionData(struct unk_0230E3E8* c, void *data);

#endif
