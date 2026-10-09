#ifndef NITRO_SND_COMMON_WORK_H_
#define NITRO_SND_COMMON_WORK_H_

#include <nitro/types.h>
#include <nitro/snd/common/seq.h>

#define SND_DEFAULT_VARIABLE -1

typedef struct SNDSharedWork {
	vu32 finishCommandTag;
	vu32 playerStatus;
	vu16 channelStatus;
	vu16 captureStatus;
	vu32 padding[5];
	struct {
		vs16 variable[SND_PLAYER_VARIABLE_NUM];
		vu32 tickCounter;
	} player[SND_PLAYER_NUM];
	vs16 globalVariable[SND_GLOBAL_VARIABLE_NUM];
} SNDSharedWork;

extern SNDSharedWork * SNDi_SharedWork;

u32 Snd_GetPlayerStatus(void);
u32 Snd_GetChannelStatus(void);
u32 Sndi_GetFinishedCommandTag(void);
void Sndi_InitSharedWork(SNDSharedWork * work);

#endif
