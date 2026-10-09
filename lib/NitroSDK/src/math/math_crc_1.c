#include <nitro.h>

void MATHi_CRC8InitTable (MATHCRC8Table *table, u8 poly)
{
	u32 r;
	u32 i, j;
	u8 *t = table->table;

	for (i = 0; i < 256; i++) {
		r = i;
		for (j = 0; j < 8; j++) {
			if (r & 0x80) {
				r = (r << 1) ^ poly;
			} else {
				r <<= 1;
			}
		}
		t[i] = (u8)r;
	}
}

void MATHi_CRC8Update (const MATHCRC8Table *table, MATHCRC8Context *context, const void *input, u32 length)
{
	u32 r;
	u32 i;
	const u8 *t = table->table;
	u8 *data = (u8 *)input;

	r = (u32) * context;

	for (i = 0; i < length; i++) {
		r = t[(r ^ *data) & 0xff];
		data++;
	}

	*context = (MATHCRC8Context) r;
}

void MATHi_CRC16InitTableRev (MATHCRC16Table *table, u16 poly)
{
	u32 r;
	u32 i, j;
	u16 *t = table->table;

	for (i = 0; i < 256; i++) {
		r = i;
		for (j = 0; j < 8; j++) {
			if (r & 1) {
				r = (r >> 1) ^ poly;
			} else {
				r >>= 1;
			}
		}
		t[i] = (u16)r;
	}
}

void MATHi_CRC16UpdateRev (const MATHCRC16Table *table, MATHCRC16Context *context, const void *input, u32 length)
{
	u32 r;
	u32 i;
	const u16 *t = table->table;
	u8 *data = (u8 *)input;

	r = (u32) * context;

	for (i = 0; i < length; i++) {
		r = (r >> 8) ^ t[(r ^ *data) & 0xff];
		data++;
	}

	*context = (MATHCRC16Context) r;
}

void MATHi_CRC32InitTableRev (MATHCRC32Table *table, u32 poly)
{
	u32 r;
	u32 i, j;
	u32 *t = table->table;

	for (i = 0; i < 256; i++) {
		r = i;
		for (j = 0; j < 8; j++) {
			if (r & 1) {
				r = (r >> 1) ^ poly;
			} else {
				r >>= 1;
			}
		}
		t[i] = r;
	}
}

void MATHi_CRC32UpdateRev (const MATHCRC32Table *table, MATHCRC32Context *context, const void *input, u32 length)
{
	u32 r;
	u32 i;
	const u32 *t = table->table;
	u8 *data = (u8 *)input;

	r = (u32) * context;

	for (i = 0; i < length; i++) {
		r = (r >> 8) ^ t[(r ^ *data) & 0xff];
		data++;
	}

	*context = (MATHCRC32Context) r;
}

u8 MATH_CalcCRC8 (const MATHCRC8Table *table, const void *data, u32 dataLength)
{
	MATHCRC8Context context;

	MATH_CRC8Init(&context);
	MATH_CRC8Update(table, &context, data, dataLength);

	return MATH_CRC8GetHash(&context);
}

u16 MATH_CalcCRC16 (const MATHCRC16Table *table, const void *data, u32 dataLength)
{
	MATHCRC16Context context;

	MATH_CRC16Init(&context);
	MATH_CRC16Update(table, &context, data, dataLength);

	return MATH_CRC16GetHash(&context);
}

u32 MATH_CalcCRC32 (const MATHCRC32Table *table, const void *data, u32 dataLength)
{
	MATHCRC32Context context;

	MATH_CRC32Init(&context);
	MATH_CRC32Update(table, &context, data, dataLength);

	return MATH_CRC32GetHash(&context);
}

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
