	.bss
	.global SCRIPT_VARS_VALUES
SCRIPT_VARS_VALUES:
	.space 0x400
	.global DEBUG_SPECIAL_EPISODE_NUMBER
DEBUG_SPECIAL_EPISODE_NUMBER:
	.space 0x4
	.global KAOMADO_STREAM
KAOMADO_STREAM:
	.space 0x48
	.global _022AB4F8
_022AB4F8:
	.space 0x4
	.global PENDING_DUNGEON_ID
PENDING_DUNGEON_ID:
	.space 0x14
	.global _022AB510
_022AB510:
	.space 0x8
	.global _022AB518
_022AB518:
	.space 0x90
	.global _022AB5A8
_022AB5A8:
	.space 0x4
	.global _022AB5AC
_022AB5AC:
	.space 0xE8
	.global PLAY_TIME_SECONDS
PLAY_TIME_SECONDS:
	.space 0x8
	.global _022AB69C
_022AB69C:
	.space 0x27C
	.global TEAM_NAME
TEAM_NAME:
	.global _022AB918
_022AB918:
#ifdef JAPAN
	.space 0x8
#else
	.space 0xC
#endif
	.global _022AB924
_022AB924:
	.space 0x8
	.global LEVEL_UP_DATA_MONSTER_ID
LEVEL_UP_DATA_MONSTER_ID:
	.space 0x4
	.global LEVEL_UP_DATA_DECOMPRESS_BUFFER
LEVEL_UP_DATA_DECOMPRESS_BUFFER:
	.space 0x4B0
	.global TEAM_MEMBER_TABLE
TEAM_MEMBER_TABLE:
	.space 0x99A8
	.global _022B5788
_022B5788:
	.space 0x4
	.global _022B578C
_022B578C:
	.space 0x30
	.global _022B57BC
_022B57BC:
	.space 0x4
	.global _022B57C0
_022B57C0:
	.space 0x4C
	.global _022B580C
_022B580C:
	.space 0x104
	.global _022B5910
_022B5910:
	.space 0x1600
	.global _022B6F10
_022B6F10:
	.space 0x400
	.global _022B7310
_022B7310:
	.space 0x10
	.global _022B7320
_022B7320:
	.space 0x10
